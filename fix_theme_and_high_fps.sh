set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/4 Fixing ALL chat bubble & composer colors + HIGH-PRIORITY 120fps CSS..."
cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --bg: #0a0a0a;
  --surface: rgba(20, 22, 20, 0.88);
  --surface-solid: #141614;
  --accent: #c7ff2e;
  --accent-hover: #d6ff61;
  --accent-ink: #0a0a0a;
  --secondary: #c9d0d6;
  --text: #f7f7f1;
  --muted: #c9d0d6;
  --subtle: #8b949e;
  --border: rgba(201, 208, 214, 0.18);
  --orb-1: rgba(199, 255, 46, 0.18);
  --orb-2: rgba(201, 208, 214, 0.13);
  --orb-3: rgba(111, 119, 128, 0.15);
  --danger: #fb7185;
  --danger-bg: rgba(244, 63, 94, 0.16);
  --ease-silk: cubic-bezier(0.22, 1, 0.36, 1);
}

[data-theme-mode="light"] {
  --danger: #be123c;
  --danger-bg: rgba(190, 18, 60, 0.1);
}

@layer base {
  html {
    background-color: var(--bg);
    color: var(--text);
    scroll-behavior: auto;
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
  button:not(:disabled),
  a {
    transition: transform 0.16s var(--ease-silk), background-color 0.16s ease, border-color 0.16s ease, color 0.16s ease, opacity 0.16s ease;
  }
  button:not(:disabled):active {
    transform: scale(0.97);
  }
  input,
  select,
  textarea {
    color: var(--text);
    background-color: var(--bg);
    border-color: var(--border);
  }
  input:focus,
  select:focus,
  textarea:focus {
    border-color: var(--accent);
    outline: none;
    box-shadow: 0 0 0 2px color-mix(in srgb, var(--accent) 22%, transparent);
  }
}

/* =========================================================
   AUTO THEME MATCHING FOR ALL VIEWS, CHAT BUBBLES & BARS
   (Fixes black bubbles & black composer bars on Light themes!)
   ========================================================= */
.bg-\[\#0A0A0A\] { background-color: var(--bg) !important; }
.bg-\[\#0A0A0A\]\/55,
.bg-\[\#0A0A0A\]\/70,
.bg-\[\#0A0A0A\]\/75,
.bg-\[\#0A0A0A\]\/80,
.bg-\[\#0A0A0A\]\/92 {
  background-color: color-mix(in srgb, var(--surface-solid) 94%, var(--bg)) !important;
}

/* Chat composer & header bars — always match active theme! */
.bg-\[\#121414\],
.bg-\[\#151717\],
.bg-\[\#0F182B\],
.bg-\[\#1F2C34\] {
  background-color: color-mix(in srgb, var(--surface-solid) 96%, var(--bg)) !important;
  color: var(--text) !important;
}

/* Customer WhatsApp bubble — soft accent-tinted theme match */
.bg-\[\#1B2410\],
.bg-\[\#005C4B\],
.bg-\[\#005C4B\]\/90 {
  background-color: color-mix(in srgb, var(--accent) 18%, var(--surface-solid)) !important;
  color: var(--text) !important;
  border: 1px solid color-mix(in srgb, var(--accent) 36%, transparent) !important;
}

/* AI WhatsApp bubble — crisp theme surface */
.bg-\[\#161818\],
.bg-\[\#202C33\] {
  background-color: var(--surface-solid) !important;
  color: var(--text) !important;
  border: 1px solid var(--border) !important;
}

/* Human team reply bubble — soft secondary-tinted theme match */
.bg-\[\#1E201D\],
.bg-\[\#2A2230\] {
  background-color: color-mix(in srgb, var(--secondary) 16%, var(--surface-solid)) !important;
  color: var(--text) !important;
  border: 1px solid color-mix(in srgb, var(--secondary) 38%, transparent) !important;
}

.bg-\[\#C7FF2E\] {
  background-color: var(--accent) !important;
  color: var(--accent-ink) !important;
}
.bg-\[\#C7FF2E\]\/10,
.bg-\[\#C7FF2E\]\/12,
.bg-\[\#C7FF2E\]\/15 {
  background-color: color-mix(in srgb, var(--accent) 14%, transparent) !important;
}
.text-\[\#C7FF2E\] { color: var(--accent) !important; }
.text-\[\#F7F7F1\] { color: var(--text) !important; }
.text-\[\#C9D0D6\],
.text-\[\#C9D0D6\]\/85 { color: var(--muted) !important; }
.text-\[\#6F7780\] { color: var(--subtle) !important; }

.border-\[\#C7FF2E\],
.border-\[\#C7FF2E\]\/30,
.border-\[\#C7FF2E\]\/35,
.border-\[\#C7FF2E\]\/40,
.border-\[\#C7FF2E\]\/45,
.border-\[\#C7FF2E\]\/50 {
  border-color: color-mix(in srgb, var(--accent) 52%, transparent) !important;
}
.border-\[\#C9D0D6\]\/12,
.border-\[\#C9D0D6\]\/14,
.border-\[\#C9D0D6\]\/15,
.border-\[\#C9D0D6\]\/18,
.border-\[\#C9D0D6\]\/20,
.border-\[\#C9D0D6\]\/25,
.border-\[\#C9D0D6\]\/28,
.border-\[\#C9D0D6\]\/35 {
  border-color: var(--border) !important;
}
.bg-\[\#F7F7F1\]\/\[0\.015\],
.bg-\[\#F7F7F1\]\/\[0\.018\],
.bg-\[\#F7F7F1\]\/\[0\.025\],
.bg-\[\#F7F7F1\]\/\[0\.03\],
.bg-\[\#F7F7F1\]\/\[0\.04\],
.bg-\[\#F7F7F1\]\/\[0\.05\],
.bg-\[\#F7F7F1\]\/\[0\.06\],
.bg-\[\#F7F7F1\]\/\[0\.08\] {
  background-color: color-mix(in srgb, var(--text) 5%, transparent) !important;
}

/* Light-mode crisp readability audit */
[data-theme-mode="light"] .text-white,
[data-theme-mode="light"] .text-slate-100,
[data-theme-mode="light"] .text-slate-200,
[data-theme-mode="light"] .text-emerald-50,
[data-theme-mode="light"] .text-teal-100,
[data-theme-mode="light"] .text-teal-200,
[data-theme-mode="light"] .text-orange-50,
[data-theme-mode="light"] .text-orange-200 {
  color: var(--text) !important;
}
[data-theme-mode="light"] .text-slate-300,
[data-theme-mode="light"] .text-slate-400,
[data-theme-mode="light"] .text-slate-500 {
  color: var(--muted) !important;
}
[data-theme-mode="light"] .text-rose-400,
[data-theme-mode="light"] .text-rose-500 {
  color: #be123c !important;
}
[data-theme-mode="light"] input,
[data-theme-mode="light"] select,
[data-theme-mode="light"] textarea {
  background-color: #ffffff !important;
  color: var(--text) !important;
  border-color: rgba(15, 23, 42, 0.16) !important;
}
[data-theme-mode="light"] .bg-\[\#1B2410\] button,
[data-theme-mode="light"] .bg-\[\#161818\] button {
  color: var(--accent) !important;
  border-color: color-mix(in srgb, var(--accent) 45%, transparent) !important;
  background-color: color-mix(in srgb, var(--accent) 10%, #ffffff) !important;
}
.hisab-row-hover:hover {
  background-color: color-mix(in srgb, var(--accent) 7%, transparent) !important;
}

/* Theme-matched chat thread wallpaper */
.wa-wallpaper {
  background: color-mix(in srgb, var(--bg) 88%, var(--accent) 3%) !important;
}
[data-theme-mode="light"] .wa-wallpaper {
  background: color-mix(in srgb, var(--bg) 85%, var(--accent) 4%) !important;
}

/* =========================================================
   HIGH-PRIORITY 120FPS SURFACES (zero stacked blur lag!)
   ========================================================= */
.gpu-layer {
  transform: translate3d(0, 0, 0);
  backface-visibility: hidden;
}

.cv-auto {
  content-visibility: auto;
  contain-intrinsic-size: auto 420px;
}

.glass-card {
  background: color-mix(in srgb, var(--surface-solid) 92%, transparent);
  border: 1px solid var(--border);
  box-shadow: 0 10px 30px -18px rgba(0, 0, 0, 0.28);
  transition: transform 0.2s var(--ease-silk), border-color 0.2s ease, box-shadow 0.2s ease;
}
[data-theme-mode="light"] .glass-card {
  background: rgba(255, 255, 255, 0.9);
  border: 1px solid rgba(15, 23, 42, 0.1);
  box-shadow: 0 10px 26px -16px rgba(15, 23, 42, 0.14);
}
.glass-card-hover:hover {
  transform: translate3d(0, -2px, 0);
  border-color: color-mix(in srgb, var(--accent) 60%, transparent);
  box-shadow: 0 16px 36px -18px color-mix(in srgb, var(--accent) 24%, transparent);
}

.liquid-dock {
  background: color-mix(in srgb, var(--surface-solid) 95%, transparent);
  border: 1px solid var(--border);
  box-shadow: 0 10px 32px -18px rgba(0, 0, 0, 0.25);
  transition: width 0.24s var(--ease-silk);
}
[data-theme-mode="light"] .liquid-dock {
  background: rgba(255, 255, 255, 0.92);
  border: 1px solid rgba(15, 23, 42, 0.1);
}

.mobile-bottom-dock {
  background: color-mix(in srgb, var(--surface-solid) 96%, transparent);
  border-top: 1px solid var(--border);
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
}
[data-theme-mode="light"] .mobile-bottom-dock {
  background: rgba(255, 255, 255, 0.95);
}

/* Crisp static luxury border (zero spinning repaint!) */
.holo-border {
  border-radius: 1.3rem;
  padding: 1.5px;
  background: linear-gradient(135deg, var(--accent), color-mix(in srgb, var(--secondary) 55%, transparent), var(--accent));
}
.holo-inner {
  border-radius: calc(1.3rem - 1.5px);
  background: var(--surface-solid);
}
[data-theme-mode="light"] .holo-inner {
  background: #ffffff;
}

.nav-tab-active {
  background: var(--accent) !important;
  color: var(--accent-ink) !important;
  box-shadow: 0 6px 18px -6px color-mix(in srgb, var(--accent) 60%, transparent);
}

.btn-liquid {
  color: var(--accent-ink) !important;
  background: var(--accent);
  box-shadow: 0 8px 22px -8px color-mix(in srgb, var(--accent) 55%, transparent);
}
.btn-liquid:hover {
  background: var(--accent-hover);
  transform: translate3d(0, -1px, 0);
}

.btn-glass-pro {
  background: color-mix(in srgb, var(--text) 5%, transparent);
  border: 1px solid var(--border);
  color: var(--text);
}
.btn-glass-pro:hover {
  border-color: var(--accent);
  background: color-mix(in srgb, var(--accent) 10%, transparent);
}

/* Logo (unclipped live dot preserved!) */
.logo-ring {
  padding: 1.8px;
  background: linear-gradient(135deg, var(--accent), var(--text) 60%, var(--accent));
  box-shadow: 0 0 14px -5px var(--accent);
}
@keyframes opxPing {
  0% { transform: scale(1); opacity: 0.75; }
  80%, 100% { transform: scale(2.1); opacity: 0; }
}
.live-ping {
  animation: opxPing 2.4s ease-out infinite;
}

.text-aurora,
.text-aurora-fast {
  background: linear-gradient(90deg, var(--accent) 0%, var(--text) 55%, var(--accent) 100%);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
}

/* Fast clean transitions */
@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 8px, 0); }
  100% { opacity: 1; transform: translate3d(0, 0, 0); }
}
.animate-view-enter,
.animate-fade-in-up {
  animation: opxViewEnter 0.24s var(--ease-silk) both;
}
@keyframes opxSlideLeft { 0% { transform: translate3d(-100%,0,0); } 100% { transform: translate3d(0,0,0); } }
.animate-slide-in-left { animation: opxSlideLeft 0.24s var(--ease-silk) both; }
@keyframes opxSlideRight { 0% { opacity: 0; transform: translate3d(18px,0,0); } 100% { opacity: 1; transform: translate3d(0,0,0); } }
.animate-slide-in-right { animation: opxSlideRight 0.22s var(--ease-silk) both; }

/* Progress bar + Cursor */
.scroll-progress-bar {
  position: fixed; top: 0; left: 0; right: 0; height: 2px; z-index: 60;
  transform-origin: left center; transform: scaleX(0);
  background: var(--accent); pointer-events: none;
}
.cursor-ripple {
  position: fixed; width: 10px; height: 10px; border-radius: 999px;
  border: 1.5px solid var(--accent); transform: translate(-50%,-50%) scale(0);
  opacity: 0; pointer-events: none;
}
.cursor-ripple-active { animation: opxCursorRipple 0.38s var(--ease-silk) forwards; }
@keyframes opxCursorRipple {
  0% { transform: translate(-50%,-50%) scale(0.4); opacity: 0.8; }
  100% { transform: translate(-50%,-50%) scale(4.2); opacity: 0; }
}
@media (pointer: fine) and (min-width: 1024px) {
  body, button, a { cursor: none; }
  input, textarea, select { cursor: text; }
}

/* Realistic OPX-T90X Thermal Printer Animations */
@keyframes opxHeadHeat { 0%,100% { opacity: 0.4; } 50% { opacity: 0.95; } }
.thermal-head-glow {
  background: linear-gradient(90deg, transparent, rgba(199,255,46,0.75), rgba(255,190,90,0.6), rgba(199,255,46,0.75), transparent);
  animation: opxHeadHeat 0.16s linear infinite;
}
@keyframes opxCutterFlash { 0% { background: rgba(255,255,255,0.95); opacity: 1; } 100% { background: transparent; opacity: 0; } }
.thermal-cutter-flash { animation: opxCutterFlash 0.22s ease-out forwards; }
@keyframes opxStampSlam {
  0% { opacity: 0; transform: scale(2) rotate(-14deg); }
  58% { opacity: 1; transform: scale(0.92) rotate(-4deg); }
  100% { opacity: 1; transform: scale(1) rotate(-4deg); }
}
.stamp-slam { animation: opxStampSlam 0.34s cubic-bezier(0.22, 1.35, 0.36, 1) forwards; }
@keyframes opxTearFly {
  0% { transform: translate3d(0,0,0) rotate(0deg); opacity: 1; }
  18% { transform: translate3d(0,-8px,0) rotate(-2.5deg); opacity: 1; }
  100% { transform: translate3d(28px,460px,0) rotate(13deg) scale(0.76); opacity: 0; }
}
.thermal-tear-fly { animation: opxTearFly 0.68s cubic-bezier(0.32,0.72,0,1) forwards !important; }
.thermal-zigzag {
  background:
    linear-gradient(-45deg, transparent 8px, #f4f4ed 0) 0 0 / 16px 12px repeat-x,
    linear-gradient(45deg, transparent 8px, #f4f4ed 0) 0 0 / 16px 12px repeat-x;
}

.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: color-mix(in srgb, var(--subtle) 50%, transparent); border-radius: 999px; }

/* === DEDICATED AUTO MOBILE APP THEME (PC UNTOUCHED) === */
@media (max-width: 1023px) {
  html, body, #root, main { max-width: 100vw !important; overflow-x: clip !important; }
  input, select, textarea { font-size: 16px !important; touch-action: manipulation; }
  button, a, label { touch-action: manipulation; }
  p, h1, h2, h3, span, a, td, th { overflow-wrap: anywhere; }
  header.sticky { padding-top: max(0.5rem, env(safe-area-inset-top)) !important; }
  main { padding-bottom: calc(5.8rem + env(safe-area-inset-bottom)) !important; }
  .mobile-bottom-dock {
    left: max(0.6rem, env(safe-area-inset-left)) !important;
    right: max(0.6rem, env(safe-area-inset-right)) !important;
    bottom: max(0.6rem, env(safe-area-inset-bottom)) !important;
    border-radius: 1.5rem !important;
    border: 1px solid var(--border) !important;
    padding: 0.35rem 0.4rem !important;
    box-shadow: 0 12px 28px -10px rgba(0, 0, 0, 0.35) !important;
  }
  .mobile-bottom-dock button {
    min-width: 52px !important;
    padding: 0.42rem 0.35rem !important;
    border-radius: 1rem !important;
    font-size: 9.5px !important;
  }
  .fixed.inset-0.z-\[70\] { align-items: flex-end !important; padding: 0 !important; }
  .fixed.inset-0.z-\[70\] > .glass-card {
    width: 100% !important; max-width: 100% !important; max-height: 82dvh !important;
    border-radius: 1.5rem 1.5rem 0 0 !important;
    padding-bottom: calc(1.5rem + env(safe-area-inset-bottom)) !important;
  }
  .thermal-modal-overlay {
    padding: max(0.75rem, env(safe-area-inset-top)) 0.5rem calc(5rem + env(safe-area-inset-bottom)) !important;
  }
  .thermal-modal-overlay .printable-receipt > div.px-6 {
    padding-left: 1rem !important; padding-right: 1rem !important;
  }
}

@media print {
  body * { visibility: hidden !important; }
  .printable-receipt, .printable-receipt * { visibility: visible !important; }
  .thermal-modal-overlay { position: static !important; background: white !important; padding: 0 !important; }
  .printable-receipt { position: fixed !important; left: 0 !important; top: 0 !important; width: 80mm !important; transform: none !important; box-shadow: none !important; }
  .no-print { display: none !important; }
}
OPX_EOF

echo "2/4 Making LuxuryBackground.tsx idle-sleep ultra-smooth (draws ONLY when moving/clicking + calm wave)..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
import { useEffect, useRef } from 'react';
import { useTheme } from '../data/themes';

interface Ripple {
  x: number;
  y: number;
  radius: number;
  alpha: number;
}

/**
 * Ultra-smooth, theme-matched interactive dot lattice.
 * Runs at crisp 60-120fps with automatic idle sleep (0% wasted CPU!).
 */
export function LuxuryBackground() {
  const { theme } = useTheme();
  const canvasRef = useRef<HTMLCanvasElement>(null);

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const rgb = theme.particleRgb;
    const isLight = theme.mode === 'light';
    let w = window.innerWidth;
    let h = window.innerHeight;
    let spacing = w < 768 ? 78 : 72;
    let cols = 0;
    let rows = 0;
    let mx = -9999;
    let my = -9999;
    let tx = -9999;
    let ty = -9999;
    let active = false;
    let rafId = 0;
    const ripples: Ripple[] = [];

    const resize = () => {
      w = window.innerWidth;
      h = window.innerHeight;
      spacing = w < 768 ? 78 : 72;
      cols = Math.ceil(w / spacing) + 2;
      rows = Math.ceil(h / spacing) + 2;
      canvas.width = w;
      canvas.height = h;
      renderStaticOrFrame();
    };

    const renderStaticOrFrame = () => {
      ctx.clearRect(0, 0, w, h);

      if (active) {
        const g = ctx.createRadialGradient(mx, my, 8, mx, my, 210);
        g.addColorStop(0, `rgba(${rgb}, ${isLight ? 0.14 : 0.18})`);
        g.addColorStop(1, `rgba(${rgb}, 0)`);
        ctx.fillStyle = g;
        ctx.beginPath();
        ctx.arc(mx, my, 210, 0, Math.PI * 2);
        ctx.fill();
      }

      const ox = (w - (cols - 1) * spacing) * 0.5;
      const oy = (h - (rows - 1) * spacing) * 0.5;
      const inf = 185;
      const infSq = inf * inf;
      const lit: { x: number; y: number }[] = [];

      for (let gy = 0; gy < rows; gy++) {
        for (let gx = 0; gx < cols; gx++) {
          let px = ox + gx * spacing;
          let py = oy + gy * spacing;
          let e = 0;

          if (active) {
            const dx = px - mx;
            const dy = py - my;
            const dSq = dx * dx + dy * dy;
            if (dSq < infSq && dSq > 1) {
              const dist = Math.sqrt(dSq);
              const p = 1 - dist / inf;
              const p2 = p * p;
              px += (dx / dist) * p2 * 18;
              py += (dy / dist) * p2 * 18;
              e = p2;
            }
          }

          for (let r = 0; r < ripples.length; r++) {
            const rp = ripples[r];
            const rdx = px - rp.x;
            const rdy = py - rp.y;
            const rd = Math.sqrt(rdx * rdx + rdy * rdy);
            const band = Math.abs(rd - rp.radius);
            if (band < 44 && rd > 1) {
              const amp = (1 - band / 44) * rp.alpha;
              px += (rdx / rd) * amp * 14;
              py += (rdy / rd) * amp * 14;
              if (amp > e) e = amp;
            }
          }

          ctx.fillStyle = `rgba(${rgb}, ${(isLight ? 0.16 : 0.18) + e * 0.7})`;
          ctx.beginPath();
          ctx.arc(px, py, 1.3 + e * 2.1, 0, Math.PI * 2);
          ctx.fill();
          if (e > 0.28) lit.push({ x: px, y: py });
        }
      }

      if (lit.length > 1) {
        ctx.strokeStyle = `rgba(${rgb}, ${isLight ? 0.24 : 0.28})`;
        ctx.lineWidth = 0.85;
        const maxLSq = (spacing * 1.65) ** 2;
        ctx.beginPath();
        for (let i = 0; i < lit.length; i++) {
          for (let j = i + 1; j < lit.length; j++) {
            const lx = lit[i].x - lit[j].x;
            const ly = lit[i].y - lit[j].y;
            if (lx * lx + ly * ly < maxLSq) {
              ctx.moveTo(lit[i].x, lit[i].y);
              ctx.lineTo(lit[j].x, lit[j].y);
            }
          }
        }
        ctx.stroke();
      }

      for (let r = 0; r < ripples.length; r++) {
        const rp = ripples[r];
        ctx.strokeStyle = `rgba(${rgb}, ${(rp.alpha * 0.5).toFixed(2)})`;
        ctx.lineWidth = 1.4;
        ctx.beginPath();
        ctx.arc(rp.x, rp.y, rp.radius, 0, Math.PI * 2);
        ctx.stroke();
      }
    };

    const tick = () => {
      if (active) {
        mx += (tx - mx) * 0.2;
        my += (ty - my) * 0.2;
      }
      for (let r = ripples.length - 1; r >= 0; r--) {
        ripples[r].radius += 7;
        ripples[r].alpha -= 0.025;
        if (ripples[r].alpha <= 0.02) ripples.splice(r, 1);
      }

      renderStaticOrFrame();

      const moving = active && (Math.abs(tx - mx) > 0.6 || Math.abs(ty - my) > 0.6);
      if (moving || ripples.length > 0) {
        rafId = window.requestAnimationFrame(tick);
      } else {
        rafId = 0;
      }
    };

    const kick = () => {
      if (!rafId) rafId = window.requestAnimationFrame(tick);
    };

    const onMove = (e: PointerEvent) => {
      tx = e.clientX;
      ty = e.clientY;
      if (!active) {
        mx = tx;
        my = ty;
        active = true;
      }
      kick();
    };
    const onLeave = () => {
      active = false;
      renderStaticOrFrame();
    };
    const onDown = (e: PointerEvent) => {
      ripples.push({ x: e.clientX, y: e.clientY, radius: 10, alpha: 0.8 });
      if (ripples.length > 2) ripples.shift();
      kick();
    };

    resize();
    window.addEventListener('resize', resize, { passive: true });
    window.addEventListener('pointermove', onMove, { passive: true });
    window.addEventListener('pointerdown', onDown, { passive: true });
    document.addEventListener('mouseleave', onLeave);

    return () => {
      window.removeEventListener('resize', resize);
      window.removeEventListener('pointermove', onMove);
      window.removeEventListener('pointerdown', onDown);
      document.removeEventListener('mouseleave', onLeave);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, [theme.particleRgb, theme.mode]);

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      <div
        className="absolute -left-[16%] -top-[18%] h-[560px] w-[560px] rounded-full opacity-90"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 65%)' }}
      />
      <div
        className="absolute -right-[14%] bottom-[-14%] h-[540px] w-[540px] rounded-full opacity-80"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 66%)' }}
      />
      <canvas ref={canvasRef} className="absolute inset-0 h-full w-full" />
    </div>
  );
}
OPX_EOF

echo "3/4 Tuning useMotionStack.ts (remove SplitType char thrash, crisp Lenis) & Inbox scroll isolation..."
cat << 'OPX_EOF' > src/hooks/useMotionStack.ts
import { useEffect } from 'react';
import Lenis from 'lenis';
import gsap from 'gsap';
import { ScrollTrigger } from 'gsap/ScrollTrigger';

gsap.registerPlugin(ScrollTrigger);

/**
 * Lightweight, conflict-free 120fps motion stack:
 * - Lenis smooth wheel scrolling (skipped on touch phones for native 120Hz feel!)
 * - Crisp single-owner GSAP fade-up for [data-gsap-card]
 * - Zero SplitType DOM char spam on tab switches!
 */
export function useMotionStack(activeTab: string) {
  useEffect(() => {
    const isTouch = window.matchMedia('(pointer: coarse)').matches;
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (isTouch || reduced) return;

    const lenis = new Lenis({
      lerp: 0.14,
      smoothWheel: true,
    });

    lenis.on('scroll', ScrollTrigger.update);
    const tick = (time: number) => lenis.raf(time * 1000);
    gsap.ticker.add(tick);

    return () => {
      gsap.ticker.remove(tick);
      lenis.destroy();
    };
  }, []);

  useEffect(() => {
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (reduced) return;

    const ctx = gsap.context(() => {
      const cards = gsap.utils.toArray<HTMLElement>('[data-gsap-card]');
      if (cards.length > 0) {
        gsap.fromTo(
          cards,
          { y: 12, opacity: 0 },
          {
            y: 0,
            opacity: 1,
            duration: 0.38,
            stagger: 0.035,
            ease: 'power3.out',
            clearProps: 'transform',
            scrollTrigger: {
              trigger: cards[0],
              start: 'top 95%',
              once: true,
            },
          }
        );
      }
    });

    return () => ctx.revert();
  }, [activeTab]);
}
OPX_EOF

python3 - << 'PY_EOF'
with open("src/components/InboxCrmView.tsx", "r", encoding="utf-8") as f:
    inbox = f.read()

# Ensure inner chat thread & customer list scroll natively without Lenis hijack
inbox = inbox.replace('className="mt-3 space-y-2 overflow-y-auto', 'data-lenis-prevent className="mt-3 space-y-2 overflow-y-auto')
inbox = inbox.replace('className="wa-wallpaper flex max-h-[420px]', 'data-lenis-prevent className="wa-wallpaper flex max-h-[420px]')

# Give Reply as Team / Simulate Customer container clean theme surface
inbox = inbox.replace('bg-white/[0.05] p-0.5', 'border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] p-0.5')

with open("src/components/InboxCrmView.tsx", "w", encoding="utf-8") as f:
    f.write(inbox)

# Also add data-lenis-prevent on AgentSetupView test chat scroll container
with open("src/components/AgentSetupView.tsx", "r", encoding="utf-8") as f:
    ag = f.read()
ag = ag.replace('className="wa-wallpaper flex h-[400px]', 'data-lenis-prevent className="wa-wallpaper flex h-[400px]')
with open("src/components/AgentSetupView.tsx", "w", encoding="utf-8") as f:
    f.write(ag)

# Also protect LandingView phone body text contrast on Light theme
with open("src/components/LandingView.tsx", "r", encoding="utf-8") as f:
    lv = f.read()
lv = lv.replace('bg-[#0A0A0A]/75 p-1.5', 'bg-[#0A0A0A] p-1.5')
lv = lv.replace('backdrop-blur-xl', '')
with open("src/components/LandingView.tsx", "w", encoding="utf-8") as f:
    f.write(lv)
print("Inbox, AgentSetup & Landing smoothness + theme polish complete!")
PY_EOF

echo "4/4 Running strict TypeScript check + Production Vite build..."
npx tsc --noEmit
npm run build

echo "=========================================="
echo "HIGH-PRIORITY SMOOTHNESS + AUTO THEME BUBBLES FIXED!"
echo "Push live with:"
echo "  cd /workspaces/WTp-Demo && git add . && git commit -m 'fix light/dark chat bubble theme match + restore max 120fps smoothness' && git push"
echo "=========================================="
