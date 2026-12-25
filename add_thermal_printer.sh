set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/6 Fixing unused legacy Navbar.tsx TS error..."
rm -f src/components/Navbar.tsx

echo "2/6 Creating Web Audio thermal printer SFX engine (src/utils/thermalAudio.ts)..."
mkdir -p src/utils
cat << 'OPX_EOF' > src/utils/thermalAudio.ts
/**
 * Pure Web Audio API synthesizer for realistic thermal POS printer SFX.
 * Generates print-head stepper pulses + crisp paper tear noise with zero external files.
 */
function getCtx(): AudioContext | null {
  try {
    const AudioCtx = window.AudioContext || (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    if (!AudioCtx) return null;
    return new AudioCtx();
  } catch {
    return null;
  }
}

export function playThermalPrintFeed(durationMs = 1750): () => void {
  const ctx = getCtx();
  if (!ctx) return () => undefined;

  const now = ctx.currentTime;
  const durationSec = durationMs / 1000;
  let stopped = false;

  try {
    // Filtered white noise mimicking paper rolling through thermal roller
    const bufSize = Math.floor(ctx.sampleRate * durationSec);
    const buffer = ctx.createBuffer(1, bufSize, ctx.sampleRate);
    const data = buffer.getChannelData(0);
    for (let i = 0; i < bufSize; i++) {
      // Rhythmic subtle chatter per print line
      const pulse = Math.sin((i / ctx.sampleRate) * Math.PI * 52) > -0.15 ? 1 : 0.25;
      data[i] = (Math.random() * 2 - 1) * 0.08 * pulse;
    }

    const noise = ctx.createBufferSource();
    noise.buffer = buffer;

    const filter = ctx.createBiquadFilter();
    filter.type = 'bandpass';
    filter.frequency.value = 1850;
    filter.Q.value = 1.6;

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.01, now);
    gain.gain.linearRampToValueAtTime(0.18, now + 0.08);
    gain.gain.setValueAtTime(0.16, now + durationSec - 0.14);
    gain.gain.exponentialRampToValueAtTime(0.001, now + durationSec);

    noise.connect(filter);
    filter.connect(gain);
    gain.connect(ctx.destination);
    noise.start(now);

    // Subtle mechanical motor hum
    const osc = ctx.createOscillator();
    osc.type = 'sawtooth';
    osc.frequency.setValueAtTime(145, now);
    osc.frequency.linearRampToValueAtTime(168, now + durationSec);

    const oscFilter = ctx.createBiquadFilter();
    oscFilter.type = 'lowpass';
    oscFilter.frequency.value = 420;

    const oscGain = ctx.createGain();
    oscGain.gain.setValueAtTime(0.001, now);
    oscGain.gain.linearRampToValueAtTime(0.032, now + 0.1);
    oscGain.gain.exponentialRampToValueAtTime(0.001, now + durationSec);

    osc.connect(oscFilter);
    oscFilter.connect(oscGain);
    oscGain.connect(ctx.destination);
    osc.start(now);
    osc.stop(now + durationSec + 0.05);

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

export function playPaperTearSound(): void {
  const ctx = getCtx();
  if (!ctx) return;

  try {
    const now = ctx.currentTime;
    const dur = 0.28;
    const bufSize = Math.floor(ctx.sampleRate * dur);
    const buffer = ctx.createBuffer(1, bufSize, ctx.sampleRate);
    const data = buffer.getChannelData(0);
    for (let i = 0; i < bufSize; i++) {
      const env = Math.sin((i / bufSize) * Math.PI);
      data[i] = (Math.random() * 2 - 1) * env * 0.48;
    }

    const src = ctx.createBufferSource();
    src.buffer = buffer;

    const hp = ctx.createBiquadFilter();
    hp.type = 'highpass';
    hp.frequency.setValueAtTime(1200, now);
    hp.frequency.exponentialRampToValueAtTime(3400, now + dur);

    const gain = ctx.createGain();
    gain.gain.setValueAtTime(0.28, now);
    gain.gain.exponentialRampToValueAtTime(0.001, now + dur);

    src.connect(hp);
    hp.connect(gain);
    gain.connect(ctx.destination);
    src.start(now);

    window.setTimeout(() => ctx.close().catch(() => undefined), 400);
  } catch {
    ctx.close().catch(() => undefined);
  }
}
OPX_EOF

echo "3/6 Creating real PNG receipt generator (src/utils/receiptCanvas.ts)..."
cat << 'OPX_EOF' > src/utils/receiptCanvas.ts
export interface ReceiptLine {
  no: string;
  label: string;
  value: string;
}

export interface ThermalReceiptData {
  bannerTitle: string;
  merchantId: string;
  trackingId: string;
  businessName: string;
  businessTagline: string;
  businessContact: string;
  issuedAt: string;
  lines: ReceiptLine[];
  metaRows: { label: string; value: string }[];
  clientName: string;
  clientPhone: string;
  clientAddress: string;
  note: string;
  stampText: string;
  totalLabel?: string;
  totalValue?: string;
}

/**
 * Renders the 80mm thermal receipt to an offscreen high-DPI PNG and downloads it.
 */
export function downloadReceiptPng(receipt: ThermalReceiptData): void {
  const width = 560;
  const height = 980;
  const canvas = document.createElement('canvas');
  canvas.width = width;
  canvas.height = height;
  const ctx = canvas.getContext('2d');
  if (!ctx) return;

  // Background thermal paper
  const grad = ctx.createLinearGradient(0, 0, 0, height);
  grad.addColorStop(0, '#E9E9E2');
  grad.addColorStop(0.08, '#F6F6F0');
  grad.addColorStop(1, '#EEEEF6'.replace('F6', 'E7'));
  ctx.fillStyle = '#F3F3EC';
  ctx.fillRect(0, 0, width, height);

  // Subtle top feed shadow
  const topShade = ctx.createLinearGradient(0, 0, 0, 32);
  topShade.addColorStop(0, 'rgba(0,0,0,0.18)');
  topShade.addColorStop(1, 'rgba(0,0,0,0)');
  ctx.fillStyle = topShade;
  ctx.fillRect(0, 0, width, 32);

  // Logo squircle
  ctx.fillStyle = '#121414';
  ctx.beginPath();
  ctx.roundRect(width / 2 - 28, 34, 56, 56, 14);
  ctx.fill();
  ctx.fillStyle = '#C7FF2E';
  ctx.font = 'bold 28px monospace';
  ctx.textAlign = 'center';
  ctx.fillText('✦', width / 2, 72);

  // Business title
  ctx.fillStyle = '#111111';
  ctx.font = '900 28px system-ui, sans-serif';
  ctx.fillText(receipt.businessName.toUpperCase(), width / 2, 128);

  ctx.fillStyle = '#555555';
  ctx.font = '600 13px monospace';
  ctx.fillText(receipt.businessTagline.toUpperCase(), width / 2, 152);
  ctx.fillText(receipt.businessContact.toUpperCase(), width / 2, 171);

  // Dark Banner
  ctx.fillStyle = '#111111';
  ctx.fillRect(34, 194, width - 68, 38);
  ctx.fillStyle = '#F7F7F1';
  ctx.font = 'bold 16px monospace';
  ctx.fillText(receipt.bannerTitle.toUpperCase(), width / 2, 219);

  // Metadata
  let y = 266;
  ctx.font = '600 14px monospace';
  const drawPair = (l: string, v: string, bold = false) => {
    ctx.textAlign = 'left';
    ctx.fillStyle = '#666666';
    ctx.fillText(l, 38, y);
    ctx.textAlign = 'right';
    ctx.fillStyle = '#111111';
    ctx.font = bold ? 'bold 14px monospace' : '600 14px monospace';
    ctx.fillText(v.slice(0, 34), width - 38, y);
    ctx.font = '600 14px monospace';
    y += 24;
  };

  drawPair('MERCHANT ID', receipt.merchantId, true);
  drawPair('TRACKING ID', receipt.trackingId, true);
  drawPair('ISSUED (BST)', receipt.issuedAt, true);

  // Double rule
  ctx.strokeStyle = '#111111';
  ctx.lineWidth = 2;
  ctx.beginPath();
  ctx.moveTo(34, y);
  ctx.lineTo(width - 34, y);
  ctx.stroke();
  ctx.lineWidth = 1;
  ctx.beginPath();
  ctx.moveTo(34, y + 4);
  ctx.lineTo(width - 34, y + 4);
  ctx.stroke();
  y += 28;

  // Table header
  ctx.textAlign = 'left';
  ctx.fillStyle = '#111111';
  ctx.font = 'bold 13px monospace';
  ctx.fillText('NO   SCOPE / ITEM', 38, y);
  ctx.textAlign = 'right';
  ctx.fillText('STAT / AMT', width - 38, y);
  y += 10;
  ctx.setLineDash([4, 4]);
  ctx.beginPath();
  ctx.moveTo(34, y);
  ctx.lineTo(width - 34, y);
  ctx.stroke();
  ctx.setLineDash([]);
  y += 24;

  // Lines
  receipt.lines.forEach((line) => {
    ctx.textAlign = 'left';
    ctx.fillStyle = '#111111';
    ctx.font = 'bold 14px monospace';
    ctx.fillText(`${line.no}   ${line.label.slice(0, 28)}`, 38, y);
    ctx.textAlign = 'right';
    ctx.fillText(line.value, width - 38, y);
    y += 26;
  });

  if (receipt.totalLabel && receipt.totalValue) {
    y += 4;
    ctx.strokeStyle = '#111111';
    ctx.lineWidth = 1.5;
    ctx.beginPath();
    ctx.moveTo(34, y);
    ctx.lineTo(width - 34, y);
    ctx.stroke();
    y += 26;
    drawPair(receipt.totalLabel, receipt.totalValue, true);
  }

  y += 10;
  ctx.strokeStyle = '#999999';
  ctx.setLineDash([3, 3]);
  ctx.beginPath();
  ctx.moveTo(34, y);
  ctx.lineTo(width - 34, y);
  ctx.stroke();
  ctx.setLineDash([]);
  y += 26;

  receipt.metaRows.forEach((row) => drawPair(row.label, row.value, true));
  y += 12;
  drawPair('CLIENT', receipt.clientName || '-');
  drawPair('PHONE', receipt.clientPhone || '-');
  drawPair('ADDRESS', receipt.clientAddress || '-');

  // Note block
  y += 12;
  ctx.fillStyle = '#111111';
  ctx.fillRect(36, y, 5, 42);
  ctx.fillStyle = 'rgba(0,0,0,0.045)';
  ctx.fillRect(41, y, width - 77, 42);
  ctx.textAlign = 'left';
  ctx.fillStyle = '#333333';
  ctx.font = '600 13px monospace';
  ctx.fillText(receipt.note.slice(0, 48), 54, y + 26);
  y += 68;

  // QR Box (left)
  ctx.fillStyle = '#FFFFFF';
  ctx.fillRect(38, y, 108, 108);
  ctx.strokeStyle = '#111111';
  ctx.lineWidth = 2;
  ctx.strokeRect(38, y, 108, 108);
  ctx.fillStyle = '#111111';
  for (let r = 0; r < 11; r++) {
    for (let c = 0; c < 11; c++) {
      const corner = (r < 3 && c < 3) || (r < 3 && c > 7) || (r > 7 && c < 3);
      if (corner || (r * 7 + c * 13 + receipt.trackingId.length * 3) % 3 === 0) {
        ctx.fillRect(48 + c * 8, y + 10 + r * 8, 7, 7);
      }
    }
  }

  // Tilted Stamp (right)
  ctx.save();
  ctx.translate(345, y + 48);
  ctx.rotate(-0.07);
  ctx.strokeStyle = '#111111';
  ctx.lineWidth = 3;
  ctx.strokeRect(-105, -22, 210, 44);
  ctx.fillStyle = '#111111';
  ctx.font = 'bold 16px monospace';
  ctx.textAlign = 'center';
  ctx.fillText(receipt.stampText, 0, 6);
  ctx.restore();

  ctx.textAlign = 'center';
  ctx.fillStyle = '#666666';
  ctx.font = '600 11px monospace';
  ctx.fillText('SCAN TO TRACK LIVE PROGRESS', 345, y + 92);

  // Barcode
  const by = y + 132;
  let bx = 92;
  ctx.fillStyle = '#111111';
  for (let i = 0; i < 62; i++) {
    const bw = (i * 17 + receipt.trackingId.charCodeAt(i % receipt.trackingId.length)) % 3 === 0 ? 4 : 2;
    const draw = i % 2 === 0 || i % 7 === 0;
    if (draw) ctx.fillRect(bx, by, bw, 46);
    bx += bw + 3;
    if (bx > width - 92) break;
  }

  ctx.font = 'bold 13px monospace';
  ctx.fillStyle = '#222222';
  ctx.fillText(`* ${receipt.trackingId} *`, width / 2, by + 68);
  ctx.font = '600 11px monospace';
  ctx.fillStyle = '#666666';
  ctx.fillText(`THANK YOU FOR BUILDING WITH ${receipt.businessName.toUpperCase()}`, width / 2, by + 90);

  // Trigger download
  const link = document.createElement('a');
  link.download = `${receipt.trackingId}-receipt.png`;
  link.href = canvas.toDataURL('image/png');
  link.click();
}

export function formatBstNow(): string {
  try {
    const d = new Date();
    const datePart = d.toLocaleDateString('en-GB', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric',
      timeZone: 'Asia/Dhaka',
    });
    const timePart = d.toLocaleTimeString('en-GB', {
      hour: '2-digit',
      minute: '2-digit',
      hour12: false,
      timeZone: 'Asia/Dhaka',
    });
    return `${datePart}, ${timePart} BST`;
  } catch {
    return new Date().toLocaleString();
  }
}
OPX_EOF

echo "4/6 Creating OPAREEX // OPX-T90X ThermalPrinterModal (src/components/ThermalPrinterModal.tsx)..."
cat << 'OPX_EOF' > src/components/ThermalPrinterModal.tsx
import { useEffect, useMemo, useRef, useState } from 'react';
import { ExternalLink, RotateCcw, Scissors, Volume2, VolumeX, X } from 'lucide-react';
import { playPaperTearSound, playThermalPrintFeed } from '../utils/thermalAudio';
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
      <svg width="78" height="78" viewBox="0 0 11 11" className="block">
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
    for (let i = 0; i < 62; i++) {
      const w = (i * 17 + code.charCodeAt(i % code.length)) % 3 === 0 ? 3 : 1.5;
      if (i % 2 === 0 || i % 7 === 0) list.push({ x, w });
      x += w + 2.2;
      if (x > 250) break;
    }
    return { list, totalW: x };
  }, [code]);

  return (
    <svg viewBox={`0 0 ${Math.max(180, bars.totalW)} 36`} className="mx-auto h-9 w-[72%]">
      {bars.list.map((b, idx) => (
        <rect key={idx} x={b.x} y={0} width={b.w} height={36} fill="#111111" />
      ))}
    </svg>
  );
}

export function ThermalPrinterModal({ receipt, onClose, onDownloaded }: ThermalPrinterModalProps) {
  const [sfxOn, setSfxOn] = useState(true);
  const [progress, setProgress] = useState(0);
  const [tearing, setTearing] = useState(false);
  const [printRun, setPrintRun] = useState(0);
  const stopAudioRef = useRef<(() => void) | null>(null);

  useEffect(() => {
    setProgress(0);
    setTearing(false);

    if (sfxOn) {
      stopAudioRef.current = playThermalPrintFeed(1850);
    }

    const start = performance.now();
    const duration = 1850;
    let rafId = 0;

    const tick = (now: number) => {
      const p = Math.min(1, (now - start) / duration);
      setProgress(Math.round(p * 100));
      if (p < 1) {
        rafId = window.requestAnimationFrame(tick);
      }
    };
    rafId = window.requestAnimationFrame(tick);

    return () => {
      window.cancelAnimationFrame(rafId);
      stopAudioRef.current?.();
      stopAudioRef.current = null;
    };
  }, [printRun, receipt.trackingId, sfxOn]);

  const handleTearDownload = () => {
    if (sfxOn) playPaperTearSound();
    setTearing(true);
    downloadReceiptPng(receipt);
    onDownloaded(receipt.trackingId);
    window.setTimeout(() => {
      onClose();
    }, 680);
  };

  const handleBrowserPrint = () => {
    window.print();
  };

  return (
    <div className="thermal-modal-overlay fixed inset-0 z-[90] flex flex-col items-center justify-start overflow-y-auto bg-black/80 px-3 py-5 backdrop-blur-md sm:py-8">
      {/* Printer Hardware Chassis (Hidden during window.print) */}
      <div className="no-print relative z-20 w-full max-w-[490px] rounded-[24px] border border-white/15 bg-gradient-to-b from-[#2B3036] via-[#1C1F24] to-[#13161A] p-4 shadow-[0_30px_70px_-15px_rgba(0,0,0,0.95),inset_0_1px_0_rgba(255,255,255,0.22)]">
        {/* Top Row: OPX-T90X + SFX + Close */}
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2.5">
            <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-[#0A0A0A] text-sm font-black text-[#C7FF2E] ring-1 ring-[#C7FF2E]/40">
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
              onClick={() => setSfxOn((v) => !v)}
              className={`inline-flex items-center gap-1 rounded-lg border px-2.5 py-1.5 font-mono text-[10px] font-bold transition ${
                sfxOn
                  ? 'border-[#C7FF2E]/50 bg-[#C7FF2E]/10 text-[#C7FF2E]'
                  : 'border-white/15 bg-white/5 text-slate-400'
              }`}
            >
              {sfxOn ? <Volume2 className="h-3 w-3" /> : <VolumeX className="h-3 w-3" />}
              SFX: {sfxOn ? 'ON' : 'OFF'}
            </button>
            <button
              onClick={() => setPrintRun((n) => n + 1)}
              title="Replay Print Animation"
              className="rounded-lg border border-white/15 bg-white/5 p-1.5 text-slate-300 hover:bg-white/10 hover:text-white"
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

        {/* Glowing Paper Slot */}
        <div className="mt-3.5 flex items-center gap-3">
          <div className="h-3.5 flex-1 rounded-full border border-black/80 bg-gradient-to-b from-[#cfd3d6] via-[#f7f7f1] to-[#aeb3b8] shadow-[inset_0_2px_4px_rgba(0,0,0,0.45),0_0_12px_rgba(255,255,255,0.2)]" />
          <span className="shrink-0 font-mono text-[10px] font-bold tracking-wider text-slate-300">
            80MM THERMAL
          </span>
        </div>

        {/* Live Status Pill */}
        <div className="mt-3 flex items-center justify-between rounded-xl border border-[#C7FF2E]/45 bg-[#0A0A0A]/80 px-3.5 py-2 font-mono text-[11px] font-bold">
          <span className="inline-flex items-center gap-2 text-[#C7FF2E]">
            <span
              className={`h-2 w-2 rounded-full bg-[#C7FF2E] ${
                progress < 100 ? 'animate-ping' : ''
              }`}
            />
            {progress < 100 ? 'PRINTING THERMAL PAPER...' : 'PRINTED · READY'}
          </span>
          <span className="text-[#C7FF2E]">{progress}%</span>
        </div>

        {/* Serrated Metallic Cutter Bar */}
        <div className="mt-3 h-3 rounded-t-lg border-b border-black bg-[#101214] px-2 pt-1.5">
          <div
            className="h-1 w-full opacity-55"
            style={{
              backgroundImage: 'repeating-linear-gradient(90deg, #9ca3af 0 3px, transparent 3px 7px)',
            }}
          />
        </div>
      </div>

      {/* Physical Extruding Thermal Paper */}
      <div className="relative z-10 -mt-2 w-full max-w-[432px] overflow-hidden px-1">
        <div
          className={`printable-receipt relative mx-auto bg-[#F3F3EC] font-mono text-[#111111] shadow-[0_28px_60px_-14px_rgba(0,0,0,0.9)] transition-all ${
            tearing ? 'thermal-tear-fly' : ''
          }`}
          style={{
            transform: tearing
              ? undefined
              : `translateY(${-(100 - progress)}%)`,
            transition: tearing
              ? undefined
              : 'transform 60ms linear',
            clipPath:
              'polygon(0 0, 100% 0, 100% calc(100% - 10px), 97% 100%, 94% calc(100% - 9px), 91% 100%, 88% calc(100% - 9px), 85% 100%, 82% calc(100% - 9px), 79% 100%, 76% calc(100% - 9px), 73% 100%, 70% calc(100% - 9px), 67% 100%, 64% calc(100% - 9px), 61% 100%, 58% calc(100% - 9px), 55% 100%, 52% calc(100% - 9px), 49% 100%, 46% calc(100% - 9px), 43% 100%, 40% calc(100% - 9px), 37% 100%, 34% calc(100% - 9px), 31% 100%, 28% calc(100% - 9px), 25% 100%, 22% calc(100% - 9px), 19% 100%, 16% calc(100% - 9px), 13% 100%, 10% calc(100% - 9px), 7% 100%, 4% calc(100% - 9px), 0 100%)',
          }}
        >
          {/* Inner top slot shadow */}
          <div className="pointer-events-none h-5 w-full bg-gradient-to-b from-black/25 to-transparent" />

          <div className="px-6 pb-8 pt-1">
            {/* Brand mark */}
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

            {/* Dark Ribbon Banner */}
            <div className="mt-4 bg-[#111111] py-2 text-center text-xs font-black tracking-[0.2em] text-[#F7F7F1]">
              {receipt.bannerTitle.toUpperCase()}
            </div>

            {/* Metadata */}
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

            {/* Double Divider */}
            <div className="my-3 border-y-[1.5px] border-b border-t-2 border-[#111111] py-[1px]" />

            {/* Line Items */}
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

            {/* Status Meta Rows */}
            <div className="space-y-1 text-[11px]">
              {receipt.metaRows.map((row) => (
                <div key={row.label} className="flex justify-between gap-2">
                  <span className="text-[#666666]">{row.label}</span>
                  <span className="text-right font-bold">{row.value}</span>
                </div>
              ))}
            </div>

            <div className="my-3 border-t border-dashed border-[#CCCCCC]" />

            {/* Client */}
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

            {/* Note Box */}
            <div className="mt-4 border-l-4 border-[#111111] bg-black/[0.045] px-3 py-2.5 text-[11px] font-semibold leading-snug text-[#222222]">
              {receipt.note}
            </div>

            {/* QR + Tilted Rubber Stamp */}
            <div className="mt-5 flex items-center justify-between gap-4">
              <ThermalQr seed={receipt.trackingId} />
              <div className="flex flex-1 flex-col items-center text-center">
                <div className="-rotate-[4deg] border-[2.5px] border-[#111111] px-3.5 py-1.5 text-[12px] font-black tracking-[0.14em] text-[#111111]">
                  {receipt.stampText}
                </div>
                <p className="mt-2 text-[9px] font-bold tracking-[0.1em] text-[#666666]">
                  SCAN TO TRACK LIVE PROGRESS
                </p>
              </div>
            </div>

            {/* Barcode */}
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
        </div>
      </div>

      {/* Action Buttons Below Paper (Hidden on window.print) */}
      <div className="no-print relative z-20 mt-4 flex flex-wrap items-center justify-center gap-3">
        <button
          onClick={handleTearDownload}
          className="inline-flex items-center gap-2 rounded-full bg-[#C7FF2E] px-6 py-3 text-sm font-extrabold text-[#0A0A0A] shadow-[0_12px_30px_-8px_rgba(199,255,46,0.75)] transition hover:scale-105 hover:bg-[#d5ff5d]"
        >
          <Scissors className="h-4 w-4" />
          Tear &amp; Fly to Downloads
        </button>
        <button
          onClick={handleBrowserPrint}
          className="inline-flex items-center gap-2 rounded-full bg-[#F7F7F1] px-6 py-3 text-sm font-extrabold text-[#0A0A0A] shadow-xl transition hover:scale-105 hover:bg-white"
        >
          Print Real Copy <ExternalLink className="h-4 w-4" />
        </button>
      </div>
    </div>
  );
}
OPX_EOF

echo "5/6 Adding real thermal print CSS & tear-off animation to src/index.css..."
cat << 'OPX_EOF' >> src/index.css

/* Real-life Thermal Paper Tear & Fly-away Animation */
@keyframes opxTearFly {
  0% { transform: translateY(0) rotate(0deg) scale(1); opacity: 1; }
  22% { transform: translateY(-10px) rotate(-2.5deg) scale(1.01); opacity: 1; }
  100% { transform: translateY(420px) rotate(14deg) scale(0.72); opacity: 0; }
}
.thermal-tear-fly {
  animation: opxTearFly 0.68s cubic-bezier(0.32, 0.72, 0, 1) forwards !important;
}

/* Native 80mm Thermal Printer / PDF Clean Print Output */
@media print {
  body * {
    visibility: hidden !important;
  }
  .printable-receipt,
  .printable-receipt * {
    visibility: visible !important;
  }
  .thermal-modal-overlay {
    position: static !important;
    background: white !important;
    padding: 0 !important;
  }
  .printable-receipt {
    position: fixed !important;
    left: 0 !important;
    top: 0 !important;
    width: 80mm !important;
    transform: none !important;
    box-shadow: none !important;
    clip-path: none !important;
  }
  .no-print {
    display: none !important;
  }
}
OPX_EOF

echo "6/6 Wiring Thermal Printer launcher into Sidebar, Dashboard, Bookings, Orders & App..."
python3 - << 'PY_EOF'
# 1. Patch Sidebar.tsx to include a Printer launcher button
with open("src/components/Sidebar.tsx", "r", encoding="utf-8") as f:
    sb = f.read()

if "onOpenPrinter" not in sb:
    sb = sb.replace("PieChart,", "PieChart,\n  Printer,")
    sb = sb.replace("onReset: () => void;", "onReset: () => void;\n  onOpenPrinter: () => void;")
    sb = sb.replace("onReset,\n  authUser,", "onReset,\n  onOpenPrinter,\n  authUser,")
    sb = sb.replace(
        "{/* Theme Picker Button */}",
        "{/* Thermal Printer Button */}",
    )
    sb = sb.replace(
        """<button
        onClick={() => setThemeOpen(true)}""",
        """<button
        onClick={() => { onOpenPrinter(); setMobileOpen(false); }}
        className={`btn-glass-pro flex w-full items-center gap-2.5 rounded-xl px-3 py-2 text-xs font-semibold ${
          isMini ? 'justify-center px-2' : 'justify-between'
        }`}
      >
        <span className="flex items-center gap-2">
          <Printer className="h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
          {!isMini && <span className="truncate leading-normal">OPX-T90X Printer</span>}
        </span>
        {!isMini && (
          <span className="rounded px-1.5 py-0.5 text-[9px] font-extrabold" style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
            POS
          </span>
        )}
      </button>

      <button
        onClick={() => setThemeOpen(true)}""",
        1,
    )
    with open("src/components/Sidebar.tsx", "w", encoding="utf-8") as f:
        f.write(sb)

# 2. Patch BookingView.tsx to allow printing receipt per booking
with open("src/components/BookingView.tsx", "r", encoding="utf-8") as f:
    bv = f.read()

if "onPrintBooking" not in bv:
    bv = bv.replace("Lock,", "Lock,\n  Printer,")
    bv = bv.replace("onSendAllQueued: () => void;", "onSendAllQueued: () => void;\n  onPrintBooking: (booking: Booking) => void;")
    bv = bv.replace("onSendAllQueued,\n}: BookingViewProps)", "onSendAllQueued,\n  onPrintBooking,\n}: BookingViewProps)")
    bv = bv.replace(
        """                      <button
                        onClick={() => onUpdateStatus(b.id, 'Cancelled')}""",
        """                      <button
                        onClick={() => onPrintBooking(b)}
                        className="inline-flex items-center gap-1 rounded-lg border px-2.5 py-1 text-[11px] font-semibold"
                        style={{ borderColor: 'var(--accent)', color: 'var(--accent)' }}
                      >
                        <Printer className="h-3 w-3" /> Receipt
                      </button>
                      <button
                        onClick={() => onUpdateStatus(b.id, 'Cancelled')}""",
        1,
    )
    with open("src/components/BookingView.tsx", "w", encoding="utf-8") as f:
        f.write(bv)

# 3. Patch OrdersView.tsx to allow printing receipt per order
with open("src/components/OrdersView.tsx", "r", encoding="utf-8") as f:
    ov = f.read()

if "onPrintOrder" not in ov:
    ov = ov.replace("CreditCard, Plus, Send, ShoppingBag", "CreditCard, Plus, Printer, Send, ShoppingBag")
    ov = ov.replace("onSendPaymentLink: (order: OrderItem) => void;", "onSendPaymentLink: (order: OrderItem) => void;\n  onPrintOrder: (order: OrderItem) => void;")
    ov = ov.replace("onSendPaymentLink,\n}: OrdersViewProps)", "onSendPaymentLink,\n  onPrintOrder,\n}: OrdersViewProps)")
    ov = ov.replace(
        """              <button
                onClick={() => onSendPaymentLink(o)}""",
        """              <button
                onClick={() => onPrintOrder(o)}
                className="btn-glass-pro inline-flex items-center gap-1 rounded-lg px-2.5 py-1.5 text-xs font-semibold"
              >
                <Printer className="h-3 w-3" /> Receipt
              </button>
              <button
                onClick={() => onSendPaymentLink(o)}""",
        1,
    )
    with open("src/components/OrdersView.tsx", "w", encoding="utf-8") as f:
        f.write(ov)

# 4. Wire ThermalPrinterModal into App.tsx
with open("src/App.tsx", "r", encoding="utf-8") as f:
    app = f.read()

if "ThermalPrinterModal" not in app:
    app = app.replace(
        "import { WorkManagerView } from './components/WorkManagerView';",
        "import { WorkManagerView } from './components/WorkManagerView';\nimport { ThermalPrinterModal } from './components/ThermalPrinterModal';\nimport { formatBstNow, type ThermalReceiptData } from './utils/receiptCanvas';",
        1,
    )
    app = app.replace(
        "const [toasts, setToasts] = useState<ToastItem[]>([]);",
        "const [toasts, setToasts] = useState<ToastItem[]>([]);\n  const [activeReceipt, setActiveReceipt] = useState<ThermalReceiptData | null>(null);",
        1,
    )
    app = app.replace(
        "const handleReset = () => {",
        """const openBookingReceipt = (b: AppDataSnapshot['bookings'][number]) => {
    const due = Math.max(0, b.price - (b.advancePaid ? b.advanceAmount : 0));
    setActiveReceipt({
      bannerTitle: 'OFFICIAL BOOKING MANIFEST',
      merchantId: 'OPX-BD-2026 // ST-01',
      trackingId: `OPX-BK-${b.id.slice(-4).toUpperCase()}`,
      businessName: state.business.name,
      businessTagline: state.business.tagline,
      businessContact: `${state.business.area} · bKash ${state.business.bkashNumber}`,
      issuedAt: formatBstNow(),
      lines: [
        { no: '01', label: b.serviceName, value: formatBDT(b.price) },
        { no: '02', label: `Staff: ${b.staffName}`, value: `${b.durationMin}m` },
      ],
      totalLabel: 'ADVANCE / DUE',
      totalValue: `${b.advancePaid ? formatBDT(b.advanceAmount) : '৳0'} / ${formatBDT(due)}`,
      metaRows: [
        { label: 'APPOINTMENT', value: `${b.dateLabel} · ${b.time}` },
        { label: 'STATUS', value: b.status.toUpperCase() },
        { label: 'PAYMENT', value: b.advancePaid ? 'ADVANCE PAID' : 'PENDING ADVANCE' },
      ],
      clientName: b.customerName,
      clientPhone: b.phone,
      clientAddress: state.business.address,
      note: 'Appointment drafted & locked via Opareex WhatsApp AI.',
      stampText: b.advancePaid ? 'VERIFIED // PAID' : 'VERIFIED // READY',
    });
  };

  const openOrderReceipt = (o: OrderItem) => {
    setActiveReceipt({
      bannerTitle: 'OFFICIAL DISPATCH MANIFEST',
      merchantId: 'OPX-BD-2026 // ST-01',
      trackingId: `OPX-2026-${o.orderNumber.replace('#', '')}`,
      businessName: state.business.name,
      businessTagline: state.business.tagline,
      businessContact: `${state.business.area} · ${o.paymentMethod} ${state.business.bkashNumber}`,
      issuedAt: formatBstNow(),
      lines: [
        { no: '01', label: `${o.qty}x ${o.itemName}`, value: formatBDT(o.totalAmount) },
        { no: '02', label: `Variant: ${o.variant}`, value: o.source.toUpperCase() },
      ],
      totalLabel: 'TOTAL AMOUNT',
      totalValue: formatBDT(o.totalAmount),
      metaRows: [
        { label: 'PAYMENT LINK', value: o.paidStatus.toUpperCase() },
        { label: 'METHOD', value: o.paymentMethod.toUpperCase() },
        { label: 'ORDER STAT', value: o.orderStatus.toUpperCase() },
      ],
      clientName: o.customerName,
      clientPhone: o.phone,
      clientAddress: o.address,
      note: `Order confirmed via ${o.source}. Track with ID ${o.orderNumber}.`,
      stampText: o.paidStatus === 'Paid' ? 'VERIFIED // PAID' : 'VERIFIED // READY',
    });
  };

  const openSamplePrinter = () => {
    const latestOrder = state.orders[0];
    if (latestOrder) return openOrderReceipt(latestOrder);
    if (state.bookings[0]) return openBookingReceipt(state.bookings[0]);
    setActiveReceipt({
      bannerTitle: 'OFFICIAL DISPATCH MANIFEST',
      merchantId: 'OPX-BD-2026 // ST-01',
      trackingId: 'OPX-2026-2863',
      businessName: state.business.name,
      businessTagline: state.business.tagline,
      businessContact: `${state.business.area} · OPAREEX`,
      issuedAt: formatBstNow(),
      lines: [{ no: '01', label: 'Awaiting selection...', value: '--' }],
      metaRows: [
        { label: 'PLATFORMS', value: 'WHATSAPP · IG · WEB' },
        { label: 'TIMELINE', value: 'FLEXIBLE' },
        { label: 'STATUS', value: 'READY' },
      ],
      clientName: authUser?.name || '-',
      clientPhone: authUser?.phone || '-',
      clientAddress: state.business.area,
      note: 'Project scope drafted via Opareex Studio.',
      stampText: 'VERIFIED // READY',
    });
  };

  const handleReset = () => {""",
        1,
    )
    app = app.replace("onReset={handleReset}", "onReset={handleReset}\n          onOpenPrinter={openSamplePrinter}", 1)
    app = app.replace("onSendAllQueued={() => {", "onPrintBooking={openBookingReceipt}\n                onSendAllQueued={() => {", 1)
    app = app.replace("onSendPaymentLink={(order) => {", "onPrintOrder={openOrderReceipt}\n                onSendPaymentLink={(order) => {", 1)
    app = app.replace(
        "<ToastContainer toasts={toasts} onDismiss={dismissToast} />",
        """<ToastContainer toasts={toasts} onDismiss={dismissToast} />
      {activeReceipt && (
        <ThermalPrinterModal
          receipt={activeReceipt}
          onClose={() => setActiveReceipt(null)}
          onDownloaded={(id) => toast('Receipt torn & downloaded!', `${id}-receipt.png saved to Downloads.`)}
        />
      )}""",
        1,
    )
    with open("src/App.tsx", "w", encoding="utf-8") as f:
        f.write(app)

print("Thermal Printer OPX-T90X wired everywhere!")
PY_EOF

echo "Verifying TypeScript..."
npx tsc --noEmit

echo "Starting Opareex AI with REAL Thermal Printer OPX-T90X on port 5173..."
npm run dev
