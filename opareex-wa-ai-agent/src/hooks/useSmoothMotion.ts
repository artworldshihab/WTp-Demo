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
