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
