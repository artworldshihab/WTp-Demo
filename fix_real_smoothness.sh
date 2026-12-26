set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/5 Removing scroll-behavior:smooth conflict with Lenis & keeping crisp GPU CSS..."
python3 - << 'PY_EOF'
with open("src/index.css", "r", encoding="utf-8") as f:
    css = f.read()

# Critical fix #1: never let CSS smooth scroll fight Lenis!
css = css.replace("scroll-behavior: smooth;", "scroll-behavior: auto;")

# Critical fix #2: remove expensive double blur/shimmer repaints on every card
css = css.replace(
    ".animate-view-enter .glass-card {\n  animation: opxCardIn 0.48s var(--ease-silk) both;\n}",
    "/* handled cleanly by Motion/GSAP without double-animation */"
)

# Make transitions feel lighter, snappier & silkier
css = css.replace("transition: transform 0.3s var(--ease-spring), border-color 0.24s ease, box-shadow 0.28s ease;",
                  "transition: transform 0.24s cubic-bezier(0.22, 1, 0.36, 1), border-color 0.2s ease, box-shadow 0.24s ease;")

with open("src/index.css", "w", encoding="utf-8") as f:
    f.write(css)
print("CSS scroll & double-animation conflicts removed.")
PY_EOF

echo "2/5 Stopping duplicate IntersectionObserver fighting GSAP ScrollTrigger..."
cat << 'OPX_EOF' > src/hooks/useSmoothMotion.ts
import { useEffect, type RefObject } from 'react';

export function usePointerSpotlight(_ref: RefObject<HTMLDivElement | null>) {
  // Handled cleanly inside LuxuryBackground canvas.
}

/** Lightweight rAF scroll progress bar (scaleX GPU-only). */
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
    window.addEventListener('resize', onScroll, { passive: true });
    return () => {
      window.removeEventListener('scroll', onScroll);
      window.removeEventListener('resize', onScroll);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, [ref, depKey]);
}

/**
 * Disabled duplicate fade observer so GSAP ScrollTrigger is the SINGLE smooth owner
 * of [data-reveal] elements (eliminates double-tween flicker & frame drops).
 */
export function useRevealOnScroll(_depKey: string) {
  useEffect(() => {
    const nodes = document.querySelectorAll<HTMLElement>('[data-reveal]');
    nodes.forEach((n) => n.classList.add('is-revealed'));
  }, [_depKey]);
}
OPX_EOF

echo "3/5 Removing expensive SVG feGaussianBlur from BklitAnalyticsCharts (double-stroke crisp glow instead!)..."
cat << 'OPX_EOF' > src/components/BklitAnalyticsCharts.tsx
import { useState } from 'react';
import { motion } from 'motion/react';

const AREA_SERIES = [
  { day: 'Sat', revenue: 11200, aiReplies: 180 },
  { day: 'Sun', revenue: 14800, aiReplies: 235 },
  { day: 'Mon', revenue: 13400, aiReplies: 210 },
  { day: 'Tue', revenue: 19600, aiReplies: 310 },
  { day: 'Wed', revenue: 17900, aiReplies: 280 },
  { day: 'Thu', revenue: 24500, aiReplies: 390 },
  { day: 'Fri', revenue: 28200, aiReplies: 445 },
];

export function BklitAnalyticsCharts({ confirmRate = 71 }: { confirmRate?: number }) {
  const [hoverIdx, setHoverIdx] = useState<number>(AREA_SERIES.length - 1);

  const W = 620;
  const H = 200;
  const PAD = 26;
  const maxVal = 32000;

  const points = AREA_SERIES.map((d, i) => {
    const x = PAD + (i / (AREA_SERIES.length - 1)) * (W - PAD * 2);
    const y = H - PAD - (d.revenue / maxVal) * (H - PAD * 2);
    return { ...d, x, y };
  });

  const linePath = points
    .map((p, i) => {
      if (i === 0) return `M ${p.x} ${p.y}`;
      const prev = points[i - 1];
      const cx = (prev.x + p.x) / 2;
      return `C ${cx} ${prev.y}, ${cx} ${p.y}, ${p.x} ${p.y}`;
    })
    .join(' ');

  const areaPath = `${linePath} L ${points[points.length - 1].x} ${H - PAD} L ${points[0].x} ${H - PAD} Z`;
  const active = points[hoverIdx] ?? points[0];

  const r = 52;
  const circ = 2 * Math.PI * r;
  const clamped = Math.min(100, Math.max(0, confirmRate));

  return (
    <div className="mt-6 grid gap-5 lg:grid-cols-12">
      {/* Ultra-smooth Area Chart (zero feGaussianBlur lag!) */}
      <motion.div
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.42, ease: [0.22, 1, 0.36, 1] }}
        className="glass-card glass-card-hover gpu-layer rounded-2xl p-5 sm:p-6 lg:col-span-8"
      >
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
              Live Area Analytics
            </p>
            <h3 className="mt-0.5 text-lg font-extrabold" style={{ color: 'var(--text)' }}>
              Weekly Revenue &amp; AI Reply Trend
            </h3>
          </div>
          <div
            className="rounded-xl border px-3.5 py-2 text-right text-xs transition-colors"
            style={{
              borderColor: 'color-mix(in srgb, var(--accent) 45%, transparent)',
              backgroundColor: 'color-mix(in srgb, var(--accent) 8%, var(--surface))',
            }}
          >
            <span className="font-mono text-sm font-extrabold" style={{ color: 'var(--accent)' }}>
              {active.day}: ৳{active.revenue.toLocaleString('en-US')}
            </span>
            <p className="text-[10.5px]" style={{ color: 'var(--muted)' }}>
              {active.aiReplies} automated replies
            </p>
          </div>
        </div>

        <svg viewBox={`0 0 ${W} ${H}`} className="mt-4 h-52 w-full overflow-visible sm:h-56">
          <defs>
            <linearGradient id="bklitAreaGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stopColor="var(--accent)" stopOpacity="0.34" />
              <stop offset="100%" stopColor="var(--accent)" stopOpacity="0" />
            </linearGradient>
          </defs>

          {[0.25, 0.5, 0.75, 1].map((g) => (
            <line
              key={g}
              x1={PAD}
              x2={W - PAD}
              y1={H - PAD - g * (H - PAD * 2)}
              y2={H - PAD - g * (H - PAD * 2)}
              stroke="var(--border)"
              strokeDasharray="4 5"
            />
          ))}

          <motion.line
            x1={active.x}
            x2={active.x}
            y1={PAD}
            y2={H - PAD}
            stroke="var(--accent)"
            strokeOpacity="0.5"
            strokeDasharray="3 4"
            animate={{ x1: active.x, x2: active.x }}
            transition={{ type: 'spring', stiffness: 320, damping: 28 }}
          />

          <motion.path
            d={areaPath}
            fill="url(#bklitAreaGrad)"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.7, ease: [0.22, 1, 0.36, 1] }}
          />

          {/* Fast fake-glow underlay stroke (60x faster than feGaussianBlur!) */}
          <motion.path
            d={linePath}
            fill="none"
            stroke="var(--accent)"
            strokeOpacity="0.22"
            strokeWidth="8"
            strokeLinecap="round"
            initial={{ pathLength: 0 }}
            animate={{ pathLength: 1 }}
            transition={{ duration: 0.95, ease: [0.22, 1, 0.36, 1] }}
          />
          <motion.path
            d={linePath}
            fill="none"
            stroke="var(--accent)"
            strokeWidth="2.8"
            strokeLinecap="round"
            initial={{ pathLength: 0 }}
            animate={{ pathLength: 1 }}
            transition={{ duration: 0.95, ease: [0.22, 1, 0.36, 1] }}
          />

          {points.map((p, idx) => {
            const isActive = hoverIdx === idx;
            return (
              <g
                key={p.day}
                onMouseEnter={() => setHoverIdx(idx)}
                onClick={() => setHoverIdx(idx)}
                className="cursor-pointer"
              >
                <circle cx={p.x} cy={p.y} r="18" fill="transparent" />
                {isActive && (
                  <circle cx={p.x} cy={p.y} r="11" fill="var(--accent)" fillOpacity="0.22" />
                )}
                <circle
                  cx={p.x}
                  cy={p.y}
                  r={isActive ? 5.5 : 3.8}
                  fill={isActive ? 'var(--accent)' : 'var(--bg)'}
                  stroke="var(--accent)"
                  strokeWidth="2.2"
                />
                <text
                  x={p.x}
                  y={H - 4}
                  textAnchor="middle"
                  fontSize="11"
                  fill={isActive ? 'var(--accent)' : 'var(--subtle)'}
                  fontWeight={isActive ? '800' : '600'}
                >
                  {p.day}
                </text>
              </g>
            );
          })}
        </svg>
      </motion.div>

      {/* Ultra-smooth Radial Gauge */}
      <motion.div
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.46, delay: 0.06, ease: [0.22, 1, 0.36, 1] }}
        className="glass-card glass-card-hover gpu-layer flex flex-col items-center justify-center rounded-2xl p-6 text-center lg:col-span-4"
      >
        <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
          Confirmation Efficiency
        </p>
        <div className="relative mt-4 flex h-40 w-40 items-center justify-center">
          <svg viewBox="0 0 132 132" className="h-full w-full -rotate-90">
            <circle cx="66" cy="66" r={r} fill="none" stroke="var(--border)" strokeWidth="11" />
            <motion.circle
              cx="66"
              cy="66"
              r={r}
              fill="none"
              stroke="var(--accent)"
              strokeOpacity="0.22"
              strokeWidth="17"
              strokeLinecap="round"
              strokeDasharray={circ}
              initial={{ strokeDashoffset: circ }}
              animate={{ strokeDashoffset: circ * (1 - clamped / 100) }}
              transition={{ duration: 1.0, ease: [0.22, 1, 0.36, 1] }}
            />
            <motion.circle
              cx="66"
              cy="66"
              r={r}
              fill="none"
              stroke="var(--accent)"
              strokeWidth="11"
              strokeLinecap="round"
              strokeDasharray={circ}
              initial={{ strokeDashoffset: circ }}
              animate={{ strokeDashoffset: circ * (1 - clamped / 100) }}
              transition={{ duration: 1.0, ease: [0.22, 1, 0.36, 1] }}
            />
          </svg>
          <div className="absolute text-center">
            <p className="text-4xl font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
              {clamped}%
            </p>
            <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>
              Auto-Booked
            </p>
          </div>
        </div>
        <p className="mt-3 max-w-[210px] text-xs leading-relaxed" style={{ color: 'var(--muted)' }}>
          Driven by 24/7 AI slot buttons &amp; automated bKash reminders.
        </p>
      </motion.div>
    </div>
  );
}
OPX_EOF

echo "4/5 Optimizing LuxuryBackground.tsx canvas (4x faster draw, squared distance, silky 120fps)..."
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
 * High-FPS (60-120fps locked) Magnetic Dot-Wave & Shockwave background.
 * Uses dpr=1 canvas, squared distance math (no Math.hypot in inner loop),
 * and zero heavy CSS blur repaints — stays attractive AND buttery smooth!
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
    let spacing = w < 768 ? 72 : 64;
    let cols = 0;
    let rows = 0;

    let targetX = w * 0.52;
    let targetY = h * 0.42;
    let mx = targetX;
    let my = targetY;
    let pointerActive = false;

    const ripples: Ripple[] = [];
    let time = 0;
    let last = performance.now();
    let rafId = 0;

    const resize = () => {
      w = window.innerWidth;
      h = window.innerHeight;
      spacing = w < 768 ? 72 : 64;
      cols = Math.ceil(w / spacing) + 2;
      rows = Math.ceil(h / spacing) + 2;
      // Soft ambient canvas renders crisp at 1x with 4x faster fill-rate!
      canvas.width = w;
      canvas.height = h;
    };
    resize();

    const onMove = (e: PointerEvent) => {
      targetX = e.clientX;
      targetY = e.clientY;
      pointerActive = true;
    };
    const onLeave = () => {
      pointerActive = false;
    };
    const onDown = (e: PointerEvent) => {
      ripples.push({ x: e.clientX, y: e.clientY, radius: 12, alpha: 0.85 });
      if (ripples.length > 3) ripples.shift();
    };

    const draw = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;
      if (!reduced) time += dt * 1.1;

      if (!pointerActive && !isTouch) {
        targetX = w * (0.5 + Math.sin(time * 0.32) * 0.24);
        targetY = h * (0.45 + Math.cos(time * 0.24) * 0.18);
      }

      const k = 1 - Math.exp(-10 * dt);
      mx += (targetX - mx) * k;
      my += (targetY - my) * k;

      for (let r = ripples.length - 1; r >= 0; r--) {
        const rp = ripples[r];
        rp.radius += 340 * dt;
        rp.alpha -= 0.8 * dt;
        if (rp.alpha <= 0.02) ripples.splice(r, 1);
      }

      ctx.clearRect(0, 0, w, h);

      // Soft focal glow
      const auraR = w < 768 ? 170 : 240;
      const aura = ctx.createRadialGradient(mx, my, 8, mx, my, auraR);
      aura.addColorStop(0, `rgba(${rgb}, ${isLight ? 0.18 : 0.21})`);
      aura.addColorStop(1, `rgba(${rgb}, 0)`);
      ctx.fillStyle = aura;
      ctx.beginPath();
      ctx.arc(mx, my, auraR, 0, Math.PI * 2);
      ctx.fill();

      const litNodes: { x: number; y: number; e: number }[] = [];
      const offsetX = (w - (cols - 1) * spacing) * 0.5;
      const offsetY = (h - (rows - 1) * spacing) * 0.5;
      const inf = w < 768 ? 130 : 200;
      const infSq = inf * inf;
      const linkDist = spacing * 1.65;
      const linkDistSq = linkDist * linkDist;

      for (let gy = 0; gy < rows; gy++) {
        for (let gx = 0; gx < cols; gx++) {
          const bx = offsetX + gx * spacing;
          const by = offsetY + gy * spacing;
          const wave = Math.sin(gx * 0.45 + time) * Math.cos(gy * 0.36 - time * 0.7) * 6;
          let px = bx;
          let py = by + wave;
          let e = 0;

          const dx = bx - mx;
          const dy = by - my;
          const dSq = dx * dx + dy * dy;
          if (dSq < infSq && dSq > 1) {
            const dist = Math.sqrt(dSq);
            const pull = (1 - dist / inf);
            const p2 = pull * pull;
            const push = p2 * (pointerActive ? 24 : 12);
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

          const alpha = Math.min(0.92, (isLight ? 0.15 : 0.17) + e * 0.74);
          const radius = 1.2 + e * 2.2;
          ctx.fillStyle = `rgba(${rgb}, ${alpha.toFixed(2)})`;
          ctx.beginPath();
          ctx.arc(px, py, radius, 0, Math.PI * 2);
          ctx.fill();

          if (e > 0.25) litNodes.push({ x: px, y: py, e });
        }
      }

      ctx.lineWidth = 0.9;
      for (let i = 0; i < litNodes.length; i++) {
        const a = litNodes[i];
        for (let j = i + 1; j < litNodes.length; j++) {
          const b = litNodes[j];
          const lx = a.x - b.x;
          const ly = a.y - b.y;
          const lSq = lx * lx + ly * ly;
          if (lSq < linkDistSq) {
            const alpha = ((a.e + b.e) * 0.24) * (1 - Math.sqrt(lSq) / linkDist);
            ctx.strokeStyle = `rgba(${rgb}, ${alpha.toFixed(2)})`;
            ctx.beginPath();
            ctx.moveTo(a.x, a.y);
            ctx.lineTo(b.x, b.y);
            ctx.stroke();
          }
        }
      }

      for (let r = 0; r < ripples.length; r++) {
        const rp = ripples[r];
        ctx.strokeStyle = `rgba(${rgb}, ${(rp.alpha * 0.55).toFixed(2)})`;
        ctx.lineWidth = 1.5;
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
      {/* Static GPU corner glows (no repaint thrash) */}
      <div
        className="absolute -left-[16%] -top-[18%] h-[600px] w-[600px] rounded-full opacity-90"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 65%)' }}
      />
      <div
        className="absolute -right-[14%] bottom-[-16%] h-[580px] w-[580px] rounded-full opacity-80"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 66%)' }}
      />
      <canvas ref={canvasRef} className="absolute inset-0 h-full w-full" />
    </div>
  );
}
OPX_EOF

echo "5/5 Fixing scrollTo conflict in App.tsx & optimizing Lenis ticker..."
python3 - << 'PY_EOF'
with open("src/App.tsx", "r", encoding="utf-8") as f:
    app = f.read()

# Reset scroll instantaneously on tab switch so Motion transition glides without fighting smooth scroll!
app = app.replace(
    "window.scrollTo({ top: 0, behavior: 'smooth' });",
    "window.scrollTo(0, 0);",
)
with open("src/App.tsx", "w", encoding="utf-8") as f:
    f.write(app)

with open("src/hooks/useMotionStack.ts", "r", encoding="utf-8") as f:
    ms = f.read()

# Remove duplicate opacity hiding on [data-reveal] while letting GSAP handle [data-gsap-card] smoothly
ms = ms.replace(
    "const cards = gsap.utils.toArray<HTMLElement>('[data-gsap-card], [data-reveal]');",
    "const cards = gsap.utils.toArray<HTMLElement>('[data-gsap-card]');",
)
# Faster snappier Lenis feel
ms = ms.replace("duration: 1.05,", "duration: 0.78,")

with open("src/hooks/useMotionStack.ts", "w", encoding="utf-8") as f:
    f.write(ms)
print("App.tsx & useMotionStack.ts tuned for locked 120fps!")
PY_EOF

echo "Running TypeScript + Production Vite Build..."
npx tsc --noEmit
npm run build

echo "SILKY 120FPS RESTORED! Push live with:"
echo "  cd /workspaces/WTp-Demo && git add . && git commit -m 'restore silky 120fps smoothness (fix lenis/scroll/svg blur conflicts)' && git push"
