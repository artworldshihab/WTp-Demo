import { useEffect, useRef } from 'react';
import { useTheme } from '../data/themes';

interface Ripple {
  x: number;
  y: number;
  radius: number;
  alpha: number;
}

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
    let spacing = w < 768 ? 60 : 48;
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
      dpr = Math.min(1.5, window.devicePixelRatio || 1);
      spacing = w < 768 ? 60 : 48;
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
      pointerActive = true;
    };
    const onLeave = () => {
      pointerActive = false;
    };
    const onDown = (e: PointerEvent) => {
      ripples.push({ x: e.clientX, y: e.clientY, radius: 10, alpha: 0.95 });
      if (ripples.length > 4) ripples.shift();
    };

    const draw = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;
      if (!reduced) time += dt * 1.25;

      // Auto gentle travelling focal glow even when mouse is idle!
      if (!pointerActive) {
        targetX = w * (0.5 + Math.sin(time * 0.35) * 0.28);
        targetY = h * (0.45 + Math.cos(time * 0.28) * 0.22);
      }

      const k = 1 - Math.exp(-9.5 * dt);
      mx += (targetX - mx) * k;
      my += (targetY - my) * k;

      for (let r = ripples.length - 1; r >= 0; r--) {
        const rp = ripples[r];
        rp.radius += 360 * dt;
        rp.alpha -= 0.72 * dt;
        if (rp.alpha <= 0.01) ripples.splice(r, 1);
      }

      ctx.clearRect(0, 0, w, h);

      // Luminous smooth focal spotlight
      const aura = ctx.createRadialGradient(mx, my, 8, mx, my, w < 768 ? 190 : 280);
      aura.addColorStop(0, `rgba(${rgb}, ${isLight ? 0.22 : 0.26})`);
      aura.addColorStop(0.5, `rgba(${rgb}, ${isLight ? 0.07 : 0.08})`);
      aura.addColorStop(1, `rgba(${rgb}, 0)`);
      ctx.fillStyle = aura;
      ctx.beginPath();
      ctx.arc(mx, my, w < 768 ? 190 : 280, 0, Math.PI * 2);
      ctx.fill();

      const litNodes: { x: number; y: number; energy: number }[] = [];
      const offsetX = (w - (cols - 1) * spacing) / 2;
      const offsetY = (h - (rows - 1) * spacing) / 2;
      const influence = w < 768 ? 150 : 230;

      for (let gy = 0; gy < rows; gy++) {
        for (let gx = 0; gx < cols; gx++) {
          const baseX = offsetX + gx * spacing;
          const baseY = offsetY + gy * spacing;

          const wave = Math.sin(gx * 0.45 + time) * Math.cos(gy * 0.38 - time * 0.7) * 7.5;
          let px = baseX;
          let py = baseY + wave;
          let energy = 0;

          const dx = baseX - mx;
          const dy = baseY - my;
          const dist = Math.hypot(dx, dy);
          if (dist < influence && dist > 0.5) {
            const pull = Math.pow(1 - dist / influence, 1.85);
            const push = pull * (pointerActive ? 28 : 16);
            px += (dx / dist) * push;
            py += (dy / dist) * push;
            energy = Math.max(energy, pull);
          }

          for (let r = 0; r < ripples.length; r++) {
            const rp = ripples[r];
            const rdx = baseX - rp.x;
            const rdy = baseY - rp.y;
            const rd = Math.hypot(rdx, rdy);
            const band = Math.abs(rd - rp.radius);
            if (band < 52 && rd > 1) {
              const amp = (1 - band / 52) * rp.alpha;
              px += (rdx / rd) * amp * 20;
              py += (rdy / rd) * amp * 20;
              energy = Math.max(energy, amp);
            }
          }

          const baseAlpha = isLight ? 0.16 : 0.19;
          const alpha = Math.min(0.95, baseAlpha + energy * 0.8);
          const radius = 1.25 + (wave > 0 ? wave * 0.08 : 0) + energy * 2.6;

          ctx.beginPath();
          ctx.arc(px, py, radius, 0, Math.PI * 2);
          ctx.fillStyle = `rgba(${rgb}, ${alpha.toFixed(3)})`;
          ctx.fill();

          if (energy > 0.2) litNodes.push({ x: px, y: py, energy });
        }
      }

      ctx.lineWidth = 1;
      for (let i = 0; i < litNodes.length; i++) {
        const a = litNodes[i];
        for (let j = i + 1; j < litNodes.length; j++) {
          const b = litNodes[j];
          const d = Math.hypot(a.x - b.x, a.y - b.y);
          if (d < spacing * 1.72) {
            const alpha = Math.min(0.55, ((a.energy + b.energy) * 0.5) * (1 - d / (spacing * 1.72)) * 1.05);
            ctx.beginPath();
            ctx.moveTo(a.x, a.y);
            ctx.lineTo(b.x, b.y);
            ctx.strokeStyle = `rgba(${rgb}, ${alpha.toFixed(3)})`;
            ctx.stroke();
          }
        }
      }

      for (let r = 0; r < ripples.length; r++) {
        const rp = ripples[r];
        ctx.beginPath();
        ctx.arc(rp.x, rp.y, rp.radius, 0, Math.PI * 2);
        ctx.strokeStyle = `rgba(${rgb}, ${(rp.alpha * 0.65).toFixed(3)})`;
        ctx.lineWidth = 1.8;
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
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden transition-colors duration-500"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      <div className="aurora-curtain-1 absolute -left-[22%] -top-[30%] h-[85%] w-[85%] rounded-full" />
      <div className="aurora-curtain-2 absolute -right-[22%] bottom-[-25%] h-[80%] w-[80%] rounded-full" />
      <canvas ref={canvasRef} className="absolute inset-0 h-full w-full" />
      <div
        className="absolute inset-0"
        style={{
          background:
            theme.mode === 'light'
              ? 'radial-gradient(ellipse 90% 85% at 50% 45%, transparent 55%, rgba(0,0,0,0.06) 100%)'
              : 'radial-gradient(ellipse 90% 85% at 50% 45%, transparent 45%, rgba(0,0,0,0.44) 100%)',
        }}
      />
    </div>
  );
}
