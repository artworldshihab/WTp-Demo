import { useLanguage } from '../data/i18n';

interface BrandLogoProps {
  compact?: boolean;
  showWordmark?: boolean;
}

export function BrandLogo({ compact = false, showWordmark = true }: BrandLogoProps) {
  const { t } = useLanguage();
  return (
    <div className="logo-root inline-flex items-center gap-2.5 select-none">
      {/* Outer wrapper has NO overflow:hidden so the live status dot is NEVER clipped */}
      <div className="relative shrink-0">
        <div className={`logo-ring ${compact ? 'h-9 w-9 rounded-[11px]' : 'h-10 w-10 rounded-[13px]'}`}>
          <div
            className={`relative flex h-full w-full items-center justify-center overflow-hidden ${
              compact ? 'rounded-[9px]' : 'rounded-[11px]'
            }`}
            style={{ backgroundColor: 'var(--surface-solid)' }}
          >
            <div
              className="logo-aura pointer-events-none absolute inset-0"
              style={{ background: 'radial-gradient(circle at 50% 45%, var(--orb-1) 0%, transparent 78%)' }}
            />
            <svg viewBox="0 0 36 36" className={`relative z-10 ${compact ? 'h-5 w-5' : 'h-6 w-6'}`} fill="none">
              <circle
                cx="18"
                cy="18"
                r="14"
                stroke="var(--accent)"
                strokeOpacity="0.55"
                strokeWidth="1.2"
                strokeDasharray="4 4"
                className="logo-orbit"
                style={{ transformOrigin: '18px 18px' }}
              />
              <path
                d="M18 6.5C11.65 6.5 6.5 11.42 6.5 17.5C6.5 19.62 7.13 21.6 8.22 23.28L6.8 29L12.78 27.62C14.36 28.39 16.13 28.82 18 28.82C24.35 28.82 29.5 23.9 29.5 17.82C29.5 11.74 24.35 6.5 18 6.5Z"
                stroke="var(--text)"
                strokeWidth="1.7"
                strokeLinejoin="round"
                fill="var(--orb-1)"
              />
              <path
                d="M18 11.2L19.55 15.85L24.2 17.4L19.55 18.95L18 23.6L16.45 18.95L11.8 17.4L16.45 15.85L18 11.2Z"
                fill="var(--accent)"
                className="logo-spark"
                style={{ transformOrigin: '18px 17.4px' }}
              />
              <circle cx="24.2" cy="11.2" r="1.4" fill="var(--text)" className="logo-node" />
            </svg>
          </div>
        </div>

        {/* Unclipped live status dot */}
        <span className="pointer-events-none absolute -right-1 -top-1 z-30 flex h-3 w-3 items-center justify-center">
          <span
            className="live-ping absolute inline-flex h-full w-full rounded-full"
            style={{ backgroundColor: 'var(--accent)' }}
          />
          <span
            className="relative inline-flex h-2.5 w-2.5 rounded-full border-2"
            style={{ backgroundColor: 'var(--accent)', borderColor: 'var(--bg)' }}
          />
        </span>
      </div>

      {showWordmark && (
        <div className="min-w-0">
          <div className="flex items-center gap-1.5">
            <span className="text-aurora-fast truncate text-[15px] font-extrabold leading-tight tracking-tight">
              Opareex
            </span>
            <span
              className="rounded-md px-1.5 py-0.5 text-[9px] font-extrabold uppercase tracking-wider"
              style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}
            >
              AI
            </span>
          </div>
          <p className="mt-0.5 truncate text-[10.5px] font-medium leading-normal" style={{ color: 'var(--subtle)' }}>
            {t.brandSub}
          </p>
        </div>
      )}
    </div>
  );
}
