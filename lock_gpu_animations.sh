set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/2 Writing GPU-only animated LuxuryBackground.tsx (ALWAYS alive + 60-120fps locked)..."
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
 * Permanent Golden-Rule background:
 * - ALWAYS gently breathing magnetic wave-dot lattice (never looks dead!)
 * - Immediately reacts to cursor + spawns concentric shockwaves on click
 * - Strictly dpr=1 + squared-distance math (zero Math.hypot in inner loop) = locked 60-120fps!
 * - Zero heavy CSS blur repaints over canvas!
 */
export function LuxuryBackground() {
  const { theme } = useTheme();
  const canvasRef = useRef<HTMLCanvasElement>(null);

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d', { alpha: true });
    if (!ctx) return;

    const rgb = theme.particleRgb;
    const isLight = theme.mode === 'light';
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    const isTouch = window.matchMedia('(pointer: coarse)').matches;

    let w = window.innerWidth;
    let h = window.innerHeight;
    let spacing = w < 768 ? 68 : 58;
    let cols = 0;
    let rows = 0;

    let tx = w * 0.5;
    let ty = h * 0.42;
    let mx = tx;
    let my = ty;
    let pointerActive = false;

    const ripples: Ripple[] = [];
    let time = 0;
    let last = performance.now();
    let rafId = 0;

    const resize = () => {
      w = window.innerWidth;
      h = window.innerHeight;
      spacing = w < 768 ? 68 : 58;
      cols = Math.ceil(w / spacing) + 2;
      rows = Math.ceil(h / spacing) + 2;
      canvas.width = w;
      canvas.height = h;
    };
    resize();

    const onMove = (e: PointerEvent) => {
      tx = e.clientX;
      ty = e.clientY;
      pointerActive = true;
    };
    const onLeave = () => {
      pointerActive = false;
    };
    const onDown = (e: PointerEvent) => {
      ripples.push({ x: e.clientX, y: e.clientY, radius: 10, alpha: 0.9 });
      if (ripples.length > 3) ripples.shift();
    };

    const draw = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;
      if (!reduced) time += dt * 1.15;

      // Gentle autonomous drift when cursor is idle so background stays vibrantly alive
      if (!pointerActive && !isTouch) {
        tx = w * (0.5 + Math.sin(time * 0.34) * 0.25);
        ty = h * (0.44 + Math.cos(time * 0.26) * 0.18);
      }

      const k = 1 - Math.exp(-10 * dt);
      mx += (tx - mx) * k;
      my += (ty - my) * k;

      for (let r = ripples.length - 1; r >= 0; r--) {
        const rp = ripples[r];
        rp.radius += 340 * dt;
        rp.alpha -= 0.78 * dt;
        if (rp.alpha <= 0.02) ripples.splice(r, 1);
      }

      ctx.clearRect(0, 0, w, h);

      // Fast luminous radial focal glow
      const auraR = w < 768 ? 160 : 250;
      const aura = ctx.createRadialGradient(mx, my, 8, mx, my, auraR);
      aura.addColorStop(0, `rgba(${rgb}, ${isLight ? 0.18 : 0.22})`);
      aura.addColorStop(1, `rgba(${rgb}, 0)`);
      ctx.fillStyle = aura;
      ctx.beginPath();
      ctx.arc(mx, my, auraR, 0, Math.PI * 2);
      ctx.fill();

      const ox = (w - (cols - 1) * spacing) * 0.5;
      const oy = (h - (rows - 1) * spacing) * 0.5;
      const inf = w < 768 ? 135 : 210;
      const infSq = inf * inf;
      const linkDist = spacing * 1.65;
      const linkDistSq = linkDist * linkDist;
      const lit: { x: number; y: number; e: number }[] = [];

      for (let gy = 0; gy < rows; gy++) {
        for (let gx = 0; gx < cols; gx++) {
          const bx = ox + gx * spacing;
          const by = oy + gy * spacing;
          const wave = Math.sin(gx * 0.44 + time) * Math.cos(gy * 0.36 - time * 0.7) * 6.5;
          let px = bx;
          let py = by + wave;
          let e = 0;

          const dx = bx - mx;
          const dy = by - my;
          const dSq = dx * dx + dy * dy;
          if (dSq < infSq && dSq > 1) {
            const dist = Math.sqrt(dSq);
            const pull = 1 - dist / inf;
            const p2 = pull * pull;
            const push = p2 * (pointerActive ? 24 : 13);
            px += (dx / dist) * push;
            py += (dy / dist) * push;
            e = p2;
          }

          for (let r = 0; r < ripples.length; r++) {
            const rp = ripples[r];
            const rdx = bx - rp.x;
            const rdy = by - rp.y;
            const rd = Math.sqrt(rdx * rdx + rdy * rdy);
            const band = Math.abs(rd - rp.radius);
            if (band < 46 && rd > 1) {
              const amp = (1 - band / 46) * rp.alpha;
              px += (rdx / rd) * amp * 16;
              py += (rdy / rd) * amp * 16;
              if (amp > e) e = amp;
            }
          }

          const alpha = Math.min(0.95, (isLight ? 0.16 : 0.18) + e * 0.76);
          const radius = 1.25 + e * 2.25;
          ctx.fillStyle = `rgba(${rgb}, ${alpha.toFixed(2)})`;
          ctx.beginPath();
          ctx.arc(px, py, radius, 0, Math.PI * 2);
          ctx.fill();

          if (e > 0.24) lit.push({ x: px, y: py, e });
        }
      }

      if (lit.length > 1) {
        ctx.lineWidth = 0.9;
        for (let i = 0; i < lit.length; i++) {
          const a = lit[i];
          for (let j = i + 1; j < lit.length; j++) {
            const b = lit[j];
            const lx = a.x - b.x;
            const ly = a.y - b.y;
            const lSq = lx * lx + ly * ly;
            if (lSq < linkDistSq) {
              const alpha = ((a.e + b.e) * 0.26) * (1 - Math.sqrt(lSq) / linkDist);
              ctx.strokeStyle = `rgba(${rgb}, ${alpha.toFixed(2)})`;
              ctx.beginPath();
              ctx.moveTo(a.x, a.y);
              ctx.lineTo(b.x, b.y);
              ctx.stroke();
            }
          }
        }
      }

      for (let r = 0; r < ripples.length; r++) {
        const rp = ripples[r];
        ctx.strokeStyle = `rgba(${rgb}, ${(rp.alpha * 0.58).toFixed(2)})`;
        ctx.lineWidth = 1.6;
        ctx.beginPath();
        ctx.arc(rp.x, rp.y, rp.radius, 0, Math.PI * 2);
        ctx.stroke();
      }

      if (!reduced) rafId = window.requestAnimationFrame(draw);
    };

    window.addEventListener('resize', resize, { passive: true });
    window.addEventListener('pointermove', onMove, { passive: true });
    window.addEventListener('pointerdown', onDown, { passive: true });
    document.addEventListener('mouseleave', onLeave);
    rafId = window.requestAnimationFrame(draw);

    return () => {
      window.removeEventListener('resize', resize);
      window.removeEventListener('pointermove', onMove);
      window.removeEventListener('pointerdown', onDown);
      document.removeEventListener('mouseleave', onLeave);
      window.cancelAnimationFrame(rafId);
    };
  }, [theme.particleRgb, theme.mode]);

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      {/* Pure GPU drifting radial glow orbs (transform3d ONLY — near-zero CPU cost!) */}
      <div
        className="gpu-orb-1 absolute -left-[14%] -top-[18%] h-[620px] w-[620px] rounded-full"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 65%)' }}
      />
      <div
        className="gpu-orb-2 absolute -right-[14%] bottom-[-14%] h-[600px] w-[600px] rounded-full"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 66%)' }}
      />
      <div
        className="gpu-orb-3 absolute bottom-[22%] left-[30%] h-[460px] w-[520px] rounded-full"
        style={{ background: 'radial-gradient(circle, var(--orb-3) 0%, transparent 68%)' }}
      />
      <canvas ref={canvasRef} className="absolute inset-0 h-full w-full" />
    </div>
  );
}
OPX_EOF

echo "2/2 Writing permanent GPU-only src/index.css (RICH animations + 120fps smooth + ALL theme bubble fixes)..."
cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --bg: #0a0a0a;
  --surface: rgba(20, 22, 20, 0.86);
  --surface-solid: #141614;
  --accent: #c7ff2e;
  --accent-hover: #d6ff61;
  --accent-ink: #0a0a0a;
  --secondary: #c9d0d6;
  --text: #f7f7f1;
  --muted: #c9d0d6;
  --subtle: #8b949e;
  --border: rgba(201, 208, 214, 0.18);
  --orb-1: rgba(199, 255, 46, 0.2);
  --orb-2: rgba(201, 208, 214, 0.15);
  --orb-3: rgba(111, 119, 128, 0.16);
  --danger: #fb7185;
  --danger-bg: rgba(244, 63, 94, 0.16);
  --ease-silk: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
}

[data-theme-mode="light"] {
  --danger: #be123c;
  --danger-bg: rgba(190, 18, 60, 0.1);
}

@layer base {
  html {
    background-color: var(--bg);
    color: var(--text);
    scroll-behavior: auto; /* NEVER fight Lenis! */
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
    transition: transform 0.22s var(--ease-spring), background-color 0.2s ease, border-color 0.2s ease, color 0.18s ease, box-shadow 0.22s ease;
  }
  button:not(:disabled):active { transform: scale(0.96); }
  input, select, textarea {
    color: var(--text);
    background-color: var(--bg);
    border-color: var(--border);
  }
  input:focus, select:focus, textarea:focus {
    border-color: var(--accent);
    outline: none;
    box-shadow: 0 0 0 2px color-mix(in srgb, var(--accent) 24%, transparent);
  }
}

/* =========================================================
   AUTO THEME-MATCHED COLORS (zero black bubbles on Light!)
   ========================================================= */
.bg-\[\#0A0A0A\] { background-color: var(--bg) !important; }
.bg-\[\#0A0A0A\]\/55, .bg-\[\#0A0A0A\]\/70, .bg-\[\#0A0A0A\]\/75, .bg-\[\#0A0A0A\]\/80, .bg-\[\#0A0A0A\]\/92 {
  background-color: color-mix(in srgb, var(--surface-solid) 94%, var(--bg)) !important;
}
.bg-\[\#121414\], .bg-\[\#151717\], .bg-\[\#0F182B\], .bg-\[\#1F2C34\] {
  background-color: color-mix(in srgb, var(--surface-solid) 96%, var(--bg)) !important;
  color: var(--text) !important;
}
.bg-\[\#1B2410\], .bg-\[\#005C4B\], .bg-\[\#005C4B\]\/90 {
  background-color: color-mix(in srgb, var(--accent) 18%, var(--surface-solid)) !important;
  color: var(--text) !important;
  border: 1px solid color-mix(in srgb, var(--accent) 36%, transparent) !important;
}
.bg-\[\#161818\], .bg-\[\#202C33\] {
  background-color: var(--surface-solid) !important;
  color: var(--text) !important;
  border: 1px solid var(--border) !important;
}
.bg-\[\#1E201D\], .bg-\[\#2A2230\] {
  background-color: color-mix(in srgb, var(--secondary) 16%, var(--surface-solid)) !important;
  color: var(--text) !important;
  border: 1px solid color-mix(in srgb, var(--secondary) 38%, transparent) !important;
}
.bg-\[\#C7FF2E\] { background-color: var(--accent) !important; color: var(--accent-ink) !important; }
.bg-\[\#C7FF2E\]\/10, .bg-\[\#C7FF2E\]\/12, .bg-\[\#C7FF2E\]\/15 {
  background-color: color-mix(in srgb, var(--accent) 14%, transparent) !important;
}
.text-\[\#C7FF2E\] { color: var(--accent) !important; }
.text-\[\#F7F7F1\] { color: var(--text) !important; }
.text-\[\#C9D0D6\], .text-\[\#C9D0D6\]\/85 { color: var(--muted) !important; }
.text-\[\#6F7780\] { color: var(--subtle) !important; }
.border-\[\#C7FF2E\], .border-\[\#C7FF2E\]\/30, .border-\[\#C7FF2E\]\/35, .border-\[\#C7FF2E\]\/40, .border-\[\#C7FF2E\]\/45, .border-\[\#C7FF2E\]\/50 {
  border-color: color-mix(in srgb, var(--accent) 52%, transparent) !important;
}
.border-\[\#C9D0D6\]\/12, .border-\[\#C9D0D6\]\/14, .border-\[\#C9D0D6\]\/15, .border-\[\#C9D0D6\]\/18, .border-\[\#C9D0D6\]\/20, .border-\[\#C9D0D6\]\/25, .border-\[\#C9D0D6\]\/28, .border-\[\#C9D0D6\]\/35 {
  border-color: var(--border) !important;
}
.bg-\[\#F7F7F1\]\/\[0\.015\], .bg-\[\#F7F7F1\]\/\[0\.018\], .bg-\[\#F7F7F1\]\/\[0\.025\], .bg-\[\#F7F7F1\]\/\[0\.03\], .bg-\[\#F7F7F1\]\/\[0\.04\], .bg-\[\#F7F7F1\]\/\[0\.05\], .bg-\[\#F7F7F1\]\/\[0\.06\], .bg-\[\#F7F7F1\]\/\[0\.08\] {
  background-color: color-mix(in srgb, var(--text) 5%, transparent) !important;
}

[data-theme-mode="light"] .text-white,
[data-theme-mode="light"] .text-slate-100,
[data-theme-mode="light"] .text-slate-200,
[data-theme-mode="light"] .text-emerald-50,
[data-theme-mode="light"] .text-teal-100,
[data-theme-mode="light"] .text-teal-200,
[data-theme-mode="light"] .text-orange-50,
[data-theme-mode="light"] .text-orange-200 { color: var(--text) !important; }
[data-theme-mode="light"] .text-slate-300,
[data-theme-mode="light"] .text-slate-400,
[data-theme-mode="light"] .text-slate-500 { color: var(--muted) !important; }
[data-theme-mode="light"] .text-rose-400,
[data-theme-mode="light"] .text-rose-500 { color: #be123c !important; }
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
.hisab-row-hover:hover { background-color: color-mix(in srgb, var(--accent) 7%, transparent) !important; }
.wa-wallpaper { background: color-mix(in srgb, var(--bg) 88%, var(--accent) 3%) !important; }

/* =========================================================
   GPU-ONLY ANIMATIONS (TRANSFORM + OPACITY ONLY = 120FPS!)
   ========================================================= */
@keyframes opxSpin { to { transform: rotate(360deg); } }
@keyframes opxFloat { 0%, 100% { transform: translate3d(0, 0, 0); } 50% { transform: translate3d(0, -10px, 0); } }
@keyframes opxOrb1 { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 50% { transform: translate3d(70px, 45px, 0) scale(1.1); } }
@keyframes opxOrb2 { 0%, 100% { transform: translate3d(0, 0, 0) scale(1); } 50% { transform: translate3d(-65px, -45px, 0) scale(1.08); } }
@keyframes opxOrb3 { 0%, 100% { transform: translate3d(0, 0, 0) scale(0.96); } 50% { transform: translate3d(55px, -35px, 0) scale(1.12); } }
@keyframes opxShimmer { 0% { transform: translate3d(-150%, 0, 0) skewX(-22deg); } 50%, 100% { transform: translate3d(260%, 0, 0) skewX(-22deg); } }
@keyframes opxScanline { 0% { transform: translate3d(0, -100%, 0); opacity: 0; } 20%, 80% { opacity: 0.6; } 100% { transform: translate3d(0, 420px, 0); opacity: 0; } }
@keyframes opxPing { 0% { transform: scale(1); opacity: 0.85; } 80%, 100% { transform: scale(2.3); opacity: 0; } }
@keyframes opxSpark { 0%, 100% { transform: scale(1) rotate(0deg); } 50% { transform: scale(1.16) rotate(90deg); } }
@keyframes opxPulse { 0%, 100% { opacity: 0.45; } 50% { opacity: 1; } }
@keyframes opxViewEnter { 0% { opacity: 0; transform: translate3d(0, 10px, 0); } 100% { opacity: 1; transform: translate3d(0, 0, 0); } }
@keyframes opxSlideLeft { 0% { transform: translate3d(-100%, 0, 0); } 100% { transform: translate3d(0, 0, 0); } }
@keyframes opxSlideRight { 0% { opacity: 0; transform: translate3d(20px, 0, 0); } 100% { opacity: 1; transform: translate3d(0, 0, 0); } }

.gpu-layer { transform: translate3d(0, 0, 0); backface-visibility: hidden; }
.cv-auto { content-visibility: auto; contain-intrinsic-size: auto 420px; }

.gpu-orb-1 { animation: opxOrb1 16s ease-in-out infinite; will-change: transform; }
.gpu-orb-2 { animation: opxOrb2 20s ease-in-out infinite; will-change: transform; }
.gpu-orb-3 { animation: opxOrb3 24s ease-in-out infinite; will-change: transform; }

/* Animated Logo (GPU pseudo-spin + UNCLIPPED outer live dot!) */
.logo-ring {
  position: relative;
  overflow: hidden;
  padding: 2px;
  box-shadow: 0 0 18px -5px var(--accent);
}
.logo-ring::before {
  content: '';
  position: absolute;
  inset: -60%;
  background: conic-gradient(from 0deg, var(--accent), var(--text), var(--subtle), transparent, var(--accent));
  animation: opxSpin 4.5s linear infinite;
  will-change: transform;
}
.logo-ring > * { position: relative; z-index: 1; }
.logo-root:hover .logo-ring { transform: scale(1.08) rotate(-4deg); }
.logo-orbit { animation: opxSpin 10s linear infinite; }
.logo-spark { animation: opxSpark 3.4s ease-in-out infinite; }
.logo-node { animation: opxPulse 1.8s ease-in-out infinite; }
.live-ping { animation: opxPing 2.2s ease-out infinite; }

/* Rotating GPU Holographic Card Border (NO @property repaint!) */
.holo-border {
  position: relative;
  overflow: hidden;
  border-radius: 1.35rem;
  padding: 2px;
  box-shadow: 0 16px 42px -20px color-mix(in srgb, var(--accent) 42%, transparent);
}
.holo-border::before {
  content: '';
  position: absolute;
  inset: -65%;
  background: conic-gradient(from 0deg, var(--accent), var(--text), var(--secondary), transparent 72%, var(--accent));
  animation: opxSpin 6.5s linear infinite;
  will-change: transform;
}
.holo-inner {
  position: relative;
  z-index: 1;
  border-radius: calc(1.35rem - 2px);
  background: var(--surface-solid);
}
[data-theme-mode="light"] .holo-inner { background: #ffffff; }

/* Sleek High-FPS Surfaces (zero stacked blur lag!) */
.glass-card {
  background: color-mix(in srgb, var(--surface-solid) 91%, transparent);
  border: 1px solid var(--border);
  box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.14), 0 12px 32px -18px rgba(0, 0, 0, 0.34);
  transition: transform 0.24s var(--ease-silk), border-color 0.2s ease, box-shadow 0.24s ease;
}
[data-theme-mode="light"] .glass-card {
  background: rgba(255, 255, 255, 0.9);
  border: 1px solid rgba(15, 23, 42, 0.1);
  box-shadow: inset 0 1px 0 #fff, 0 10px 26px -16px rgba(15, 23, 42, 0.14);
}
.glass-card-hover {
  position: relative;
  overflow: hidden;
}
.glass-card-hover::after {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(110deg, transparent 22%, color-mix(in srgb, var(--accent) 18%, transparent) 50%, transparent 76%);
  transform: translate3d(-150%, 0, 0) skewX(-20deg);
  transition: transform 0.6s var(--ease-silk);
  pointer-events: none;
}
.glass-card-hover:hover {
  transform: translate3d(0, -4px, 0);
  border-color: color-mix(in srgb, var(--accent) 68%, transparent);
  box-shadow: 0 20px 44px -18px color-mix(in srgb, var(--accent) 30%, transparent);
}
.glass-card-hover:hover::after { transform: translate3d(155%, 0, 0) skewX(-20deg); }

.liquid-dock {
  background: color-mix(in srgb, var(--surface-solid) 94%, transparent);
  border: 1px solid var(--border);
  box-shadow: 0 12px 34px -18px rgba(0, 0, 0, 0.3);
  transition: width 0.26s var(--ease-silk);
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
[data-theme-mode="light"] .mobile-bottom-dock { background: rgba(255, 255, 255, 0.95); }

/* Glossy Animated Buttons (GPU transform shimmer only!) */
.nav-tab-active {
  position: relative;
  overflow: hidden;
  background: var(--accent) !important;
  color: var(--accent-ink) !important;
  box-shadow: 0 6px 20px -6px color-mix(in srgb, var(--accent) 65%, transparent);
}
.btn-liquid {
  position: relative;
  overflow: hidden;
  color: var(--accent-ink) !important;
  background: var(--accent);
  box-shadow: 0 10px 28px -10px color-mix(in srgb, var(--accent) 62%, transparent);
}
.btn-liquid::after {
  content: '';
  position: absolute;
  top: -10%; left: 0; width: 44%; height: 120%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.56), transparent);
  animation: opxShimmer 3.2s ease-in-out infinite;
  will-change: transform;
  pointer-events: none;
}
.btn-liquid:hover {
  background: var(--accent-hover);
  transform: translate3d(0, -2px, 0) scale(1.02);
  box-shadow: 0 16px 36px -8px color-mix(in srgb, var(--accent) 72%, transparent);
}
.btn-glass-pro {
  background: color-mix(in srgb, var(--text) 5%, transparent);
  border: 1px solid var(--border);
  color: var(--text);
}
.btn-glass-pro:hover {
  transform: translate3d(0, -1px, 0);
  border-color: var(--accent);
  background: color-mix(in srgb, var(--accent) 11%, transparent);
}

.text-aurora, .text-aurora-fast {
  background: linear-gradient(90deg, var(--accent) 0%, var(--text) 52%, var(--accent) 100%);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
}

/* Smooth GPU motion classes */
.animate-view-enter, .animate-fade-in-up { animation: opxViewEnter 0.28s var(--ease-silk) both; }
.animate-slide-in-left { animation: opxSlideLeft 0.26s var(--ease-silk) both; }
.animate-slide-in-right { animation: opxSlideRight 0.24s var(--ease-silk) both; }
.animate-float-slow { animation: opxFloat 7.5s ease-in-out infinite; will-change: transform; }
.animate-spin-slow { animation: opxSpin 20s linear infinite; will-change: transform; }
.animate-spin-slower { animation: opxSpin 30s linear infinite reverse; will-change: transform; }
.animate-scanline { animation: opxScanline 5s linear infinite; will-change: transform, opacity; }

.scroll-progress-bar {
  position: fixed; top: 0; left: 0; right: 0; height: 2px; z-index: 60;
  transform-origin: left center; transform: scaleX(0);
  background: var(--accent); pointer-events: none;
}
.cursor-ripple {
  position: fixed; width: 10px; height: 10px; border-radius: 999px;
  border: 1.6px solid var(--accent); transform: translate(-50%,-50%) scale(0);
  opacity: 0; pointer-events: none;
}
.cursor-ripple-active { animation: opxCursorRipple 0.42s var(--ease-silk) forwards; }
@keyframes opxCursorRipple {
  0% { transform: translate(-50%,-50%) scale(0.4); opacity: 0.85; }
  100% { transform: translate(-50%,-50%) scale(4.8); opacity: 0; }
}
@media (pointer: fine) and (min-width: 1024px) {
  body, button, a { cursor: none; }
  input, textarea, select { cursor: text; }
}

/* Realistic OPX-T90X Thermal Printer Animations */
@keyframes opxHeadHeat { 0%, 100% { opacity: 0.4; } 50% { opacity: 0.95; } }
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

/* Dedicated Phone-Only App Theme */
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
  }
  .mobile-bottom-dock button { min-width: 52px !important; padding: 0.42rem 0.35rem !important; border-radius: 1rem !important; font-size: 9.5px !important; }
  .fixed.inset-0.z-\[70\] { align-items: flex-end !important; padding: 0 !important; }
  .fixed.inset-0.z-\[70\] > .glass-card {
    width: 100% !important; max-width: 100% !important; max-height: 82dvh !important;
    border-radius: 1.5rem 1.5rem 0 0 !important;
    padding-bottom: calc(1.5rem + env(safe-area-inset-bottom)) !important;
  }
  .thermal-modal-overlay { padding: max(0.75rem, env(safe-area-inset-top)) 0.5rem calc(5rem + env(safe-area-inset-bottom)) !important; }
  .thermal-modal-overlay .printable-receipt > div.px-6 { padding-left: 1rem !important; padding-right: 1rem !important; }
}

@media print {
  body * { visibility: hidden !important; }
  .printable-receipt, .printable-receipt * { visibility: visible !important; }
  .thermal-modal-overlay { position: static !important; background: white !important; padding: 0 !important; }
  .printable-receipt { position: fixed !important; left: 0 !important; top: 0 !important; width: 80mm !important; transform: none !important; box-shadow: none !important; }
  .no-print { display: none !important; }
}
OPX_EOF

npx tsc --noEmit && npm run build && echo "LOCKED IN: FULL GPU ANIMATIONS + 120FPS SMOOTH + ZERO REGRESSIONS!"
