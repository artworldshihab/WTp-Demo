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
