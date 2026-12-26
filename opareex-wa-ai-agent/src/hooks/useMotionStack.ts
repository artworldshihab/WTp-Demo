import { useEffect } from 'react';
import Lenis from 'lenis';
import gsap from 'gsap';
import { ScrollTrigger } from 'gsap/ScrollTrigger';

gsap.registerPlugin(ScrollTrigger);

/**
 * Lightweight, conflict-free 120fps motion stack:
 * - Lenis smooth wheel scrolling (skipped on touch phones for native 120Hz feel!)
 * - Crisp single-owner GSAP fade-up for [data-gsap-card]
 * - Zero SplitType DOM char spam on tab switches!
 */
export function useMotionStack(activeTab: string) {
  useEffect(() => {
    const isTouch = window.matchMedia('(pointer: coarse)').matches;
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (isTouch || reduced) return;

    const lenis = new Lenis({
      lerp: 0.14,
      smoothWheel: true,
    });

    lenis.on('scroll', ScrollTrigger.update);
    const tick = (time: number) => lenis.raf(time * 1000);
    gsap.ticker.add(tick);

    return () => {
      gsap.ticker.remove(tick);
      lenis.destroy();
    };
  }, []);

  useEffect(() => {
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (reduced) return;

    const ctx = gsap.context(() => {
      const cards = gsap.utils.toArray<HTMLElement>('[data-gsap-card]');
      if (cards.length > 0) {
        gsap.fromTo(
          cards,
          { y: 12, opacity: 0 },
          {
            y: 0,
            opacity: 1,
            duration: 0.38,
            stagger: 0.035,
            ease: 'power3.out',
            clearProps: 'transform',
            scrollTrigger: {
              trigger: cards[0],
              start: 'top 95%',
              once: true,
            },
          }
        );
      }
    });

    return () => ctx.revert();
  }, [activeTab]);
}
