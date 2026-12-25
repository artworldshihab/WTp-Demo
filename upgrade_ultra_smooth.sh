set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/4 Upgrading src/hooks/useSmoothMotion.ts (dt-independent 120Hz physics + 3D card tilt)..."
cat << 'OPX_EOF' > src/hooks/useSmoothMotion.ts
import { useEffect, type RefObject } from 'react';

/** Exponential frame-rate-independent damping (feels identical on 60Hz/120Hz/144Hz). */
function damp(current: number, target: number, lambda: number, dt: number): number {
  return current + (target - current) * (1 - Math.exp(-lambda * dt));
}

/**
 * Silky damped cursor liquid spotlight glow (desktop fine pointers only).
 * Pure GPU transform3d — zero React re-renders.
 */
export function usePointerSpotlight(ref: RefObject<HTMLDivElement | null>) {
  useEffect(() => {
    const el = ref.current;
    if (!el || window.matchMedia('(pointer: coarse)').matches) return;

    let targetX = window.innerWidth * 0.5;
    let targetY = window.innerHeight * 0.35;
    let curX = targetX;
    let curY = targetY;
    let last = performance.now();
    let rafId = 0;

    const onMove = (e: PointerEvent) => {
      targetX = e.clientX;
      targetY = e.clientY;
    };

    const tick = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;
      curX = damp(curX, targetX, 7.5, dt);
      curY = damp(curY, targetY, 7.5, dt);
      el.style.transform = `translate3d(${curX - 260}px, ${curY - 260}px, 0)`;
      rafId = window.requestAnimationFrame(tick);
    };

    window.addEventListener('pointermove', onMove, { passive: true });
    rafId = window.requestAnimationFrame(tick);

    return () => {
      window.removeEventListener('pointermove', onMove);
      window.cancelAnimationFrame(rafId);
    };
  }, [ref]);
}

/**
 * Damped top scroll progress bar — silky even with notched mouse-wheel scrolling.
 */
export function useScrollProgress(ref: RefObject<HTMLDivElement | null>, depKey: string) {
  useEffect(() => {
    const bar = ref.current;
    if (!bar) return;

    let target = 0;
    let current = 0;
    let last = performance.now();
    let rafId = 0;

    const calcTarget = () => {
      const doc = document.documentElement;
      const max = Math.max(1, doc.scrollHeight - doc.clientHeight);
      target = Math.min(1, Math.max(0, window.scrollY / max));
    };

    const tick = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;
      current = damp(current, target, 12, dt);
      bar.style.transform = `scaleX(${current.toFixed(4)})`;
      if (Math.abs(target - current) > 0.0004) {
        rafId = window.requestAnimationFrame(tick);
      } else {
        rafId = 0;
      }
    };

    const kick = () => {
      calcTarget();
      if (!rafId) {
        last = performance.now();
        rafId = window.requestAnimationFrame(tick);
      }
    };

    calcTarget();
    current = target;
    bar.style.transform = `scaleX(${current})`;

    window.addEventListener('scroll', kick, { passive: true });
    window.addEventListener('resize', kick, { passive: true });

    return () => {
      window.removeEventListener('scroll', kick);
      window.removeEventListener('resize', kick);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, [ref, depKey]);
}

/**
 * Smooth IntersectionObserver wave reveal + lightweight 3D glass card tilt & glare.
 */
export function useRevealOnScroll(depKey: string) {
  useEffect(() => {
    // 1) Staggered reveal on scroll
    const nodes = Array.from(document.querySelectorAll<HTMLElement>('[data-reveal]'));
    const io = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-revealed');
            io.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.06, rootMargin: '0px 0px -18px 0px' }
    );

    nodes.forEach((n, idx) => {
      n.style.transitionDelay = `${Math.min(idx % 6, 5) * 42}ms`;
      io.observe(n);
    });

    // 2) Smooth interactive glare + gentle 3D tilt on .glass-card-hover (desktop only)
    const isTouch = window.matchMedia('(pointer: coarse)').matches;
    const cards = isTouch
      ? []
      : Array.from(document.querySelectorAll<HTMLElement>('.glass-card-hover'));

    const cleanups = cards.map((card) => {
      const onMove = (e: PointerEvent) => {
        const rect = card.getBoundingClientRect();
        const px = (e.clientX - rect.left) / rect.width;
        const py = (e.clientY - rect.top) / rect.height;
        const rx = (0.5 - py) * 5.2;
        const ry = (px - 0.5) * 5.2;
        card.style.setProperty('--mx', `${(px * 100).toFixed(1)}%`);
        card.style.setProperty('--my', `${(py * 100).toFixed(1)}%`);
        card.style.transform = `perspective(900px) translate3d(0, -4px, 0) rotateX(${rx.toFixed(2)}deg) rotateY(${ry.toFixed(2)}deg) scale(1.012)`;
      };

      const onLeave = () => {
        card.style.transform = '';
      };

      card.addEventListener('pointermove', onMove, { passive: true });
      card.addEventListener('pointerleave', onLeave, { passive: true });

      return () => {
        card.removeEventListener('pointermove', onMove);
        card.removeEventListener('pointerleave', onLeave);
        card.style.transform = '';
      };
    });

    return () => {
      io.disconnect();
      cleanups.forEach((fn) => fn());
    };
  }, [depKey]);
}
OPX_EOF

echo "2/4 Upgrading src/components/CustomCursor.tsx (velocity stretch + 120Hz spring)..."
cat << 'OPX_EOF' > src/components/CustomCursor.tsx
import { useEffect, useRef } from 'react';

function damp(current: number, target: number, lambda: number, dt: number): number {
  return current + (target - current) * (1 - Math.exp(-lambda * dt));
}

/**
 * Silky velocity-aware custom cursor (desktop fine pointers only):
 * - Instant razor-crisp core dot
 * - Damped spring outer ring with subtle organic stretch along velocity vector
 * - Expands & tints smoothly over interactive controls
 * - Clean click ripple wave on pointerdown
 */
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
    let dx = tx;
    let dy = ty;
    let rx = tx;
    let ry = ty;
    let visible = false;
    let hovering = false;
    let pressed = false;
    let scaleCur = 1;
    let last = performance.now();
    let rafId = 0;

    const show = () => {
      if (!visible) {
        visible = true;
        dot.style.opacity = '1';
        ring.style.opacity = '1';
      }
    };

    const onMove = (e: PointerEvent) => {
      tx = e.clientX;
      ty = e.clientY;
      show();
      const target = e.target as HTMLElement | null;
      hovering = Boolean(
        target?.closest('button, a, input, select, textarea, [role="button"], .glass-card-hover')
      );
    };

    const onDown = (e: PointerEvent) => {
      pressed = true;
      ripple.style.left = `${e.clientX}px`;
      ripple.style.top = `${e.clientY}px`;
      ripple.classList.remove('cursor-ripple-active');
      void ripple.offsetWidth;
      ripple.classList.add('cursor-ripple-active');
    };

    const onUp = () => {
      pressed = false;
    };

    const onLeave = () => {
      visible = false;
      dot.style.opacity = '0';
      ring.style.opacity = '0';
    };

    const tick = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;

      dx = damp(dx, tx, 38, dt);
      dy = damp(dy, ty, 38, dt);
      rx = damp(rx, tx, 12.5, dt);
      ry = damp(ry, ty, 12.5, dt);

      const vx = tx - rx;
      const vy = ty - ry;
      const speed = Math.min(1.4, Math.hypot(vx, vy) / 110);
      const angle = Math.atan2(vy, vx) * (180 / Math.PI);

      const targetScale = pressed ? 0.78 : hovering ? 1.62 : 1;
      scaleCur = damp(scaleCur, targetScale, 16, dt);

      const stretchX = hovering || pressed ? scaleCur : scaleCur * (1 + speed * 0.24);
      const stretchY = hovering || pressed ? scaleCur : scaleCur / (1 + speed * 0.14);

      dot.style.transform = `translate3d(${dx - 4}px, ${dy - 4}px, 0) scale(${pressed ? 0.65 : hovering ? 1.35 : 1})`;
      ring.style.transform = `translate3d(${rx - 20}px, ${ry - 20}px, 0) rotate(${angle.toFixed(1)}deg) scale(${stretchX.toFixed(3)}, ${stretchY.toFixed(3)})`;
      ring.style.borderColor = hovering ? 'var(--accent)' : 'var(--muted)';
      ring.style.backgroundColor = hovering
        ? 'color-mix(in srgb, var(--accent) 13%, transparent)'
        : 'transparent';

      rafId = window.requestAnimationFrame(tick);
    };

    window.addEventListener('pointermove', onMove, { passive: true });
    window.addEventListener('pointerdown', onDown, { passive: true });
    window.addEventListener('pointerup', onUp, { passive: true });
    document.addEventListener('mouseleave', onLeave);
    rafId = window.requestAnimationFrame(tick);

    return () => {
      window.removeEventListener('pointermove', onMove);
      window.removeEventListener('pointerdown', onDown);
      window.removeEventListener('pointerup', onUp);
      document.removeEventListener('mouseleave', onLeave);
      window.cancelAnimationFrame(rafId);
    };
  }, []);

  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-[100] hidden lg:block">
      <div
        ref={dotRef}
        className="fixed left-0 top-0 h-2 w-2 rounded-full opacity-0 will-change-transform"
        style={{
          backgroundColor: 'var(--accent)',
          boxShadow: '0 0 12px var(--accent)',
          transition: 'opacity 0.25s ease',
        }}
      />
      <div
        ref={ringRef}
        className="fixed left-0 top-0 h-10 w-10 rounded-full border-[1.5px] opacity-0 will-change-transform"
        style={{
          borderColor: 'var(--muted)',
          transition: 'opacity 0.25s ease, background-color 0.22s ease, border-color 0.2s ease',
        }}
      />
      <div ref={rippleRef} className="cursor-ripple" />
    </div>
  );
}
OPX_EOF

echo "3/4 Upgrading src/components/LuxuryBackground.tsx (Retina DPR-sharp + dt smooth canvas)..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
import { useEffect, useRef } from 'react';
import { useTheme } from '../data/themes';
import { usePointerSpotlight } from '../hooks/useSmoothMotion';

interface Particle {
  x: number;
  y: number;
  vx: number;
  vy: number;
  r: number;
}

export function LuxuryBackground() {
  const { theme } = useTheme();
  const spotRef = useRef<HTMLDivElement>(null);
  const canvasRef = useRef<HTMLCanvasElement>(null);
  usePointerSpotlight(spotRef);

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const rgb = theme.particleRgb;
    const isMobile = window.innerWidth < 768;
    const count = isMobile ? 20 : 48;
    const maxDist = isMobile ? 96 : 142;

    let w = window.innerWidth;
    let h = window.innerHeight;
    let dpr = Math.min(2, window.devicePixelRatio || 1);
    let mouseX = -999;
    let mouseY = -999;
    let last = performance.now();
    let rafId = 0;

    const resize = () => {
      w = window.innerWidth;
      h = window.innerHeight;
      dpr = Math.min(2, window.devicePixelRatio || 1);
      canvas.width = Math.floor(w * dpr);
      canvas.height = Math.floor(h * dpr);
      canvas.style.width = `${w}px`;
      canvas.style.height = `${h}px`;
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    };
    resize();

    const particles: Particle[] = Array.from({ length: count }, () => ({
      x: Math.random() * w,
      y: Math.random() * h,
      vx: (Math.random() - 0.5) * 26,
      vy: (Math.random() - 0.5) * 26,
      r: 1.15 + Math.random() * 1.65,
    }));

    const onMove = (e: PointerEvent) => {
      mouseX = e.clientX;
      mouseY = e.clientY;
    };
    const onLeave = () => {
      mouseX = -999;
      mouseY = -999;
    };

    const draw = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;

      ctx.clearRect(0, 0, w, h);

      for (let i = 0; i < particles.length; i++) {
        const p = particles[i];
        p.x += p.vx * dt;
        p.y += p.vy * dt;

        // Soft wrap edges for zero harsh bouncing
        if (p.x < -20) p.x = w + 20;
        if (p.x > w + 20) p.x = -20;
        if (p.y < -20) p.y = h + 20;
        if (p.y > h + 20) p.y = -20;

        // Subtle silky pull near cursor
        const mdx = mouseX - p.x;
        const mdy = mouseY - p.y;
        const mdist = Math.hypot(mdx, mdy);
        if (mdist < 185 && mdist > 2) {
          p.x += (mdx / mdist) * 14 * dt;
          p.y += (mdy / mdist) * 14 * dt;
          ctx.beginPath();
          ctx.moveTo(p.x, p.y);
          ctx.lineTo(mouseX, mouseY);
          ctx.strokeStyle = `rgba(${rgb}, ${(1 - mdist / 185) * 0.32})`;
          ctx.lineWidth = 0.9;
          ctx.stroke();
        }

        ctx.beginPath();
        ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2);
        ctx.fillStyle = `rgba(${rgb}, 0.52)`;
        ctx.fill();

        for (let j = i + 1; j < particles.length; j++) {
          const q = particles[j];
          const dx = p.x - q.x;
          const dy = p.y - q.y;
          const dist = Math.hypot(dx, dy);
          if (dist < maxDist) {
            const alpha = Math.pow(1 - dist / maxDist, 1.4) * 0.24;
            ctx.beginPath();
            ctx.moveTo(p.x, p.y);
            ctx.lineTo(q.x, q.y);
            ctx.strokeStyle = `rgba(${rgb}, ${alpha.toFixed(3)})`;
            ctx.lineWidth = 0.75;
            ctx.stroke();
          }
        }
      }

      rafId = window.requestAnimationFrame(draw);
    };

    window.addEventListener('resize', resize, { passive: true });
    window.addEventListener('pointermove', onMove, { passive: true });
    document.addEventListener('mouseleave', onLeave);
    rafId = window.requestAnimationFrame(draw);

    return () => {
      window.removeEventListener('resize', resize);
      window.removeEventListener('pointermove', onMove);
      document.removeEventListener('mouseleave', onLeave);
      window.cancelAnimationFrame(rafId);
    };
  }, [theme.particleRgb]);

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden transition-colors duration-500"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      <div
        className="bg-orb-1 absolute -left-[16%] -top-[18%] h-[560px] w-[560px] rounded-full will-change-transform sm:h-[720px] sm:w-[720px]"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 68%)' }}
      />
      <div
        className="bg-orb-2 absolute -right-[14%] top-[8%] h-[520px] w-[520px] rounded-full will-change-transform sm:h-[680px] sm:w-[680px]"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 70%)' }}
      />
      <div
        className="bg-orb-3 absolute bottom-[-20%] left-[20%] h-[520px] w-[680px] rounded-full will-change-transform sm:h-[640px] sm:w-[860px]"
        style={{ background: 'radial-gradient(circle, var(--orb-3) 0%, transparent 72%)' }}
      />

      <div
        ref={spotRef}
        className="hidden h-[520px] w-[520px] rounded-full will-change-transform md:block"
        style={{
          position: 'absolute',
          left: 0,
          top: 0,
          background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 68%)',
        }}
      />

      <div
        className="bg-grid-pulse absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, var(--border) 1px, transparent 1px), linear-gradient(to bottom, var(--border) 1px, transparent 1px)',
          backgroundSize: '64px 64px',
          opacity: theme.mode === 'light' ? 0.5 : 0.34,
          maskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.9) 35%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.9) 35%, transparent 100%)',
        }}
      />

      <canvas ref={canvasRef} className="absolute inset-0 h-full w-full opacity-85" />
      <div className="bg-light-beam-a absolute -inset-y-[20%] left-0 w-[34%]" />
    </div>
  );
}
OPX_EOF

echo "4/4 Polishing GPU transition curves & staggered choreography in src/index.css..."
cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

@property --holo-angle {
  syntax: '<angle>';
  initial-value: 0deg;
  inherits: false;
}

:root {
  --bg: #0a0a0a;
  --surface: rgba(20, 22, 20, 0.62);
  --surface-solid: #121412;
  --accent: #c7ff2e;
  --accent-hover: #d6ff61;
  --accent-ink: #0a0a0a;
  --secondary: #c9d0d6;
  --text: #f7f7f1;
  --muted: #c9d0d6;
  --subtle: #6f7780;
  --border: rgba(201, 208, 214, 0.18);
  --orb-1: rgba(199, 255, 46, 0.2);
  --orb-2: rgba(201, 208, 214, 0.16);
  --orb-3: rgba(111, 119, 128, 0.18);
  --ease-silk: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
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
    transition: background-color 0.55s var(--ease-silk), color 0.4s var(--ease-silk);
  }
  button:not(:disabled),
  a {
    transition:
      transform 0.32s var(--ease-spring),
      background-color 0.3s var(--ease-silk),
      border-color 0.3s var(--ease-silk),
      box-shadow 0.34s var(--ease-silk),
      color 0.24s var(--ease-silk),
      opacity 0.24s var(--ease-silk);
  }
  button:not(:disabled):active {
    transform: scale(0.952);
  }
  input, select, textarea {
    transition: border-color 0.28s var(--ease-silk), box-shadow 0.28s var(--ease-silk), background-color 0.35s var(--ease-silk);
  }
  input:focus, select:focus, textarea:focus {
    box-shadow: 0 0 0 3px color-mix(in srgb, var(--accent) 22%, transparent);
  }
}

/* Universal Theme Bridges (all 10 dark + light themes work instantaneously) */
.bg-\[\#0A0A0A\] { background-color: var(--bg) !important; }
.bg-\[\#0A0A0A\]\/55, .bg-\[\#0A0A0A\]\/70, .bg-\[\#0A0A0A\]\/75, .bg-\[\#0A0A0A\]\/80, .bg-\[\#0A0A0A\]\/92 {
  background-color: color-mix(in srgb, var(--bg) 78%, transparent) !important;
}
.bg-\[\#C7FF2E\] { background-color: var(--accent) !important; color: var(--accent-ink) !important; }
.bg-\[\#C7FF2E\]\/10, .bg-\[\#C7FF2E\]\/12, .bg-\[\#C7FF2E\]\/15 {
  background-color: color-mix(in srgb, var(--accent) 15%, transparent) !important;
}
.text-\[\#C7FF2E\] { color: var(--accent) !important; }
.text-\[\#F7F7F1\] { color: var(--text) !important; }
.text-\[\#C9D0D6\], .text-\[\#C9D0D6\]\/85 { color: var(--muted) !important; }
.text-\[\#6F7780\] { color: var(--subtle) !important; }
.border-\[\#C7FF2E\], .border-\[\#C7FF2E\]\/35, .border-\[\#C7FF2E\]\/40, .border-\[\#C7FF2E\]\/50 {
  border-color: color-mix(in srgb, var(--accent) 55%, transparent) !important;
}
.border-\[\#C9D0D6\]\/12, .border-\[\#C9D0D6\]\/14, .border-\[\#C9D0D6\]\/15, .border-\[\#C9D0D6\]\/18, .border-\[\#C9D0D6\]\/20, .border-\[\#C9D0D6\]\/25, .border-\[\#C9D0D6\]\/28, .border-\[\#C9D0D6\]\/35 {
  border-color: var(--border) !important;
}
.bg-\[\#F7F7F1\]\/\[0\.015\], .bg-\[\#F7F7F1\]\/\[0\.018\], .bg-\[\#F7F7F1\]\/\[0\.025\], .bg-\[\#F7F7F1\]\/\[0\.03\], .bg-\[\#F7F7F1\]\/\[0\.04\], .bg-\[\#F7F7F1\]\/\[0\.05\], .bg-\[\#F7F7F1\]\/\[0\.06\], .bg-\[\#F7F7F1\]\/\[0\.08\] {
  background-color: color-mix(in srgb, var(--text) 6%, transparent) !important;
}
[data-theme-mode="light"] input,
[data-theme-mode="light"] select,
[data-theme-mode="light"] textarea {
  background-color: rgba(255, 255, 255, 0.88) !important;
  color: var(--text) !important;
  border-color: var(--border) !important;
}
[data-theme-mode="light"] .bg-\[\#1B2410\],
[data-theme-mode="light"] .bg-\[\#161818\],
[data-theme-mode="light"] .bg-\[\#121414\],
[data-theme-mode="light"] .bg-\[\#151717\] {
  background-color: color-mix(in srgb, var(--accent) 12%, var(--surface-solid)) !important;
  color: var(--text) !important;
}

/* Custom Cursor Click Ripple */
.cursor-ripple {
  position: fixed;
  width: 12px;
  height: 12px;
  border-radius: 999px;
  border: 1.8px solid var(--accent);
  transform: translate(-50%, -50%) scale(0);
  opacity: 0;
  pointer-events: none;
  will-change: transform, opacity;
}
.cursor-ripple-active {
  animation: opxCursorRipple 0.58s var(--ease-silk) forwards;
}
@keyframes opxCursorRipple {
  0% { transform: translate(-50%, -50%) scale(0.35); opacity: 0.9; }
  100% { transform: translate(-50%, -50%) scale(5.8); opacity: 0; }
}

@media (pointer: fine) and (min-width: 1024px) {
  body, button, a { cursor: none; }
  input, textarea, select { cursor: text; }
}

/* Top GPU Scroll Progress Bar */
.scroll-progress-bar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  height: 2.5px;
  z-index: 60;
  transform-origin: left center;
  transform: scaleX(0);
  background: linear-gradient(90deg, var(--accent), var(--text), var(--accent));
  box-shadow: 0 0 14px var(--accent);
  pointer-events: none;
  will-change: transform;
}

/* Silky Scroll Reveal (pure GPU transform + opacity, zero blur jank!) */
[data-reveal] {
  opacity: 0;
  transform: translate3d(0, 20px, 0) scale(0.988);
  transition: opacity 0.62s var(--ease-silk), transform 0.68s var(--ease-silk);
  will-change: transform, opacity;
}
[data-reveal].is-revealed {
  opacity: 1;
  transform: translate3d(0, 0, 0) scale(1);
}

/* GPU Keyframes */
@keyframes opxGradientFlow { 0%,100% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } }
@keyframes opxShimmerSweep { 0% { transform: translate3d(-160%,0,0) skewX(-22deg); } 50%,100% { transform: translate3d(280%,0,0) skewX(-22deg); } }
@keyframes opxSpin { to { transform: rotate(360deg); } }
@keyframes opxSpinHolo { to { --holo-angle: 360deg; } }
@keyframes opxFloatY { 0%,100% { transform: translate3d(0,0,0); } 50% { transform: translate3d(0,-9px,0); } }
@keyframes opxOrbDrift1 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(78px,50px,0) scale(1.13); } }
@keyframes opxOrbDrift2 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(-74px,58px,0) scale(1.11); } }
@keyframes opxOrbDrift3 { 0%,100% { transform: translate3d(0,0,0) scale(0.96); } 50% { transform: translate3d(88px,-54px,0) scale(1.16); } }
@keyframes opxBeamSweep { 0% { transform: translate3d(-140%,0,0) skewX(-24deg); opacity: 0; } 25%,75% { opacity: 0.6; } 100% { transform: translate3d(460%,0,0) skewX(-24deg); opacity: 0; } }
@keyframes opxGridPulse { 0%,100% { opacity: 0.34; } 50% { opacity: 0.64; } }
@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 14px, 0) scale(0.992); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxStaggerIn {
  0% { opacity: 0; transform: translate3d(0, 16px, 0) scale(0.985); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxSlideInLeft { 0% { transform: translate3d(-100%, 0, 0); } 100% { transform: translate3d(0, 0, 0); } }
@keyframes opxSlideInRight { 0% { opacity: 0; transform: translate3d(24px,0,0) scale(0.96); } 100% { opacity: 1; transform: translate3d(0,0,0) scale(1); } }
@keyframes opxPingSlow { 0% { transform: scale(1); opacity: 0.85; } 75%,100% { transform: scale(2.4); opacity: 0; } }
@keyframes opxScanline { 0% { transform: translate3d(0,-100%,0); opacity: 0; } 20%,80% { opacity: 0.55; } 100% { transform: translate3d(0,420px,0); opacity: 0; } }
@keyframes opxSparkPulse { 0%,100% { transform: scale(1) rotate(0deg); } 50% { transform: scale(1.16) rotate(90deg); } }
@keyframes opxNodeBlink { 0%,100% { opacity: 0.35; } 50% { opacity: 1; } }
@keyframes opxStripeMove { 0% { background-position: 0 0; } 100% { background-position: 32px 0; } }

.bg-orb-1 { animation: opxOrbDrift1 20s ease-in-out infinite; }
.bg-orb-2 { animation: opxOrbDrift2 24s ease-in-out infinite; }
.bg-orb-3 { animation: opxOrbDrift3 28s ease-in-out infinite; }
.bg-light-beam-a {
  background: linear-gradient(90deg, transparent, var(--orb-1), transparent);
  animation: opxBeamSweep 14s ease-in-out infinite;
  will-change: transform, opacity;
}
.bg-grid-pulse { animation: opxGridPulse 7s ease-in-out infinite; }

.logo-ring {
  position: relative;
  padding: 1.8px;
  background: conic-gradient(from var(--holo-angle), var(--accent) 0deg, var(--text) 95deg, var(--subtle) 185deg, transparent 260deg, var(--accent) 360deg);
  animation: opxSpinHolo 4.8s linear infinite;
  box-shadow: 0 0 22px -6px var(--accent);
  transition: transform 0.38s var(--ease-spring);
}
.logo-root:hover .logo-ring { transform: scale(1.1) rotate(-5deg); }
.logo-aura { animation: opxGridPulse 3s ease-in-out infinite; }
.logo-orbit { animation: opxSpin 10s linear infinite; }
.logo-spark { animation: opxSparkPulse 3.6s ease-in-out infinite; }
.logo-node { animation: opxNodeBlink 1.9s ease-in-out infinite; }
.live-ping { animation: opxPingSlow 2.4s cubic-bezier(0,0,0.2,1) infinite; }

/* Buttery Staggered View Transitions (zero blur!) */
.animate-view-enter {
  animation: opxViewEnter 0.44s var(--ease-silk) both;
  will-change: transform, opacity;
}
.animate-view-enter .glass-card {
  animation: opxStaggerIn 0.52s var(--ease-silk) both;
}
.animate-view-enter .glass-card:nth-child(2) { animation-delay: 35ms; }
.animate-view-enter .glass-card:nth-child(3) { animation-delay: 70ms; }
.animate-view-enter .glass-card:nth-child(4) { animation-delay: 105ms; }
.animate-view-enter .glass-card:nth-child(5) { animation-delay: 140ms; }
.animate-view-enter .glass-card:nth-child(6) { animation-delay: 175ms; }

.animate-fade-in-up { animation: opxViewEnter 0.46s var(--ease-silk) both; }
.animate-slide-in-left { animation: opxSlideInLeft 0.34s var(--ease-silk) both; }
.animate-slide-in-right { animation: opxSlideInRight 0.34s var(--ease-silk) both; }
.animate-float-slow { animation: opxFloatY 8.5s ease-in-out infinite; will-change: transform; }
.animate-spin-slow { animation: opxSpin 20s linear infinite; will-change: transform; }
.animate-spin-slower { animation: opxSpin 30s linear infinite reverse; will-change: transform; }
.animate-scanline { animation: opxScanline 5.2s linear infinite; will-change: transform, opacity; }

/* Liquid Glass Cards with cursor-tracked glare reflection */
.glass-card {
  background: var(--surface);
  backdrop-filter: blur(22px) saturate(160%);
  -webkit-backdrop-filter: blur(22px) saturate(160%);
  border: 1px solid var(--border);
  box-shadow: inset 0 1px 0 0 color-mix(in srgb, var(--text) 16%, transparent), 0 18px 46px -22px rgba(0,0,0,0.52);
  transition: transform 0.38s var(--ease-silk), border-color 0.28s var(--ease-silk), box-shadow 0.36s var(--ease-silk), background-color 0.45s ease;
}
.glass-card-hover {
  position: relative;
  overflow: hidden;
  --mx: 50%;
  --my: 50%;
  transform-style: preserve-3d;
  will-change: transform;
  transition: transform 0.28s var(--ease-silk), border-color 0.28s var(--ease-silk), box-shadow 0.36s var(--ease-silk);
}
.glass-card-hover::before {
  content: '';
  position: absolute;
  inset: 0;
  background: radial-gradient(280px circle at var(--mx) var(--my), color-mix(in srgb, var(--accent) 22%, transparent), transparent 65%);
  opacity: 0;
  transition: opacity 0.32s var(--ease-silk);
  pointer-events: none;
}
.glass-card-hover:hover {
  border-color: color-mix(in srgb, var(--accent) 68%, transparent);
  box-shadow: 0 26px 58px -22px color-mix(in srgb, var(--accent) 30%, transparent);
}
.glass-card-hover:hover::before { opacity: 1; }

.liquid-dock {
  background: color-mix(in srgb, var(--surface-solid) 86%, transparent);
  backdrop-filter: blur(28px) saturate(180%);
  -webkit-backdrop-filter: blur(28px) saturate(180%);
  border: 1px solid var(--border);
  box-shadow: 0 18px 48px -20px rgba(0,0,0,0.52);
  transition: width 0.34s var(--ease-silk), background-color 0.45s ease, border-color 0.4s ease;
}
.mobile-bottom-dock {
  background: color-mix(in srgb, var(--surface-solid) 92%, transparent);
  backdrop-filter: blur(28px) saturate(190%);
  -webkit-backdrop-filter: blur(28px) saturate(190%);
  border-top: 1px solid var(--border);
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
}

.nav-tab-active {
  background: var(--accent) !important;
  color: var(--accent-ink) !important;
  box-shadow: 0 8px 24px -8px color-mix(in srgb, var(--accent) 72%, transparent);
}

.btn-liquid {
  position: relative;
  overflow: hidden;
  color: var(--accent-ink) !important;
  background: linear-gradient(120deg, var(--accent) 0%, var(--accent-hover) 50%, var(--accent) 100%);
  background-size: 220% 220%;
  animation: opxGradientFlow 4.2s ease infinite;
  box-shadow: 0 14px 34px -10px color-mix(in srgb, var(--accent) 56%, transparent);
  will-change: transform;
}
.btn-liquid::after {
  content: '';
  position: absolute;
  top: -10%;
  left: 0;
  width: 44%;
  height: 120%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.55), transparent);
  animation: opxShimmerSweep 3.6s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover {
  transform: translate3d(0, -2px, 0) scale(1.028);
  box-shadow: 0 20px 44px -8px color-mix(in srgb, var(--accent) 74%, transparent);
}

.btn-glass-pro {
  background: color-mix(in srgb, var(--text) 6%, transparent);
  border: 1px solid var(--border);
  color: var(--text);
}
.btn-glass-pro:hover {
  transform: translate3d(0, -1px, 0);
  border-color: var(--accent);
  background: color-mix(in srgb, var(--accent) 12%, transparent);
}

.holo-border {
  border-radius: 1.3rem;
  padding: 2px;
  background: conic-gradient(from var(--holo-angle), var(--accent) 0deg, var(--text) 90deg, var(--subtle) 180deg, var(--accent) 360deg);
  animation: opxSpinHolo 6.5s linear infinite;
}
.holo-inner {
  border-radius: calc(1.3rem - 2px);
  background: var(--surface-solid);
  transition: background-color 0.45s ease;
}

.text-aurora {
  background: linear-gradient(90deg, var(--accent) 0%, var(--text) 45%, var(--secondary) 75%, var(--accent) 100%);
  background-size: 220% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 6s linear infinite;
}
.text-aurora-fast {
  background: linear-gradient(90deg, var(--text) 0%, var(--accent) 50%, var(--text) 100%);
  background-size: 200% auto;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: opxGradientFlow 4s linear infinite;
}

div[style*="width:"].rounded-full {
  background-image: repeating-linear-gradient(-45deg, rgba(255,255,255,0.22) 0px, rgba(255,255,255,0.22) 8px, transparent 8px, transparent 16px);
  background-size: 32px 32px;
  animation: opxStripeMove 1.5s linear infinite;
}

.wa-wallpaper {
  background: color-mix(in srgb, var(--bg) 82%, transparent);
}

.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: var(--bg); }
::-webkit-scrollbar-thumb { background: var(--subtle); border-radius: 999px; }

@media (max-width: 640px) {
  input, select, textarea { font-size: 16px !important; }
}
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
OPX_EOF

echo "Checking TypeScript..."
npx tsc --noEmit

echo "Starting ultra-smooth 120Hz Opareex WhatsApp AI Agent on port 5173..."
npm run dev
