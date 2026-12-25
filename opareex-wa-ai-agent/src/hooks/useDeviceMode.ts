import { useEffect } from 'react';

/**
 * Automatically detects phone/tablet viewport & touch input.
 * Sets data-device="mobile" | "desktop" and data-touch="true" | "false" on <html>
 * so dedicated mobile styles switch live without affecting desktop layout at all.
 */
export function useDeviceMode() {
  useEffect(() => {
    const mq = window.matchMedia('(max-width: 1023px)');
    const touchMq = window.matchMedia('(pointer: coarse)');

    const apply = () => {
      document.documentElement.dataset.device = mq.matches ? 'mobile' : 'desktop';
      document.documentElement.dataset.touch = touchMq.matches ? 'true' : 'false';
    };

    apply();
    mq.addEventListener('change', apply);
    touchMq.addEventListener('change', apply);

    return () => {
      mq.removeEventListener('change', apply);
      touchMq.removeEventListener('change', apply);
    };
  }, []);
}
