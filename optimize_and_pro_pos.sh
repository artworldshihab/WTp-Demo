set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/6 Optimizing src/utils/thermalAudio.ts (stepper motor + stamp thump + tear + button click)..."
cat << 'OPX_EOF' > src/utils/thermalAudio.ts
function getCtx(): AudioContext | null {
  try {
    const AudioCtx =
      window.AudioContext ||
      (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    return AudioCtx ? new AudioCtx() : null;
  } catch {
    return null;
  }
}

export function playThermalPrintFeed(durationMs = 2000): () => void {
  const ctx = getCtx();
  if (!ctx) return () => undefined;

  const now = ctx.currentTime;
  const durationSec = durationMs / 1000;
  let stopped = false;

  try {
    const bufSize = Math.floor(ctx.sampleRate * durationSec);
    const buffer = ctx.createBuffer(1, bufSize, ctx.sampleRate);
    const data = buffer.getChannelData(0);

    // Authentic line-by-line stepper pulse modulation
    for (let i = 0; i < bufSize; i++) {
      const t = i / ctx.sampleRate;
      const lineTick = Math.sin(t * Math.PI * 2 * 18) > -0.1 ? 1.0 : 0.18;
      const microChatter = Math.sin(t * Math.PI * 2 * 120) > 0 ? 1.0 : 0.65;
      data[i] = (Math.random() * 2 - 1) * 0.085 * lineTick * microChatter;
    }

    const noise = ctx.createBufferSource();
    noise.buffer = buffer;

    const bp = ctx.createBiquadFilter();
    bp.type = 'bandpass';
    bp.frequency.setValueAtTime(1750, now);
    bp.frequency.linearRampToValueAtTime(2150, now + durationSec);
    bp.Q.value = 1.9;

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.001, now);
    gain.gain.linearRampToValueAtTime(0.2, now + 0.06);
    gain.gain.setValueAtTime(0.18, now + durationSec - 0.14);
    gain.gain.exponentialRampToValueAtTime(0.001, now + durationSec);

    noise.connect(bp);
    bp.connect(gain);
    gain.connect(ctx.destination);
    noise.start(now);

    // Soft stepper motor whine
    const osc = ctx.createOscillator();
    osc.type = 'triangle';
    osc.frequency.setValueAtTime(160, now);
    osc.frequency.linearRampToValueAtTime(192, now + durationSec);

    const oscGain = ctx.createGain();
    oscGain.gain.setValueAtTime(0.001, now);
    oscGain.gain.linearRampToValueAtTime(0.025, now + 0.08);
    oscGain.gain.exponentialRampToValueAtTime(0.001, now + durationSec);

    osc.connect(oscGain);
    oscGain.connect(ctx.destination);
    osc.start(now);
    osc.stop(now + durationSec + 0.04);

    window.setTimeout(() => {
      if (!stopped) ctx.close().catch(() => undefined);
    }, durationMs + 180);
  } catch {
    ctx.close().catch(() => undefined);
  }

  return () => {
    stopped = true;
    ctx.close().catch(() => undefined);
  };
}

export function playStampThumpSound(): void {
  const ctx = getCtx();
  if (!ctx) return;

  try {
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    osc.type = 'sine';
    osc.frequency.setValueAtTime(165, now);
    osc.frequency.exponentialRampToValueAtTime(48, now + 0.11);

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.28, now);
    gain.gain.exponentialRampToValueAtTime(0.001, now + 0.14);

    osc.connect(gain);
    gain.connect(ctx.destination);
    osc.start(now);
    osc.stop(now + 0.15);

    window.setTimeout(() => ctx.close().catch(() => undefined), 220);
  } catch {
    ctx.close().catch(() => undefined);
  }
}

export function playPaperTearSound(): void {
  const ctx = getCtx();
  if (!ctx) return;

  try {
    const now = ctx.currentTime;
    const dur = 0.3;
    const bufSize = Math.floor(ctx.sampleRate * dur);
    const buffer = ctx.createBuffer(1, bufSize, ctx.sampleRate);
    const data = buffer.getChannelData(0);
    for (let i = 0; i < bufSize; i++) {
      const p = i / bufSize;
      const env = Math.pow(Math.sin(p * Math.PI), 0.7) * (0.75 + 0.25 * Math.sin(p * 85));
      data[i] = (Math.random() * 2 - 1) * env * 0.55;
    }

    const src = ctx.createBufferSource();
    src.buffer = buffer;

    const hp = ctx.createBiquadFilter();
    hp.type = 'bandpass';
    hp.frequency.setValueAtTime(1900, now);
    hp.frequency.exponentialRampToValueAtTime(4200, now + dur);
    hp.Q.value = 0.9;

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.32, now);
    gain.gain.exponentialRampToValueAtTime(0.001, now + dur);

    src.connect(hp);
    hp.connect(gain);
    gain.connect(ctx.destination);
    src.start(now);

    window.setTimeout(() => ctx.close().catch(() => undefined), 420);
  } catch {
    ctx.close().catch(() => undefined);
  }
}

export function playClickTick(): void {
  const ctx = getCtx();
  if (!ctx) return;
  try {
    const now = ctx.currentTime;
    const osc = ctx.createOscillator();
    osc.type = 'square';
    osc.frequency.setValueAtTime(720, now);
    osc.frequency.exponentialRampToValueAtTime(240, now + 0.035);
    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.07, now);
    gain.gain.exponentialRampToValueAtTime(0.001, now + 0.04);
    osc.connect(gain);
    gain.connect(ctx.destination);
    osc.start(now);
    osc.stop(now + 0.045);
    window.setTimeout(() => ctx.close().catch(() => undefined), 100);
  } catch {
    ctx.close().catch(() => undefined);
  }
}
OPX_EOF

echo "2/6 Replacing heavy ThermalPrinterModal with ultra-realistic zero-lag OPX-T90X..."
cat << 'OPX_EOF' > src/components/ThermalPrinterModal.tsx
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
OPX_EOF

echo "3/6 Making LuxuryBackground ultra-lightweight (locked 60/120fps, zero fan lag)..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
import { useTheme } from '../data/themes';

/**
 * High-FPS hardware-composited luxury background.
 * Replaces heavy stacked 60fps canvas + mouse-blur repaints with ultra-smooth GPU layers.
 */
export function LuxuryBackground() {
  const { theme } = useTheme();

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden transition-colors duration-500"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      {/* Crisp GPU-composited ambient aurora pools (transform-only, ultra fast) */}
      <div
        className="absolute -left-[14%] -top-[18%] h-[620px] w-[620px] rounded-full opacity-90"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 66%)' }}
      />
      <div
        className="absolute -right-[14%] top-[8%] h-[580px] w-[580px] rounded-full opacity-90"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 68%)' }}
      />
      <div
        className="absolute bottom-[-22%] left-[22%] h-[560px] w-[760px] rounded-full opacity-80"
        style={{ background: 'radial-gradient(circle, var(--orb-3) 0%, transparent 70%)' }}
      />

      {/* Single subtle architectural grid */}
      <div
        className="absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, var(--border) 1px, transparent 1px), linear-gradient(to bottom, var(--border) 1px, transparent 1px)',
          backgroundSize: '68px 68px',
          opacity: theme.mode === 'light' ? 0.55 : 0.34,
          maskImage:
            'radial-gradient(ellipse 90% 80% at 50% 40%, rgba(0,0,0,0.85) 35%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 90% 80% at 50% 40%, rgba(0,0,0,0.85) 35%, transparent 100%)',
        }}
      />
    </div>
  );
}
OPX_EOF

echo "4/6 Making CustomCursor auto-sleep when idle (0% idle CPU)..."
cat << 'OPX_EOF' > src/components/CustomCursor.tsx
import { useEffect, useRef } from 'react';

function damp(current: number, target: number, lambda: number, dt: number): number {
  return current + (target - current) * (1 - Math.exp(-lambda * dt));
}

export function CustomCursor() {
  const dotRef = useRef<HTMLDivElement>(null);
  const ringRef = useRef<HTMLDivElement>(null);
  const rippleRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (window.matchMedia('(pointer: coarse)').matches) return;
    const dot = dotRef.current;
    const ring = ringRef.current;
    const ripple = rippleRef.current;
    if (!dot || !ring || !ripple) return;

    let tx = window.innerWidth * 0.5;
    let ty = window.innerHeight * 0.5;
    let rx = tx;
    let ry = ty;
    let visible = false;
    let hovering = false;
    let pressed = false;
    let scaleCur = 1;
    let last = performance.now();
    let rafId = 0;

    const tick = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;

      rx = damp(rx, tx, 18, dt);
      ry = damp(ry, ty, 18, dt);
      const targetScale = pressed ? 0.78 : hovering ? 1.42 : 1;
      scaleCur = damp(scaleCur, targetScale, 20, dt);

      dot.style.transform = `translate3d(${tx - 3.5}px, ${ty - 3.5}px, 0) scale(${pressed ? 0.7 : 1})`;
      ring.style.transform = `translate3d(${rx - 15}px, ${ry - 15}px, 0) scale(${scaleCur.toFixed(3)})`;
      ring.style.borderColor = hovering ? 'var(--accent)' : 'color-mix(in srgb, var(--accent) 55%, var(--muted))';

      const done =
        Math.abs(tx - rx) < 0.2 &&
        Math.abs(ty - ry) < 0.2 &&
        Math.abs(targetScale - scaleCur) < 0.005;

      if (!done) {
        rafId = window.requestAnimationFrame(tick);
      } else {
        rafId = 0;
      }
    };

    const kick = () => {
      if (!rafId) {
        last = performance.now();
        rafId = window.requestAnimationFrame(tick);
      }
    };

    const onMove = (e: PointerEvent) => {
      tx = e.clientX;
      ty = e.clientY;
      if (!visible) {
        visible = true;
        dot.style.opacity = '1';
        ring.style.opacity = '1';
      }
      const target = e.target as HTMLElement | null;
      hovering = Boolean(target?.closest('button, a, input, select, textarea, [role="button"]'));
      kick();
    };

    const onDown = (e: PointerEvent) => {
      pressed = true;
      ripple.style.left = `${e.clientX}px`;
      ripple.style.top = `${e.clientY}px`;
      ripple.classList.remove('cursor-ripple-active');
      void ripple.offsetWidth;
      ripple.classList.add('cursor-ripple-active');
      kick();
    };
    const onUp = () => { pressed = false; kick(); };
    const onLeave = () => {
      visible = false;
      dot.style.opacity = '0';
      ring.style.opacity = '0';
    };

    window.addEventListener('pointermove', onMove, { passive: true });
    window.addEventListener('pointerdown', onDown, { passive: true });
    window.addEventListener('pointerup', onUp, { passive: true });
    document.addEventListener('mouseleave', onLeave);

    return () => {
      window.removeEventListener('pointermove', onMove);
      window.removeEventListener('pointerdown', onDown);
      window.removeEventListener('pointerup', onUp);
      document.removeEventListener('mouseleave', onLeave);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, []);

  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-[100] hidden lg:block">
      <div
        ref={dotRef}
        className="fixed left-0 top-0 h-[7px] w-[7px] rounded-full opacity-0 will-change-transform"
        style={{ backgroundColor: 'var(--accent)', transition: 'opacity 0.18s ease' }}
      />
      <div
        ref={ringRef}
        className="fixed left-0 top-0 h-[30px] w-[30px] rounded-full border-[1.5px] opacity-0 will-change-transform"
        style={{ transition: 'opacity 0.18s ease, border-color 0.18s ease' }}
      />
      <div ref={rippleRef} className="cursor-ripple" />
    </div>
  );
}
OPX_EOF

echo "5/6 Making useSmoothMotion.ts lightweight (no 3D card tilt reflows)..."
cat << 'OPX_EOF' > src/hooks/useSmoothMotion.ts
import { useEffect, type RefObject } from 'react';

export function usePointerSpotlight(_ref: RefObject<HTMLDivElement | null>) {
  // Kept for API compatibility — replaced by zero-cost static GPU aurora layers.
}

export function useScrollProgress(ref: RefObject<HTMLDivElement | null>, depKey: string) {
  useEffect(() => {
    const bar = ref.current;
    if (!bar) return;

    let rafId = 0;
    const update = () => {
      const doc = document.documentElement;
      const max = Math.max(1, doc.scrollHeight - doc.clientHeight);
      const ratio = Math.min(1, Math.max(0, window.scrollY / max));
      bar.style.transform = `scaleX(${ratio.toFixed(4)})`;
      rafId = 0;
    };

    const onScroll = () => {
      if (!rafId) rafId = window.requestAnimationFrame(update);
    };

    update();
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => {
      window.removeEventListener('scroll', onScroll);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, [ref, depKey]);
}

export function useRevealOnScroll(depKey: string) {
  useEffect(() => {
    const nodes = Array.from(document.querySelectorAll<HTMLElement>('[data-reveal]'));
    if (!nodes.length) return;
    const io = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-revealed');
            io.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.05 }
    );
    nodes.forEach((n) => io.observe(n));
    return () => io.disconnect();
  }, [depKey]);
}
OPX_EOF

echo "6/6 Replacing heavy blur-repaint CSS with ultra-fast 120fps Liquid Glass & POS FX..."
cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --bg: #0a0a0a;
  --surface: rgba(22, 24, 22, 0.56);
  --surface-solid: #121412;
  --accent: #c7ff2e;
  --accent-hover: #d6ff61;
  --accent-ink: #0a0a0a;
  --secondary: #c9d0d6;
  --text: #f7f7f1;
  --muted: #c9d0d6;
  --subtle: #8b949e;
  --border: rgba(201, 208, 214, 0.18);
  --orb-1: rgba(199, 255, 46, 0.22);
  --orb-2: rgba(201, 208, 214, 0.16);
  --orb-3: rgba(111, 119, 128, 0.18);
  --ease-silk: cubic-bezier(0.22, 1, 0.36, 1);
}

@layer base {
  html {
    background-color: var(--bg);
    color: var(--text);
    scroll-behavior: smooth;
    -webkit-tap-highlight-color: transparent;
  }
  body {
    min-height: 100dvh;
    background-color: var(--bg);
    color: var(--text);
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', 'Noto Sans Arabic', system-ui, sans-serif;
    overflow-x: clip;
    line-height: 1.5;
  }
  button:not(:disabled), a {
    transition: transform 0.18s var(--ease-silk), background-color 0.18s ease, border-color 0.18s ease, opacity 0.18s ease;
  }
  button:not(:disabled):active { transform: scale(0.965); }
  input, select, textarea {
    color: var(--text);
    background-color: color-mix(in srgb, var(--text) 6%, transparent);
    border-color: var(--border);
  }
  input:focus, select:focus, textarea:focus {
    border-color: var(--accent);
    outline: none;
  }
}

/* Universal Theme Bridges */
.bg-\[\#0A0A0A\] { background-color: var(--bg) !important; }
.bg-\[\#0A0A0A\]\/55, .bg-\[\#0A0A0A\]\/70, .bg-\[\#0A0A0A\]\/75, .bg-\[\#0A0A0A\]\/80, .bg-\[\#0A0A0A\]\/92 {
  background-color: color-mix(in srgb, var(--bg) 68%, transparent) !important;
}
.bg-\[\#C7FF2E\] { background-color: var(--accent) !important; color: var(--accent-ink) !important; }
.bg-\[\#C7FF2E\]\/10, .bg-\[\#C7FF2E\]\/12, .bg-\[\#C7FF2E\]\/15 {
  background-color: color-mix(in srgb, var(--accent) 16%, transparent) !important;
}
.text-\[\#C7FF2E\] { color: var(--accent) !important; }
.text-\[\#F7F7F1\] { color: var(--text) !important; }
.text-\[\#C9D0D6\], .text-\[\#C9D0D6\]\/85 { color: var(--muted) !important; }
.text-\[\#6F7780\] { color: var(--subtle) !important; }
.border-\[\#C7FF2E\], .border-\[\#C7FF2E\]\/35, .border-\[\#C7FF2E\]\/40, .border-\[\#C7FF2E\]\/50 {
  border-color: color-mix(in srgb, var(--accent) 52%, transparent) !important;
}
.border-\[\#C9D0D6\]\/12, .border-\[\#C9D0D6\]\/14, .border-\[\#C9D0D6\]\/15, .border-\[\#C9D0D6\]\/18, .border-\[\#C9D0D6\]\/20, .border-\[\#C9D0D6\]\/25, .border-\[\#C9D0D6\]\/28, .border-\[\#C9D0D6\]\/35 {
  border-color: var(--border) !important;
}
.bg-\[\#F7F7F1\]\/\[0\.015\], .bg-\[\#F7F7F1\]\/\[0\.018\], .bg-\[\#F7F7F1\]\/\[0\.025\], .bg-\[\#F7F7F1\]\/\[0\.03\], .bg-\[\#F7F7F1\]\/\[0\.04\], .bg-\[\#F7F7F1\]\/\[0\.05\], .bg-\[\#F7F7F1\]\/\[0\.06\], .bg-\[\#F7F7F1\]\/\[0\.08\] {
  background-color: color-mix(in srgb, var(--text) 6%, transparent) !important;
}

/* Light Mode Contrast Audit */
[data-theme-mode="light"] .text-white,
[data-theme-mode="light"] .text-slate-100,
[data-theme-mode="light"] .text-slate-200 { color: var(--text) !important; }
[data-theme-mode="light"] .text-slate-300,
[data-theme-mode="light"] .text-slate-400,
[data-theme-mode="light"] .text-slate-500 { color: var(--muted) !important; }
[data-theme-mode="light"] .text-emerald-200,
[data-theme-mode="light"] .text-emerald-300,
[data-theme-mode="light"] .text-teal-200,
[data-theme-mode="light"] .text-teal-300,
[data-theme-mode="light"] .text-sky-200,
[data-theme-mode="light"] .text-sky-300,
[data-theme-mode="light"] .text-amber-200,
[data-theme-mode="light"] .text-amber-300,
[data-theme-mode="light"] .text-orange-200,
[data-theme-mode="light"] .text-rose-200,
[data-theme-mode="light"] .text-rose-300 { color: var(--text) !important; }
[data-theme-mode="light"] input,
[data-theme-mode="light"] select,
[data-theme-mode="light"] textarea {
  background-color: rgba(255, 255, 255, 0.78) !important;
  color: var(--text) !important;
  border-color: rgba(15, 23, 42, 0.14) !important;
}
[data-theme-mode="light"] .bg-\[\#1B2410\],
[data-theme-mode="light"] .bg-\[\#161818\],
[data-theme-mode="light"] .bg-\[\#121414\],
[data-theme-mode="light"] .bg-\[\#151717\] {
  background-color: color-mix(in srgb, var(--accent) 10%, rgba(255,255,255,0.82)) !important;
  color: var(--text) !important;
}

/* ULTRA-FAST LIQUID GLASS (zero nested blur-30px lag!) */
.glass-card {
  background: linear-gradient(
    145deg,
    color-mix(in srgb, var(--text) 8%, transparent) 0%,
    color-mix(in srgb, var(--surface-solid) 66%, transparent) 100%
  );
  border: 1px solid var(--border);
  box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.16), 0 14px 36px -22px rgba(0, 0, 0, 0.55);
}
[data-theme-mode="light"] .glass-card {
  background: linear-gradient(145deg, rgba(255,255,255,0.72) 0%, rgba(255,255,255,0.5) 100%);
  border: 1px solid rgba(255,255,255,0.8);
  box-shadow: inset 0 1px 0 #fff, 0 12px 30px -18px rgba(15, 23, 42, 0.14);
}
.glass-card-hover {
  transition: transform 0.24s var(--ease-silk), border-color 0.2s ease, box-shadow 0.24s ease;
}
.glass-card-hover:hover {
  transform: translate3d(0, -3px, 0);
  border-color: color-mix(in srgb, var(--accent) 65%, transparent);
}

/* Light, silky translucent blur ONLY on outer floating docks */
.liquid-dock {
  background: color-mix(in srgb, var(--surface-solid) 66%, transparent);
  backdrop-filter: blur(14px) saturate(145%);
  -webkit-backdrop-filter: blur(14px) saturate(145%);
  border: 1px solid var(--border);
  box-shadow: inset 0 1px 0 rgba(255,255,255,0.18), 0 16px 40px -22px rgba(0,0,0,0.45);
  transition: width 0.26s var(--ease-silk);
}
[data-theme-mode="light"] .liquid-dock {
  background: rgba(255, 255, 255, 0.62);
  border: 1px solid rgba(255, 255, 255, 0.85);
}
.mobile-bottom-dock {
  background: color-mix(in srgb, var(--surface-solid) 78%, transparent);
  backdrop-filter: blur(14px);
  -webkit-backdrop-filter: blur(14px);
  border-top: 1px solid var(--border);
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
}
[data-theme-mode="light"] .mobile-bottom-dock {
  background: rgba(255, 255, 255, 0.72);
}

.holo-border {
  border-radius: 1.3rem;
  padding: 1.5px;
  background: linear-gradient(140deg, var(--accent), var(--text) 45%, var(--subtle));
}
.holo-inner {
  border-radius: calc(1.3rem - 1.5px);
  background: color-mix(in srgb, var(--surface-solid) 86%, transparent);
}
[data-theme-mode="light"] .holo-inner { background: rgba(255, 255, 255, 0.84); }

/* Crisp lightweight buttons */
.nav-tab-active {
  background: var(--accent) !important;
  color: var(--accent-ink) !important;
  box-shadow: 0 6px 18px -6px color-mix(in srgb, var(--accent) 68%, transparent);
}
.btn-liquid {
  position: relative; overflow: hidden;
  color: var(--accent-ink) !important;
  background: var(--accent);
  box-shadow: inset 0 1px 0 rgba(255,255,255,0.55), 0 10px 26px -10px color-mix(in srgb, var(--accent) 55%, transparent);
}
.btn-liquid:hover {
  background: var(--accent-hover);
  transform: translate3d(0, -1.5px, 0);
}
.btn-glass-pro {
  background: color-mix(in srgb, var(--text) 6%, transparent);
  border: 1px solid var(--border);
  color: var(--text);
}
.btn-glass-pro:hover {
  border-color: var(--accent);
  background: color-mix(in srgb, var(--accent) 12%, transparent);
}

.text-aurora, .text-aurora-fast {
  background: linear-gradient(90deg, var(--accent) 0%, var(--text) 55%, var(--accent) 100%);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
}

.scroll-progress-bar {
  position: fixed; top: 0; left: 0; right: 0; height: 2px; z-index: 60;
  transform-origin: left center; transform: scaleX(0);
  background: var(--accent); pointer-events: none;
}

[data-reveal] {
  opacity: 0; transform: translate3d(0, 14px, 0);
  transition: opacity 0.4s var(--ease-silk), transform 0.4s var(--ease-silk);
}
[data-reveal].is-revealed { opacity: 1; transform: translate3d(0, 0, 0); }

/* Smooth View Transition (GPU-only, crisp & instant!) */
@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 10px, 0); }
  100% { opacity: 1; transform: translate3d(0, 0, 0); }
}
.animate-view-enter { animation: opxViewEnter 0.28s var(--ease-silk) both; }
.animate-fade-in-up { animation: opxViewEnter 0.3s var(--ease-silk) both; }
@keyframes opxSlideInLeft { 0% { transform: translate3d(-100%, 0, 0); } 100% { transform: translate3d(0, 0, 0); } }
.animate-slide-in-left { animation: opxSlideInLeft 0.28s var(--ease-silk) both; }
@keyframes opxSlideInRight { 0% { opacity: 0; transform: translate3d(20px,0,0); } 100% { opacity: 1; transform: translate3d(0,0,0); } }
.animate-slide-in-right { animation: opxSlideInRight 0.26s var(--ease-silk) both; }

/* Cursor click ripple */
.cursor-ripple {
  position: fixed; width: 10px; height: 10px; border-radius: 999px;
  border: 1.5px solid var(--accent); transform: translate(-50%, -50%) scale(0);
  opacity: 0; pointer-events: none;
}
.cursor-ripple-active { animation: opxCursorRipple 0.42s var(--ease-silk) forwards; }
@keyframes opxCursorRipple {
  0% { transform: translate(-50%, -50%) scale(0.4); opacity: 0.85; }
  100% { transform: translate(-50%, -50%) scale(4.6); opacity: 0; }
}
@media (pointer: fine) and (min-width: 1024px) {
  body, button, a { cursor: none; }
  input, textarea, select { cursor: text; }
}

/* Realistic OPX-T90X Thermal Printer Animations */
@keyframes opxHeadHeat {
  0%, 100% { opacity: 0.35; }
  50% { opacity: 0.95; }
}
.thermal-head-glow {
  background: linear-gradient(90deg, transparent, rgba(199,255,46,0.75), rgba(255,190,90,0.6), rgba(199,255,46,0.75), transparent);
  animation: opxHeadHeat 0.16s linear infinite;
}

@keyframes opxCutterFlash {
  0% { background: rgba(255,255,255,0.95); opacity: 1; }
  100% { background: transparent; opacity: 0; }
}
.thermal-cutter-flash {
  animation: opxCutterFlash 0.22s ease-out forwards;
}

@keyframes opxStampSlam {
  0% { opacity: 0; transform: scale(2.1) rotate(-14deg); }
  58% { opacity: 1; transform: scale(0.92) rotate(-4deg); }
  100% { opacity: 1; transform: scale(1) rotate(-4deg); }
}
.stamp-slam {
  animation: opxStampSlam 0.36s cubic-bezier(0.22, 1.35, 0.36, 1) forwards;
}

@keyframes opxTearFly {
  0% { transform: translate3d(0, 0, 0) rotate(0deg); opacity: 1; }
  18% { transform: translate3d(0, -8px, 0) rotate(-2.5deg); opacity: 1; }
  100% { transform: translate3d(28px, 460px, 0) rotate(13deg) scale(0.76); opacity: 0; }
}
.thermal-tear-fly {
  animation: opxTearFly 0.7s cubic-bezier(0.32, 0.72, 0, 1) forwards !important;
}

/* Fast serrated paper edge using CSS linear gradients (much faster than huge clip-path!) */
.thermal-zigzag {
  background:
    linear-gradient(-45deg, transparent 8px, #f4f4ed 0) 0 0 / 16px 12px repeat-x,
    linear-gradient(45deg, transparent 8px, #f4f4ed 0) 0 0 / 16px 12px repeat-x;
}

.wa-wallpaper { background: color-mix(in srgb, var(--bg) 72%, transparent); }
.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: color-mix(in srgb, var(--subtle) 55%, transparent); border-radius: 999px; }

@media (max-width: 640px) { input, select, textarea { font-size: 16px !important; } }

@media print {
  body * { visibility: hidden !important; }
  .printable-receipt, .printable-receipt * { visibility: visible !important; }
  .thermal-modal-overlay { position: static !important; background: white !important; padding: 0 !important; }
  .printable-receipt { position: fixed !important; left: 0 !important; top: 0 !important; width: 80mm !important; transform: none !important; box-shadow: none !important; }
  .no-print { display: none !important; }
}
OPX_EOF

echo "Checking TypeScript..."
npx tsc --noEmit

echo "Super smooth + ultra-realistic OPX-T90X POS ready! Starting on port 5173..."
npm run dev
