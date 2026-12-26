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
