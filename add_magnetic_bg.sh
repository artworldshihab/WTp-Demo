set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/3 Creating uncommon Magnetic Dot-Wave + Click Shockwave LuxuryBackground.tsx..."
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
 * Uncommon, ultra-smooth interactive background:
 * - Breathing 2D magnetic wave-dot lattice (GPU-friendly lightweight canvas, ~300 nodes)
 * - Cursor warps nearby dots like liquid silk & weaves glowing geometric accent threads
 * - Clicking anywhere sends a physical concentric shockwave ripple across the field
 * - Fully synced with all 10 Dark & Light themes + prefers-reduced-motion safe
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
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    let w = window.innerWidth;
    let h = window.innerHeight;
    let dpr = Math.min(1.5, window.devicePixelRatio || 1);
    let spacing = w < 768 ? 64 : 52;
    let cols = 0;
    let rows = 0;

    // Smooth lerped pointer state
    let targetX = -9999;
    let targetY = -9999;
    let mx = -9999;
    let my = -9999;
    let pointerActive = false;

    const ripples: Ripple[] = [];
    let time = 0;
    let last = performance.now();
    let rafId = 0;

    const resize = () => {
      w = window.innerWidth;
      h = window.innerHeight;
      dpr = Math.min(1.5, window.devicePixelRatio || 1);
      spacing = w < 768 ? 64 : 52;
      cols = Math.ceil(w / spacing) + 2;
      rows = Math.ceil(h / spacing) + 2;
      canvas.width = Math.floor(w * dpr);
      canvas.height = Math.floor(h * dpr);
      canvas.style.width = `${w}px`;
      canvas.style.height = `${h}px`;
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    };
    resize();

    const onMove = (e: PointerEvent) => {
      targetX = e.clientX;
      targetY = e.clientY;
      if (!pointerActive) {
        mx = targetX;
        my = targetY;
        pointerActive = true;
      }
    };

    const onLeave = () => {
      pointerActive = false;
      targetX = -9999;
      targetY = -9999;
    };

    const onDown = (e: PointerEvent) => {
      ripples.push({ x: e.clientX, y: e.clientY, radius: 10, alpha: 0.9 });
      if (ripples.length > 4) ripples.shift();
    };

    const draw = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;
      if (!reduced) time += dt * 1.15;

      // Damped cursor smoothing
      if (pointerActive) {
        const k = 1 - Math.exp(-12 * dt);
        mx += (targetX - mx) * k;
        my += (targetY - my) * k;
      } else {
        mx = -9999;
        my = -9999;
      }

      // Advance click shockwaves
      for (let r = ripples.length - 1; r >= 0; r--) {
        const rp = ripples[r];
        rp.radius += 340 * dt;
        rp.alpha -= 0.78 * dt;
        if (rp.alpha <= 0.01) ripples.splice(r, 1);
      }

      ctx.clearRect(0, 0, w, h);

      // Soft cursor aura halo directly on canvas (super fast!)
      if (pointerActive) {
        const aura = ctx.createRadialGradient(mx, my, 4, mx, my, 210);
        aura.addColorStop(0, `rgba(${rgb}, ${isLight ? 0.16 : 0.18})`);
        aura.addColorStop(0.55, `rgba(${rgb}, ${isLight ? 0.05 : 0.06})`);
        aura.addColorStop(1, `rgba(${rgb}, 0)`);
        ctx.fillStyle = aura;
        ctx.beginPath();
        ctx.arc(mx, my, 210, 0, Math.PI * 2);
        ctx.fill();
      }

      // Store energized nodes near cursor to weave lattice lines
      const litNodes: { x: number; y: number; energy: number }[] = [];
      const offsetX = (w - (cols - 1) * spacing) / 2;
      const offsetY = (h - (rows - 1) * spacing) / 2;
      const influence = w < 768 ? 130 : 195;

      for (let gy = 0; gy < rows; gy++) {
        for (let gx = 0; gx < cols; gx++) {
          const baseX = offsetX + gx * spacing;
          const baseY = offsetY + gy * spacing;

          // Organic breathing sine terrain wave
          const wave =
            Math.sin(gx * 0.42 + time) * Math.cos(gy * 0.36 - time * 0.75) * 6.5;
          let px = baseX;
          let py = baseY + wave;
          let energy = 0;

          // Cursor magnetic liquid displacement
          const dx = baseX - mx;
          const dy = baseY - my;
          const dist = Math.hypot(dx, dy);
          if (pointerActive && dist < influence && dist > 0.5) {
            const pull = Math.pow(1 - dist / influence, 2);
            const push = pull * 26;
            px += (dx / dist) * push;
            py += (dy / dist) * push;
            energy = Math.max(energy, pull);
          }

          // Click shockwave ring physical displacement
          for (let r = 0; r < ripples.length; r++) {
            const rp = ripples[r];
            const rdx = baseX - rp.x;
            const rdy = baseY - rp.y;
            const rd = Math.hypot(rdx, rdy);
            const band = Math.abs(rd - rp.radius);
            if (band < 48 && rd > 1) {
              const waveAmp = (1 - band / 48) * rp.alpha;
              px += (rdx / rd) * waveAmp * 18;
              py += (rdy / rd) * waveAmp * 18;
              energy = Math.max(energy, waveAmp);
            }
          }

          // Render dot
          const baseAlpha = isLight ? 0.16 : 0.17;
          const dotAlpha = Math.min(0.95, baseAlpha + energy * 0.78);
          const radius = 1.2 + (wave > 0 ? wave * 0.08 : 0) + energy * 2.4;

          ctx.beginPath();
          ctx.arc(px, py, radius, 0, Math.PI * 2);
          ctx.fillStyle = `rgba(${rgb}, ${dotAlpha.toFixed(3)})`;
          ctx.fill();

          if (energy > 0.22) {
            litNodes.push({ x: px, y: py, energy });
          }
        }
      }

      // Draw crisp glowing geometric lattice threads between energized nodes
      ctx.lineWidth = 0.9;
      for (let i = 0; i < litNodes.length; i++) {
        const a = litNodes[i];
        for (let j = i + 1; j < litNodes.length; j++) {
          const b = litNodes[j];
          const d = Math.hypot(a.x - b.x, a.y - b.y);
          if (d < spacing * 1.65) {
            const alpha = Math.min(0.45, ((a.energy + b.energy) * 0.5) * (1 - d / (spacing * 1.65)) * 0.95);
            ctx.beginPath();
            ctx.moveTo(a.x, a.y);
            ctx.lineTo(b.x, b.y);
            ctx.strokeStyle = `rgba(${rgb}, ${alpha.toFixed(3)})`;
            ctx.stroke();
          }
        }
      }

      // Render concentric click shockwave rings
      for (let r = 0; r < ripples.length; r++) {
        const rp = ripples[r];
        ctx.beginPath();
        ctx.arc(rp.x, rp.y, rp.radius, 0, Math.PI * 2);
        ctx.strokeStyle = `rgba(${rgb}, ${(rp.alpha * 0.55).toFixed(3)})`;
        ctx.lineWidth = 1.6;
        ctx.stroke();
      }

      if (!reduced) {
        rafId = window.requestAnimationFrame(draw);
      }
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
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden transition-colors duration-500"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      {/* Subtle static corner aurora pools for depth without blur repaint cost */}
      <div
        className="absolute -left-[16%] -top-[18%] h-[620px] w-[620px] rounded-full opacity-85"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 65%)' }}
      />
      <div
        className="absolute -right-[14%] bottom-[-14%] h-[620px] w-[620px] rounded-full opacity-75"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 66%)' }}
      />

      {/* Interactive Magnetic Dot-Wave & Shockwave Canvas */}
      <canvas ref={canvasRef} className="absolute inset-0 h-full w-full" />

      {/* Subtle soft edge vignette for crisp foreground contrast */}
      <div
        className="absolute inset-0"
        style={{
          background:
            theme.mode === 'light'
              ? 'radial-gradient(ellipse 90% 85% at 50% 45%, transparent 55%, rgba(0,0,0,0.06) 100%)'
              : 'radial-gradient(ellipse 90% 85% at 50% 45%, transparent 45%, rgba(0,0,0,0.48) 100%)',
        }}
      />
    </div>
  );
}
OPX_EOF

echo "2/3 Running strict TypeScript audit + Production Build check..."
npx tsc --noEmit
npm run build

echo "3/3 Build clean & safe for demo publish! Starting dev server on port 5173..."
npm run dev
