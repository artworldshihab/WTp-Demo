import { useEffect, useMemo, useRef, useState } from 'react';
import {
  ArrowDown,
  ExternalLink,
  RotateCcw,
  Scissors,
  Volume2,
  VolumeX,
  X,
} from 'lucide-react';
import {
  playClickTick,
  playPaperTearSound,
  playStampThumpSound,
  playThermalPrintFeed,
} from '../utils/thermalAudio';
import { downloadReceiptPng, type ThermalReceiptData } from '../utils/receiptCanvas';

interface ThermalPrinterModalProps {
  receipt: ThermalReceiptData;
  onClose: () => void;
  onDownloaded: (trackingId: string) => void;
}

function ThermalQr({ seed }: { seed: string }) {
  const cells = useMemo(() => {
    const arr: boolean[] = [];
    for (let r = 0; r < 11; r++) {
      for (let c = 0; c < 11; c++) {
        const corner = (r < 3 && c < 3) || (r < 3 && c > 7) || (r > 7 && c < 3);
        arr.push(corner || (r * 7 + c * 13 + seed.length * 3) % 3 === 0);
      }
    }
    return arr;
  }, [seed]);

  return (
    <div className="inline-block border-2 border-[#111111] bg-white p-1.5 shadow-sm">
      <svg width="74" height="74" viewBox="0 0 11 11" className="block">
        {cells.map((on, i) =>
          on ? (
            <rect key={i} x={i % 11} y={Math.floor(i / 11)} width="0.94" height="0.94" fill="#111111" />
          ) : null
        )}
      </svg>
    </div>
  );
}

function ThermalBarcode({ code }: { code: string }) {
  const bars = useMemo(() => {
    const list: { x: number; w: number }[] = [];
    let x = 0;
    for (let i = 0; i < 60; i++) {
      const w = (i * 17 + code.charCodeAt(i % code.length)) % 3 === 0 ? 3 : 1.5;
      if (i % 2 === 0 || i % 7 === 0) list.push({ x, w });
      x += w + 2.2;
      if (x > 250) break;
    }
    return { list, totalW: x };
  }, [code]);

  return (
    <svg viewBox={`0 0 ${Math.max(180, bars.totalW)} 36`} className="mx-auto h-9 w-[74%]">
      {bars.list.map((b, idx) => (
        <rect key={idx} x={b.x} y={0} width={b.w} height={36} fill="#111111" />
      ))}
    </svg>
  );
}

export function ThermalPrinterModal({ receipt, onClose, onDownloaded }: ThermalPrinterModalProps) {
  const [sfxOn, setSfxOn] = useState(true);
  const [printing, setPrinting] = useState(true);
  const [stamped, setStamped] = useState(false);
  const [cutterFlash, setCutterFlash] = useState(false);
  const [tearing, setTearing] = useState(false);
  const [feedOffset, setFeedOffset] = useState(0);
  const [runId, setRunId] = useState(0);

  const paperRef = useRef<HTMLDivElement>(null);
  const pctRef = useRef<HTMLSpanElement>(null);
  const barRef = useRef<HTMLDivElement>(null);
  const chassisRef = useRef<HTMLDivElement>(null);
  const stopAudioRef = useRef<(() => void) | null>(null);

  // Zero-React-re-render 60/120fps mechanical stepper feed animation!
  useEffect(() => {
    const paper = paperRef.current;
    if (!paper) return;

    setPrinting(true);
    setStamped(false);
    setTearing(false);
    setCutterFlash(false);
    setFeedOffset(0);

    if (sfxOn) stopAudioRef.current = playThermalPrintFeed(2000);

    const duration = 2000;
    const start = performance.now();
    let rafId = 0;
    let lastPct = -1;

    const step = (now: number) => {
      const raw = Math.min(1, (now - start) / duration);
      // Slight stepper line-feed micro-cadence (feels like real 203 DPI thermal feed!)
      const eased = 1 - Math.pow(1 - raw, 2.2);
      const stepped =
        raw < 0.96
          ? Math.floor(eased * 34) / 34 + (eased * 34 - Math.floor(eased * 34)) * 0.45 / 34
          : eased;

      const translateY = -(1 - stepped) * 100;
      paper.style.transform = `translate3d(0, ${translateY.toFixed(2)}%, 0)`;

      // Subtle micro chassis vibration while rolling
      if (chassisRef.current && raw < 0.98) {
        const vib = Math.sin(now * 0.08) * 0.45;
        chassisRef.current.style.transform = `translate3d(0, ${vib.toFixed(2)}px, 0)`;
      } else if (chassisRef.current) {
        chassisRef.current.style.transform = '';
      }

      const pct = Math.round(raw * 100);
      if (pct !== lastPct) {
        lastPct = pct;
        if (pctRef.current) pctRef.current.textContent = `${pct}%`;
        if (barRef.current) barRef.current.style.transform = `scaleX(${raw.toFixed(3)})`;
      }

      if (raw < 1) {
        rafId = window.requestAnimationFrame(step);
      } else {
        setPrinting(false);
        // Slam the VERIFIED rubber stamp with bounce + thump sound!
        window.setTimeout(() => {
          setStamped(true);
          if (sfxOn) playStampThumpSound();
        }, 120);
      }
    };

    paper.style.transform = 'translate3d(0, -100%, 0)';
    rafId = window.requestAnimationFrame(step);

    return () => {
      window.cancelAnimationFrame(rafId);
      stopAudioRef.current?.();
      stopAudioRef.current = null;
    };
  }, [runId, receipt.trackingId, sfxOn]);

  const handleFeedNudge = () => {
    if (printing || tearing) return;
    if (sfxOn) playClickTick();
    setFeedOffset((o) => Math.min(36, o + 12));
  };

  const handleTearDownload = () => {
    if (tearing) return;
    setCutterFlash(true);
    if (sfxOn) playPaperTearSound();

    window.setTimeout(() => {
      setTearing(true);
      downloadReceiptPng(receipt);
      onDownloaded(receipt.trackingId);
    }, 110);

    window.setTimeout(() => {
      onClose();
    }, 820);
  };

  return (
    <div className="thermal-modal-overlay fixed inset-0 z-[90] flex flex-col items-center justify-start overflow-y-auto bg-black/82 px-3 py-4 sm:py-7">
      {/* Real Brushed-Aluminum Thermal POS Chassis */}
      <div
        ref={chassisRef}
        className="no-print relative z-20 w-full max-w-[492px] rounded-[26px] border border-white/15 bg-gradient-to-b from-[#31363d] via-[#1c2026] to-[#111317] p-4 shadow-[0_32px_70px_-14px_rgba(0,0,0,0.95),inset_0_1px_0_rgba(255,255,255,0.28)] will-change-transform"
      >
        {/* Corner screws */}
        <span className="pointer-events-none absolute left-3 top-3 h-2 w-2 rounded-full border border-black/60 bg-gradient-to-br from-slate-400 to-slate-700" />
        <span className="pointer-events-none absolute right-3 top-3 h-2 w-2 rounded-full border border-black/60 bg-gradient-to-br from-slate-400 to-slate-700" />

        {/* Header Row */}
        <div className="flex flex-wrap items-center justify-between gap-2 px-1">
          <div className="flex items-center gap-2.5">
            <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-[#0A0A0A] text-base font-black text-[#C7FF2E] shadow-inner ring-1 ring-[#C7FF2E]/45">
              ✦
            </div>
            <div>
              <p className="font-mono text-xs font-extrabold tracking-wide text-white sm:text-sm">
                OPAREEX // OPX-T90X
              </p>
              <p className="font-mono text-[10px] tracking-wider text-slate-400">
                DIRECT THERMAL POS · 203 DPI
              </p>
            </div>
          </div>

          <div className="flex items-center gap-1.5">
            <button
              onClick={() => {
                if (sfxOn) playClickTick();
                setSfxOn((v) => !v);
              }}
              className={`inline-flex items-center gap-1 rounded-lg border px-2.5 py-1.5 font-mono text-[10px] font-bold ${
                sfxOn
                  ? 'border-[#C7FF2E]/55 bg-[#C7FF2E]/12 text-[#C7FF2E]'
                  : 'border-white/15 bg-white/5 text-slate-400'
              }`}
            >
              {sfxOn ? <Volume2 className="h-3 w-3" /> : <VolumeX className="h-3 w-3" />}
              SFX: {sfxOn ? 'ON' : 'OFF'}
            </button>
            <button
              onClick={handleFeedNudge}
              title="Feed extra paper"
              className="inline-flex items-center gap-1 rounded-lg border border-white/15 bg-white/5 px-2 py-1.5 font-mono text-[10px] font-bold text-slate-200 hover:bg-white/12"
            >
              <ArrowDown className="h-3 w-3" /> FEED
            </button>
            <button
              onClick={() => {
                if (sfxOn) playClickTick();
                setRunId((n) => n + 1);
              }}
              title="Reprint"
              className="rounded-lg border border-white/15 bg-white/5 p-1.5 text-slate-200 hover:bg-white/12"
            >
              <RotateCcw className="h-3.5 w-3.5" />
            </button>
            <button
              onClick={onClose}
              className="inline-flex items-center gap-1 rounded-lg border border-white/15 bg-white/5 px-2.5 py-1.5 font-mono text-[10px] font-bold text-slate-200 hover:bg-white/15"
            >
              <X className="h-3 w-3" /> CLOSE
            </button>
          </div>
        </div>

        {/* Physical Hardware LEDs + Thermal Paper Slot */}
        <div className="mt-3.5 flex items-center gap-3 px-1">
          <div className="flex shrink-0 items-center gap-2 rounded-lg border border-black/50 bg-[#0d0f12] px-2.5 py-1.5 font-mono text-[9px] font-bold text-slate-400">
            <span className="inline-flex items-center gap-1">
              <span className="h-2 w-2 rounded-full bg-[#C7FF2E] shadow-[0_0_8px_#C7FF2E]" /> PWR
            </span>
            <span className="inline-flex items-center gap-1">
              <span
                className={`h-2 w-2 rounded-full ${
                  printing
                    ? 'bg-amber-400 shadow-[0_0_8px_#fbbf24] animate-pulse'
                    : 'bg-slate-600'
                }`}
              />
              DATA
            </span>
          </div>

          <div className="relative h-3.5 flex-1 overflow-hidden rounded-full border border-black bg-gradient-to-b from-[#cfd3d6] via-[#f7f7f1] to-[#aeb3b8] shadow-[inset_0_2px_4px_rgba(0,0,0,0.45)]">
            {printing && (
              <div className="thermal-head-glow absolute inset-0" />
            )}
          </div>
          <span className="shrink-0 font-mono text-[9.5px] font-bold tracking-wider text-slate-300">
            80MM
          </span>
        </div>

        {/* Live Status Display + Micro Progress Bar */}
        <div className="mt-3 overflow-hidden rounded-xl border border-[#C7FF2E]/40 bg-[#0A0A0A]/85 px-3.5 py-2 font-mono text-[11px] font-bold">
          <div className="flex items-center justify-between">
            <span className="inline-flex items-center gap-2 text-[#C7FF2E]">
              <span
                className={`h-2 w-2 rounded-full bg-[#C7FF2E] ${
                  printing ? 'animate-pulse' : ''
                }`}
              />
              {printing ? 'PRINTING THERMAL PAPER...' : tearing ? 'TEARING SHEET...' : 'PRINTED · READY'}
            </span>
            <span ref={pctRef} className="tabular-nums text-[#C7FF2E]">
              0%
            </span>
          </div>
          <div className="mt-1.5 h-1 overflow-hidden rounded-full bg-white/10">
            <div
              ref={barRef}
              className="h-full origin-left rounded-full bg-[#C7FF2E]"
              style={{ transform: 'scaleX(0)' }}
            />
          </div>
        </div>

        {/* Metallic Serrated Cutter Slot + Flash */}
        <div className="relative mt-3 h-3.5 overflow-hidden rounded-t-lg border-b border-black bg-[#0d0f12] px-2 pt-1.5">
          <div
            className="h-1.5 w-full opacity-60"
            style={{
              backgroundImage: 'repeating-linear-gradient(90deg, #9ca3af 0 3px, transparent 3px 6px)',
            }}
          />
          {cutterFlash && <div className="thermal-cutter-flash pointer-events-none absolute inset-0" />}
        </div>
      </div>

      {/* Extruding Thermal Paper (GPU transform-only, zero lag!) */}
      <div className="relative z-10 -mt-2 w-full max-w-[436px] overflow-hidden px-1 pb-2">
        <div
          style={{
            transform: `translate3d(0, ${feedOffset}px, 0)`,
            transition: 'transform 0.25s cubic-bezier(0.22, 1, 0.36, 1)',
          }}
        >
          <div
            ref={paperRef}
            className={`printable-receipt relative mx-auto bg-[#F4F4ED] font-mono text-[#111111] shadow-[0_26px_55px_-14px_rgba(0,0,0,0.88)] will-change-transform ${
              tearing ? 'thermal-tear-fly' : ''
            }`}
            style={{
              backgroundImage:
                'radial-gradient(rgba(0,0,0,0.03) 1px, transparent 0)',
              backgroundSize: '14px 14px',
            }}
          >
            {/* Top shadow emerging from slot */}
            <div className="pointer-events-none h-5 w-full bg-gradient-to-b from-black/28 to-transparent" />

            <div className="px-6 pb-6 pt-1">
              <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-xl bg-[#121414] text-xl font-black text-[#C7FF2E] shadow-md">
                ✦
              </div>

              <h2 className="mt-3 text-center font-sans text-xl font-black tracking-[0.12em] text-[#111111]">
                {receipt.businessName.toUpperCase()}
              </h2>
              <p className="mt-1 text-center text-[10px] tracking-[0.14em] text-[#555555]">
                {receipt.businessTagline.toUpperCase()}
              </p>
              <p className="text-center text-[10px] tracking-[0.08em] text-[#666666]">
                {receipt.businessContact.toUpperCase()}
              </p>

              <div className="mt-4 bg-[#111111] py-2 text-center text-xs font-black tracking-[0.2em] text-[#F7F7F1]">
                {receipt.bannerTitle.toUpperCase()}
              </div>

              <div className="mt-4 space-y-1 text-[11px]">
                <div className="flex justify-between gap-2">
                  <span className="text-[#666666]">MERCHANT ID</span>
                  <span className="font-bold">{receipt.merchantId}</span>
                </div>
                <div className="flex justify-between gap-2">
                  <span className="text-[#666666]">TRACKING ID</span>
                  <span className="font-bold">{receipt.trackingId}</span>
                </div>
                <div className="flex justify-between gap-2">
                  <span className="text-[#666666]">ISSUED (BST)</span>
                  <span className="font-bold">{receipt.issuedAt}</span>
                </div>
              </div>

              <div className="my-3 border-b border-t-2 border-[#111111] py-[1px]" />

              <div className="flex justify-between border-b border-dashed border-[#333333] pb-1.5 text-[10.5px] font-bold">
                <span>NO &nbsp;SCOPE / ITEM</span>
                <span>STAT / AMT</span>
              </div>
              <div className="mt-2 space-y-1.5 text-[11.5px]">
                {receipt.lines.map((line) => (
                  <div key={line.no + line.label} className="flex items-start justify-between gap-2 font-bold">
                    <span className="min-w-0 truncate">
                      {line.no} &nbsp;{line.label}
                    </span>
                    <span className="shrink-0">{line.value}</span>
                  </div>
                ))}
              </div>

              {receipt.totalLabel && receipt.totalValue && (
                <div className="mt-3 flex justify-between border-t border-[#111111] pt-2 text-xs font-black">
                  <span>{receipt.totalLabel}</span>
                  <span>{receipt.totalValue}</span>
                </div>
              )}

              <div className="my-3 border-t border-dashed border-[#888888]" />

              <div className="space-y-1 text-[11px]">
                {receipt.metaRows.map((row) => (
                  <div key={row.label} className="flex justify-between gap-2">
                    <span className="text-[#666666]">{row.label}</span>
                    <span className="text-right font-bold">{row.value}</span>
                  </div>
                ))}
              </div>

              <div className="my-3 border-t border-dashed border-[#CCCCCC]" />

              <div className="space-y-1 text-[11px]">
                <div className="flex justify-between gap-2">
                  <span className="text-[#666666]">CLIENT</span>
                  <span className="font-bold">{receipt.clientName || '-'}</span>
                </div>
                <div className="flex justify-between gap-2">
                  <span className="text-[#666666]">PHONE</span>
                  <span className="font-bold">{receipt.clientPhone || '-'}</span>
                </div>
                <div className="flex justify-between gap-2">
                  <span className="text-[#666666]">ADDRESS</span>
                  <span className="max-w-[65%] truncate text-right font-bold">{receipt.clientAddress || '-'}</span>
                </div>
              </div>

              <div className="mt-4 border-l-4 border-[#111111] bg-black/[0.045] px-3 py-2 text-[11px] font-semibold leading-snug text-[#222222]">
                {receipt.note}
              </div>

              {/* QR + Animated Slamming Rubber Stamp */}
              <div className="mt-5 flex items-center justify-between gap-4">
                <ThermalQr seed={receipt.trackingId} />
                <div className="flex flex-1 flex-col items-center text-center">
                  <div
                    className={`border-[2.5px] border-[#111111] px-3.5 py-1.5 text-[12px] font-black tracking-[0.14em] text-[#111111] ${
                      stamped ? 'stamp-slam opacity-100' : 'opacity-0'
                    }`}
                  >
                    {receipt.stampText}
                  </div>
                  <p className="mt-2 text-[9px] font-bold tracking-[0.1em] text-[#666666]">
                    SCAN TO TRACK LIVE PROGRESS
                  </p>
                </div>
              </div>

              <div className="mt-5 text-center">
                <ThermalBarcode code={receipt.trackingId} />
                <p className="mt-1.5 text-[10px] font-bold tracking-[0.18em] text-[#222222]">
                  * {receipt.trackingId} *
                </p>
                <p className="mt-1 text-[9.5px] tracking-[0.14em] text-[#666666]">
                  THANK YOU FOR BUILDING WITH {receipt.businessName.toUpperCase()}
                </p>
              </div>
            </div>

            {/* Fast lightweight serrated paper edge */}
            <div className="thermal-zigzag h-3 w-full" />
          </div>
        </div>
      </div>

      {/* Bottom Action Pills */}
      <div className="no-print relative z-20 mt-3 flex flex-wrap items-center justify-center gap-3">
        <button
          onClick={handleTearDownload}
          disabled={tearing}
          className="inline-flex items-center gap-2 rounded-full bg-[#C7FF2E] px-6 py-3 text-sm font-extrabold text-[#0A0A0A] shadow-[0_12px_28px_-8px_rgba(199,255,46,0.72)] transition hover:scale-105 disabled:opacity-60"
        >
          <Scissors className="h-4 w-4" />
          Tear &amp; Fly to Downloads
        </button>
        <button
          onClick={() => window.print()}
          className="inline-flex items-center gap-2 rounded-full bg-[#F7F7F1] px-6 py-3 text-sm font-extrabold text-[#0A0A0A] shadow-xl transition hover:scale-105"
        >
          Print Real Copy <ExternalLink className="h-4 w-4" />
        </button>
      </div>
    </div>
  );
}
