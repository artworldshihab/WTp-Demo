import { useEffect, useRef } from 'react';

function damp(current: number, target: number, lambda: number, dt: number): number {
  return current + (target - current) * (1 - Math.exp(-lambda * dt));
}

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
    let rx = tx;
    let ry = ty;
    let visible = false;
    let hovering = false;
    let pressed = false;
    let scaleCur = 1;
    let last = performance.now();
    let rafId = 0;

    const tick = (now: number) => {
      const dt = Math.min(0.05, Math.max(0.001, (now - last) / 1000));
      last = now;

      rx = damp(rx, tx, 18, dt);
      ry = damp(ry, ty, 18, dt);
      const targetScale = pressed ? 0.78 : hovering ? 1.42 : 1;
      scaleCur = damp(scaleCur, targetScale, 20, dt);

      dot.style.transform = `translate3d(${tx - 3.5}px, ${ty - 3.5}px, 0) scale(${pressed ? 0.7 : 1})`;
      ring.style.transform = `translate3d(${rx - 15}px, ${ry - 15}px, 0) scale(${scaleCur.toFixed(3)})`;
      ring.style.borderColor = hovering ? 'var(--accent)' : 'color-mix(in srgb, var(--accent) 55%, var(--muted))';

      const done =
        Math.abs(tx - rx) < 0.2 &&
        Math.abs(ty - ry) < 0.2 &&
        Math.abs(targetScale - scaleCur) < 0.005;

      if (!done) {
        rafId = window.requestAnimationFrame(tick);
      } else {
        rafId = 0;
      }
    };

    const kick = () => {
      if (!rafId) {
        last = performance.now();
        rafId = window.requestAnimationFrame(tick);
      }
    };

    const onMove = (e: PointerEvent) => {
      tx = e.clientX;
      ty = e.clientY;
      if (!visible) {
        visible = true;
        dot.style.opacity = '1';
        ring.style.opacity = '1';
      }
      const target = e.target as HTMLElement | null;
      hovering = Boolean(target?.closest('button, a, input, select, textarea, [role="button"]'));
      kick();
    };

    const onDown = (e: PointerEvent) => {
      pressed = true;
      ripple.style.left = `${e.clientX}px`;
      ripple.style.top = `${e.clientY}px`;
      ripple.classList.remove('cursor-ripple-active');
      void ripple.offsetWidth;
      ripple.classList.add('cursor-ripple-active');
      kick();
    };
    const onUp = () => { pressed = false; kick(); };
    const onLeave = () => {
      visible = false;
      dot.style.opacity = '0';
      ring.style.opacity = '0';
    };

    window.addEventListener('pointermove', onMove, { passive: true });
    window.addEventListener('pointerdown', onDown, { passive: true });
    window.addEventListener('pointerup', onUp, { passive: true });
    document.addEventListener('mouseleave', onLeave);

    return () => {
      window.removeEventListener('pointermove', onMove);
      window.removeEventListener('pointerdown', onDown);
      window.removeEventListener('pointerup', onUp);
      document.removeEventListener('mouseleave', onLeave);
      if (rafId) window.cancelAnimationFrame(rafId);
    };
  }, []);

  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-[100] hidden lg:block">
      <div
        ref={dotRef}
        className="fixed left-0 top-0 h-[7px] w-[7px] rounded-full opacity-0 will-change-transform"
        style={{ backgroundColor: 'var(--accent)', transition: 'opacity 0.18s ease' }}
      />
      <div
        ref={ringRef}
        className="fixed left-0 top-0 h-[30px] w-[30px] rounded-full border-[1.5px] opacity-0 will-change-transform"
        style={{ transition: 'opacity 0.18s ease, border-color 0.18s ease' }}
      />
      <div ref={rippleRef} className="cursor-ripple" />
    </div>
  );
}
