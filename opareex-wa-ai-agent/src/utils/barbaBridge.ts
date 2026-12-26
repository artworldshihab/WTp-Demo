import barba from '@barba/core';

/**
 * Barba.js bridge for static/multi-page shells.
 * Inside this React SPA, Motion <AnimatePresence> performs refresh-free view
 * transitions safely without conflicting with React's Virtual DOM.
 */
export function initBarbaForStaticShell(): boolean {
  const wrapper = document.querySelector('[data-barba="wrapper"]');
  if (!wrapper) return false;
  try {
    barba.init({
      transitions: [
        {
          name: 'opx-fade-slide',
          leave(data) {
            data.current.container.style.transition =
              'opacity 0.25s cubic-bezier(0.16, 1, 0.3, 1), transform 0.25s cubic-bezier(0.16, 1, 0.3, 1)';
            data.current.container.style.opacity = '0';
            data.current.container.style.transform = 'translate3d(0, -10px, 0)';
            return new Promise((resolve) => window.setTimeout(resolve, 260));
          },
          enter(data) {
            data.next.container.style.opacity = '0';
            data.next.container.style.transform = 'translate3d(0, 12px, 0)';
            window.requestAnimationFrame(() => {
              data.next.container.style.transition =
                'opacity 0.35s cubic-bezier(0.16, 1, 0.3, 1), transform 0.35s cubic-bezier(0.16, 1, 0.3, 1)';
              data.next.container.style.opacity = '1';
              data.next.container.style.transform = 'translate3d(0, 0, 0)';
            });
          },
        },
      ],
    });
    return true;
  } catch {
    return false;
  }
}

export { barba };
