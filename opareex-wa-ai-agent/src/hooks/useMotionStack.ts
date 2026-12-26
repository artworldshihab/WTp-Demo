import { useEffect } from 'react';
import Lenis from 'lenis';
import gsap from 'gsap';
import { ScrollTrigger } from 'gsap/ScrollTrigger';
import SplitType from 'split-type';
import { animate, stagger } from 'animejs';

gsap.registerPlugin(ScrollTrigger);

/**
 * Unified 120fps motion stack:
 * - Lenis momentum smooth scrolling synced to GSAP ticker (single rAF loop!)
 * - GSAP + ScrollTrigger hardware-accelerated reveals
 * - SplitType headline reveal (uses safe 'words' mode for Bengali/Arabic/CJK!)
 * - Anime.js staggered micro-chip entrance
 */
export function useMotionStack(activeTab: string) {
  // 1) Global Lenis synced to GSAP ticker (single rAF loop — 120Hz crisp!)
  useEffect(() => {
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (reduced) return;

    const lenis = new Lenis({
      duration: 1.05,
      easing: (t: number) => Math.min(1, 1.001 - Math.pow(2, -10 * t)),
      smoothWheel: true,
      touchMultiplier: 1.15,
    });

    lenis.on('scroll', ScrollTrigger.update);

    const tickerFn = (time: number) => {
      lenis.raf(time * 1000);
    };
    gsap.ticker.add(tickerFn);
    gsap.ticker.lagSmoothing(0);

    return () => {
      gsap.ticker.remove(tickerFn);
      lenis.destroy();
    };
  }, []);

  // 2) Per-tab GSAP ScrollTrigger + SplitType + Anime.js choreography
  useEffect(() => {
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (reduced) return;

    const splitInstances: SplitType[] = [];
    const ctx = gsap.context(() => {
      // GSAP ScrollTrigger hardware-accelerated reveals
      const cards = gsap.utils.toArray<HTMLElement>('[data-gsap-card], [data-reveal]');
      cards.forEach((el, idx) => {
        gsap.fromTo(
          el,
          { y: 18, opacity: 0 },
          {
            y: 0,
            opacity: 1,
            duration: 0.58,
            delay: Math.min(idx % 6, 5) * 0.04,
            ease: 'expo.out',
            clearProps: 'transform',
            scrollTrigger: {
              trigger: el,
              start: 'top 92%',
              once: true,
            },
          }
        );
      });

      // SplitType headline reveal (safe word splitting preserves Bengali/Arabic shaping!)
      const titles = document.querySelectorAll<HTMLElement>('[data-split-title]');
      titles.forEach((heading) => {
        const text = heading.textContent || '';
        const hasComplexScript = /[\u0980-\u09FF\u0900-\u097F\u0600-\u06FF\u4E00-\u9FFF\u3040-\u30FF]/.test(text);
        try {
          const split = new SplitType(heading, {
            types: hasComplexScript ? 'words' : 'words,chars',
          });
          splitInstances.push(split);
          const targets = hasComplexScript ? split.words : split.chars;
          if (targets && targets.length > 0) {
            gsap.from(targets, {
              y: 16,
              opacity: 0,
              duration: 0.6,
              stagger: hasComplexScript ? 0.035 : 0.012,
              ease: 'expo.out',
              clearProps: 'transform,opacity',
            });
          }
        } catch {
          // Graceful fallback if text node is complex
        }
      });
    });

    // Anime.js staggered chip/pill wave
    try {
      const chips = document.querySelectorAll('[data-anime-chip]');
      if (chips.length > 0) {
        animate(chips, {
          translateY: [10, 0],
          opacity: [0, 1],
          duration: 560,
          delay: stagger(45),
          ease: 'outExpo',
        });
      }
    } catch {
      // Safe fallback
    }

    ScrollTrigger.refresh();

    return () => {
      ctx.revert();
      splitInstances.forEach((s) => {
        try { s.revert(); } catch { /* ignore */ }
      });
    };
  }, [activeTab]);
}
