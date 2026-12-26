set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/6 Fixing clipped green active dot in BrandLogo.tsx..."
cat << 'OPX_EOF' > src/components/BrandLogo.tsx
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
OPX_EOF

echo "2/6 Rebuilding ReportsView.tsx & BklitAnalyticsCharts.tsx (full-width, animated counters, true 2-color split)..."
cat << 'OPX_EOF' > src/components/BklitAnalyticsCharts.tsx
import { useState } from 'react';
import { motion } from 'motion/react';

const AREA_SERIES = [
  { day: 'Sat', revenue: 11200, aiReplies: 180 },
  { day: 'Sun', revenue: 14800, aiReplies: 235 },
  { day: 'Mon', revenue: 13400, aiReplies: 210 },
  { day: 'Tue', revenue: 19600, aiReplies: 310 },
  { day: 'Wed', revenue: 17900, aiReplies: 280 },
  { day: 'Thu', revenue: 24500, aiReplies: 390 },
  { day: 'Fri', revenue: 28200, aiReplies: 445 },
];

export function BklitAnalyticsCharts({ confirmRate = 71 }: { confirmRate?: number }) {
  const [hoverIdx, setHoverIdx] = useState<number>(AREA_SERIES.length - 1);

  const W = 620;
  const H = 200;
  const PAD = 26;
  const maxVal = 32000;

  const points = AREA_SERIES.map((d, i) => {
    const x = PAD + (i / (AREA_SERIES.length - 1)) * (W - PAD * 2);
    const y = H - PAD - (d.revenue / maxVal) * (H - PAD * 2);
    return { ...d, x, y };
  });

  const linePath = points
    .map((p, i) => {
      if (i === 0) return `M ${p.x} ${p.y}`;
      const prev = points[i - 1];
      const cx = (prev.x + p.x) / 2;
      return `C ${cx} ${prev.y}, ${cx} ${p.y}, ${p.x} ${p.y}`;
    })
    .join(' ');

  const areaPath = `${linePath} L ${points[points.length - 1].x} ${H - PAD} L ${points[0].x} ${H - PAD} Z`;
  const active = points[hoverIdx] ?? points[0];

  const r = 52;
  const circ = 2 * Math.PI * r;
  const clamped = Math.min(100, Math.max(0, confirmRate));

  return (
    <div className="mt-6 grid gap-5 lg:grid-cols-12">
      {/* Full Spacious Area Chart */}
      <motion.div
        initial={{ opacity: 0, y: 16 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.5, ease: [0.16, 1, 0.3, 1] }}
        className="glass-card glass-card-hover gpu-layer rounded-2xl p-5 sm:p-6 lg:col-span-8"
      >
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
              Live Area Analytics
            </p>
            <h3 className="mt-0.5 text-lg font-extrabold" style={{ color: 'var(--text)' }}>
              Weekly Revenue &amp; AI Reply Trend
            </h3>
          </div>
          <motion.div
            key={active.day}
            initial={{ opacity: 0, y: -4 }}
            animate={{ opacity: 1, y: 0 }}
            className="rounded-xl border px-3.5 py-2 text-right text-xs"
            style={{
              borderColor: 'color-mix(in srgb, var(--accent) 45%, transparent)',
              backgroundColor: 'color-mix(in srgb, var(--accent) 8%, var(--surface))',
            }}
          >
            <span className="font-mono text-sm font-extrabold" style={{ color: 'var(--accent)' }}>
              {active.day}: ৳{active.revenue.toLocaleString('en-US')}
            </span>
            <p className="text-[10.5px]" style={{ color: 'var(--muted)' }}>
              {active.aiReplies} automated replies
            </p>
          </motion.div>
        </div>

        <svg viewBox={`0 0 ${W} ${H}`} className="mt-4 h-52 w-full overflow-visible sm:h-56">
          <defs>
            <linearGradient id="bklitAreaGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stopColor="var(--accent)" stopOpacity="0.4" />
              <stop offset="100%" stopColor="var(--accent)" stopOpacity="0.01" />
            </linearGradient>
            <filter id="bklitGlow" x="-20%" y="-20%" width="140%" height="140%">
              <feGaussianBlur stdDeviation="3" result="blur" />
              <feMerge>
                <feMergeNode in="blur" />
                <feMergeNode in="SourceGraphic" />
              </feMerge>
            </filter>
          </defs>

          {[0.25, 0.5, 0.75, 1].map((g) => (
            <line
              key={g}
              x1={PAD}
              x2={W - PAD}
              y1={H - PAD - g * (H - PAD * 2)}
              y2={H - PAD - g * (H - PAD * 2)}
              stroke="var(--border)"
              strokeDasharray="4 5"
            />
          ))}

          <motion.line
            x1={active.x}
            x2={active.x}
            y1={PAD}
            y2={H - PAD}
            stroke="var(--accent)"
            strokeOpacity="0.55"
            strokeDasharray="3 4"
            animate={{ x1: active.x, x2: active.x }}
            transition={{ type: 'spring', stiffness: 260, damping: 26 }}
          />

          <motion.path
            d={areaPath}
            fill="url(#bklitAreaGrad)"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ duration: 0.9, ease: [0.16, 1, 0.3, 1] }}
          />
          <motion.path
            d={linePath}
            fill="none"
            stroke="var(--accent)"
            strokeWidth="3"
            strokeLinecap="round"
            filter="url(#bklitGlow)"
            initial={{ pathLength: 0 }}
            animate={{ pathLength: 1 }}
            transition={{ duration: 1.25, ease: [0.16, 1, 0.3, 1] }}
          />

          {points.map((p, idx) => {
            const isActive = hoverIdx === idx;
            return (
              <g
                key={p.day}
                onMouseEnter={() => setHoverIdx(idx)}
                onClick={() => setHoverIdx(idx)}
                className="cursor-pointer"
              >
                <circle cx={p.x} cy={p.y} r="18" fill="transparent" />
                {isActive && (
                  <motion.circle
                    cx={p.x}
                    cy={p.y}
                    r="11"
                    fill="var(--accent)"
                    fillOpacity="0.22"
                    animate={{ r: [9, 15, 9], fillOpacity: [0.3, 0.08, 0.3] }}
                    transition={{ duration: 2, repeat: Infinity, ease: 'easeInOut' }}
                  />
                )}
                <circle
                  cx={p.x}
                  cy={p.y}
                  r={isActive ? 5.5 : 3.8}
                  fill={isActive ? 'var(--accent)' : 'var(--bg)'}
                  stroke="var(--accent)"
                  strokeWidth="2.2"
                />
                <text
                  x={p.x}
                  y={H - 4}
                  textAnchor="middle"
                  fontSize="11"
                  fill={isActive ? 'var(--accent)' : 'var(--subtle)'}
                  fontWeight={isActive ? '800' : '600'}
                >
                  {p.day}
                </text>
              </g>
            );
          })}
        </svg>
      </motion.div>

      {/* Spacious Animated Radial Gauge */}
      <motion.div
        initial={{ opacity: 0, y: 16 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.55, delay: 0.08, ease: [0.16, 1, 0.3, 1] }}
        className="glass-card glass-card-hover gpu-layer flex flex-col items-center justify-center rounded-2xl p-6 text-center lg:col-span-4"
      >
        <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
          Confirmation Efficiency
        </p>
        <div className="relative mt-4 flex h-40 w-40 items-center justify-center">
          <svg viewBox="0 0 132 132" className="h-full w-full -rotate-90">
            <circle cx="66" cy="66" r={r} fill="none" stroke="var(--border)" strokeWidth="11" />
            <motion.circle
              cx="66"
              cy="66"
              r={r}
              fill="none"
              stroke="var(--accent)"
              strokeWidth="11"
              strokeLinecap="round"
              strokeDasharray={circ}
              initial={{ strokeDashoffset: circ }}
              animate={{ strokeDashoffset: circ * (1 - clamped / 100) }}
              transition={{ duration: 1.25, ease: [0.16, 1, 0.3, 1] }}
              style={{ filter: 'drop-shadow(0 0 10px color-mix(in srgb, var(--accent) 55%, transparent))' }}
            />
          </svg>
          <div className="absolute text-center">
            <motion.p
              initial={{ scale: 0.7, opacity: 0 }}
              animate={{ scale: 1, opacity: 1 }}
              transition={{ duration: 0.5, delay: 0.25 }}
              className="text-4xl font-extrabold tabular-nums"
              style={{ color: 'var(--text)' }}
            >
              {clamped}%
            </motion.p>
            <p className="text-[10.5px] font-semibold" style={{ color: 'var(--subtle)' }}>
              Auto-Booked
            </p>
          </div>
        </div>
        <p className="mt-3 max-w-[210px] text-xs leading-relaxed" style={{ color: 'var(--muted)' }}>
          Driven by 24/7 AI slot buttons &amp; automated bKash reminders.
        </p>
      </motion.div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/ReportsView.tsx
import { useEffect, useMemo, useState } from 'react';
import { motion } from 'motion/react';
import { Banknote, CalendarCheck, RefreshCcw, Star } from 'lucide-react';
import type { Booking, Conversation, OrderItem, QueuedMessage } from '../types';
import { formatBDT } from '../data/seed';
import { useLanguage } from '../data/i18n';
import { BklitAnalyticsCharts } from './BklitAnalyticsCharts';

interface ReportsViewProps {
  bookings: Booking[];
  orders: OrderItem[];
  queuedMessages: QueuedMessage[];
  conversations: Conversation[];
  followUpsSent: number;
}

function CountUpNumber({ value, prefix = '' }: { value: number; prefix?: string }) {
  const [display, setDisplay] = useState(0);
  useEffect(() => {
    const start = performance.now();
    const duration = 850;
    let raf = 0;
    const tick = (now: number) => {
      const p = Math.min(1, (now - start) / duration);
      const eased = 1 - Math.pow(1 - p, 3);
      setDisplay(Math.round(value * eased));
      if (p < 1) raf = requestAnimationFrame(tick);
    };
    raf = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(raf);
  }, [value]);

  return (
    <span className="tabular-nums">
      {prefix}
      {display.toLocaleString('en-US')}
    </span>
  );
}

export function ReportsView({
  bookings,
  orders,
  queuedMessages,
  conversations,
  followUpsSent,
}: ReportsViewProps) {
  const { t } = useLanguage();

  const data = useMemo(() => {
    const bookingRevenue = bookings
      .filter((b) => b.status !== 'Cancelled' && b.status !== 'No-show')
      .reduce((s, b) => s + b.price, 0);
    const orderRevenue = orders.reduce((s, o) => s + o.totalAmount, 0);
    const reviewsSent = queuedMessages.filter(
      (m) => m.type === 'review_request' && m.status === 'Sent'
    ).length;

    const statusCounts = [
      { label: 'Confirmed', count: bookings.filter((b) => b.status === 'Confirmed').length, color: 'var(--accent)' },
      { label: 'Done', count: bookings.filter((b) => b.status === 'Done').length, color: 'var(--text)' },
      { label: 'Pending', count: bookings.filter((b) => b.status === 'Pending').length, color: 'var(--secondary)' },
      { label: 'No-show', count: bookings.filter((b) => b.status === 'No-show').length, color: '#fb7185' },
      { label: 'Cancelled', count: bookings.filter((b) => b.status === 'Cancelled').length, color: 'var(--subtle)' },
    ];
    const maxStatus = Math.max(1, ...statusCounts.map((s) => s.count));

    const langCounts = {
      bn: conversations.filter((c) => c.language === 'bn').length,
      banglish: conversations.filter((c) => c.language === 'banglish').length,
      en: conversations.filter((c) => c.language === 'en').length,
    };

    const aiHandled = conversations.filter((c) => c.mode === 'ai').length;
    const totalConv = Math.max(1, conversations.length);
    const aiPct = Math.round((aiHandled / totalConv) * 100);
    const confirmRate = Math.round(
      (bookings.filter((b) => b.status === 'Confirmed' || b.status === 'Done').length /
        Math.max(1, bookings.length)) *
        100
    );

    return {
      totalRevenue: bookingRevenue + orderRevenue,
      bookingRevenue,
      orderRevenue,
      reviewsSent,
      statusCounts,
      maxStatus,
      langCounts,
      aiPct,
      humanPct: 100 - aiPct,
      confirmRate,
    };
  }, [bookings, orders, queuedMessages, conversations]);

  const kpis = [
    { icon: CalendarCheck, label: 'Total Bookings Tracked', value: bookings.length, prefix: '', sub: `${data.confirmRate}% confirmed / done` },
    { icon: Banknote, label: 'Tracked Revenue', value: data.totalRevenue, prefix: '৳', sub: `Bookings ${formatBDT(data.bookingRevenue)} + Orders ${formatBDT(data.orderRevenue)}` },
    { icon: Star, label: 'Google Review Requests Sent', value: data.reviewsSent, prefix: '', sub: 'Post-service automated' },
    { icon: RefreshCcw, label: 'Automated Follow-ups Sent', value: followUpsSent, prefix: '', sub: 'Reminders & dues' },
  ];

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <motion.div
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.4, ease: [0.16, 1, 0.3, 1] }}
      >
        <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
          Analytics &amp; Automation ROI
        </p>
        <h1 className="mt-1 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
          {t.reportsHeading}
        </h1>
      </motion.div>

      {/* 4 Animated Count-Up KPI Cards */}
      <div className="mt-6 grid grid-cols-2 gap-3.5 lg:grid-cols-4">
        {kpis.map((k, idx) => {
          const Icon = k.icon;
          return (
            <motion.div
              key={k.label}
              initial={{ opacity: 0, y: 16 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.45, delay: idx * 0.06, ease: [0.16, 1, 0.3, 1] }}
              className="glass-card glass-card-hover rounded-2xl p-5"
            >
              <div className="flex h-9 w-9 items-center justify-center rounded-xl border" style={{ borderColor: 'color-mix(in srgb, var(--accent) 35%, transparent)', backgroundColor: 'color-mix(in srgb, var(--accent) 12%, transparent)', color: 'var(--accent)' }}>
                <Icon className="h-4.5 w-4.5" />
              </div>
              <p className="mt-3 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
                <CountUpNumber value={k.value} prefix={k.prefix} />
              </p>
              <p className="mt-1 text-xs font-semibold" style={{ color: 'var(--muted)' }}>{k.label}</p>
              <p className="mt-0.5 text-[10.5px]" style={{ color: 'var(--subtle)' }}>{k.sub}</p>
            </motion.div>
          );
        })}
      </div>

      {/* FULL-WIDTH Bklit Charts Row (FIXED: no longer squeezed into half column!) */}
      <BklitAnalyticsCharts confirmRate={data.confirmRate} />

      {/* Clean Balanced 2-Column Bottom Analytics Row */}
      <div className="mt-6 grid gap-5 lg:grid-cols-2">
        {/* Bookings by Status — distinct colors + smooth motion fill */}
        <motion.div
          initial={{ opacity: 0, y: 16 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.5, delay: 0.14, ease: [0.16, 1, 0.3, 1] }}
          className="glass-card glass-card-hover rounded-2xl p-5 sm:p-6"
        >
          <h2 className="text-base font-extrabold" style={{ color: 'var(--text)' }}>
            Bookings by Status
          </h2>
          <div className="mt-5 space-y-4">
            {data.statusCounts.map((s, idx) => {
              const pct = (s.count / data.maxStatus) * 100;
              return (
                <div key={s.label}>
                  <div className="mb-1.5 flex items-center justify-between text-xs">
                    <span className="inline-flex items-center gap-2 font-semibold" style={{ color: 'var(--muted)' }}>
                      <span className="h-2 w-2 rounded-full" style={{ backgroundColor: s.color }} />
                      {s.label}
                    </span>
                    <span className="font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
                      {s.count}
                    </span>
                  </div>
                  <div className="h-2.5 overflow-hidden rounded-full" style={{ backgroundColor: 'color-mix(in srgb, var(--text) 9%, transparent)' }}>
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: `${Math.max(s.count > 0 ? 6 : 0, pct)}%` }}
                      transition={{ duration: 0.85, delay: 0.18 + idx * 0.07, ease: [0.16, 1, 0.3, 1] }}
                      className="h-full rounded-full"
                      style={{ backgroundColor: s.color }}
                    />
                  </div>
                </div>
              );
            })}
          </div>
        </motion.div>

        {/* Right Stack: TRUE 2-Color AI vs Human Split + Language Cards */}
        <div className="space-y-5">
          <motion.div
            initial={{ opacity: 0, y: 16 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.5, delay: 0.18, ease: [0.16, 1, 0.3, 1] }}
            className="glass-card glass-card-hover rounded-2xl p-5 sm:p-6"
          >
            <h2 className="text-base font-extrabold" style={{ color: 'var(--text)' }}>
              AI vs Human Handoff Split
            </h2>
            <div className="mt-4 flex h-4 overflow-hidden rounded-full" style={{ backgroundColor: 'color-mix(in srgb, var(--text) 10%, transparent)' }}>
              <motion.div
                initial={{ width: 0 }}
                animate={{ width: `${data.aiPct}%` }}
                transition={{ duration: 0.9, delay: 0.2, ease: [0.16, 1, 0.3, 1] }}
                className="h-full"
                style={{ backgroundColor: 'var(--accent)' }}
              />
              <motion.div
                initial={{ width: 0 }}
                animate={{ width: `${data.humanPct}%` }}
                transition={{ duration: 0.9, delay: 0.32, ease: [0.16, 1, 0.3, 1] }}
                className="h-full"
                style={{ backgroundColor: 'var(--secondary)' }}
              />
            </div>
            <div className="mt-3 flex flex-wrap justify-between gap-2 text-xs font-bold">
              <span className="inline-flex items-center gap-1.5" style={{ color: 'var(--accent)' }}>
                <span className="h-2.5 w-2.5 rounded-full" style={{ backgroundColor: 'var(--accent)' }} />
                AI Automated: {data.aiPct}%
              </span>
              <span className="inline-flex items-center gap-1.5" style={{ color: 'var(--secondary)' }}>
                <span className="h-2.5 w-2.5 rounded-full" style={{ backgroundColor: 'var(--secondary)' }} />
                Human Handoff: {data.humanPct}%
              </span>
            </div>
          </motion.div>

          <motion.div
            initial={{ opacity: 0, y: 16 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.5, delay: 0.24, ease: [0.16, 1, 0.3, 1] }}
            className="glass-card glass-card-hover rounded-2xl p-5 sm:p-6"
          >
            <h2 className="text-base font-extrabold" style={{ color: 'var(--text)' }}>
              Customer Language Auto-Detection
            </h2>
            <div className="mt-4 grid grid-cols-3 gap-3 text-center">
              {[
                { label: 'Banglish', val: data.langCounts.banglish, color: 'var(--accent)' },
                { label: 'বাংলা', val: data.langCounts.bn, color: 'var(--text)' },
                { label: 'English', val: data.langCounts.en, color: 'var(--secondary)' },
              ].map((l) => (
                <div
                  key={l.label}
                  className="rounded-xl border p-3.5 transition-transform duration-200 hover:-translate-y-1"
                  style={{ borderColor: 'var(--border)', backgroundColor: 'color-mix(in srgb, var(--text) 4%, transparent)' }}
                >
                  <p className="text-2xl font-extrabold" style={{ color: 'var(--text)' }}>
                    <CountUpNumber value={l.val} />
                  </p>
                  <p className="mt-0.5 font-bn text-xs font-bold" style={{ color: l.color }}>
                    {l.label}
                  </p>
                </div>
              ))}
            </div>
          </motion.div>
        </div>
      </div>
    </div>
  );
}
OPX_EOF

echo "3/6 Upgrading LuxuryBackground.tsx (richer volumetric glow + travelling wave + brighter cursor lattice)..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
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
OPX_EOF

echo "4/6 Upgrading LandingView.tsx (Bento Grid, ParticleButton, 3-Step Flow, Command Palette & OPX-T90X showcase)..."
cat << 'OPX_EOF' > src/components/LandingView.tsx
import { useState } from 'react';
import { motion } from 'motion/react';
import {
  ArrowRight,
  Bot,
  CalendarCheck,
  Check,
  CheckCheck,
  ChevronDown,
  Command,
  CreditCard,
  Dumbbell,
  ExternalLink,
  GraduationCap,
  Inbox,
  MessageCircle,
  Printer,
  RefreshCcw,
  Scissors,
  ShieldCheck,
  ShoppingBag,
  Sparkles,
  Stethoscope,
  UserCheck,
  Utensils,
  Zap,
} from 'lucide-react';
import type { ViewTab } from '../types';
import { FAQ_ITEMS } from '../data/seed';
import { useLanguage } from '../data/i18n';
import { BrandLogo } from './BrandLogo';
import { LottieAiOrb } from './LottieAiOrb';
import { SmartImage } from './SmartImage';
import { ParticleButton } from './KokonutActions';

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onFreeDemo: () => void;
}

const CAPABILITY_PILLS = [
  { val: '24/7', label: 'Instant AI Replies' },
  { val: '12', label: 'Auto Languages' },
  { val: '100K+', label: 'Client Ledger Ready' },
  { val: '0', label: 'Double Bookings' },
  { val: 'OPX-T90X', label: 'Thermal POS Built-in' },
];

const STEPS = [
  {
    no: '01',
    title: 'Connect Services & Any AI Key',
    desc: 'Paste Gemini, OpenAI, Claude, Groq or OpenRouter key — auto-detected in 1 second with your prices & hours.',
  },
  {
    no: '02',
    title: 'AI Replies, Books & Takes Orders',
    desc: 'Customers chat in Bangla, Banglish or English, tap free slots, get bKash/Nagad links, and print thermal receipts.',
  },
  {
    no: '03',
    title: 'Reminders, Hisab & Zero Missed Taka',
    desc: 'Auto confirm, 1-day & 2-hour alerts, due follow-ups, Google review links, and live reconciled Cashbook.',
  },
];

const FEATURES = [
  { icon: Bot, title: '24/7 AI Replies', desc: 'WhatsApp, Instagram DM & Website chat in Bangla, Banglish & English.', wide: true },
  { icon: CalendarCheck, title: 'Zero Double Booking', desc: 'Real-time slot buttons tied to services, staff & hours.', wide: false },
  { icon: ShoppingBag, title: 'Order Read-back', desc: 'Variant, qty, address read-back + numbered orders.', wide: false },
  { icon: CreditCard, title: 'bKash / Nagad Links', desc: 'Instant advance payment links to stop fake bookings.', wide: false },
  { icon: RefreshCcw, title: 'Smart Reminders', desc: 'Confirm, 1-day, 2-hour, dues & Google review links.', wide: false },
  { icon: Inbox, title: 'Unified CRM + 100K Hisab', desc: 'Chats, bookings, orders, dues & Cashbook reconciled to ৳0 missing.', wide: true },
  { icon: UserCheck, title: 'Safe Human Handoff', desc: 'Complaints & medical queries escalate automatically with summary.', wide: false },
  { icon: Sparkles, title: 'Voice & Photo Ready', desc: 'Flags voice notes & bKash screenshots for quick verification.', wide: false },
];

const INDUSTRIES = [
  { icon: Scissors, name: 'Salon & Parlour', note: 'Bridal slots, staff & bKash advance' },
  { icon: Stethoscope, name: 'Dental & Clinic', note: 'Serials, reminders & doctor handoff' },
  { icon: GraduationCap, name: 'Coaching Center', note: 'Batch inquiry, fee dues & notices' },
  { icon: Utensils, name: 'Restaurant & Cafe', note: 'QR table menu & WhatsApp orders' },
  { icon: ShoppingBag, name: 'Online Shop', note: 'Size/variant orders & payment links' },
  { icon: Dumbbell, name: 'Gym & Fitness', note: 'Trial bookings & renewal reminders' },
];

export function LandingView({ onNavigate, onFreeDemo }: LandingViewProps) {
  const { t } = useLanguage();
  const [openFaq, setOpenFaq] = useState<number | null>(0);
  const [demoStep, setDemoStep] = useState<number>(3);

  const openPalette = () => {
    window.dispatchEvent(new KeyboardEvent('keydown', { key: 'k', ctrlKey: true }));
  };

  return (
    <div className="relative overflow-x-clip">
      {/* HERO */}
      <section className="relative mx-auto max-w-7xl px-4 pb-12 pt-8 sm:px-6 sm:pt-12 lg:pb-20 lg:pt-14">
        <div className="grid items-center gap-10 lg:grid-cols-12 lg:gap-12">
          <div className="lg:col-span-7">
            <motion.div
              initial={{ opacity: 0, y: 12 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.45 }}
              className="inline-flex max-w-full items-center gap-2 rounded-full border px-3.5 py-1.5 text-[11px] font-bold sm:text-xs"
              style={{
                borderColor: 'color-mix(in srgb, var(--accent) 45%, transparent)',
                backgroundColor: 'color-mix(in srgb, var(--accent) 10%, var(--surface))',
                color: 'var(--accent)',
              }}
            >
              <LottieAiOrb size={20} />
              <span className="truncate">{t.heroBadge}</span>
            </motion.div>

            <h1
              data-split-title
              className="gpu-layer mt-5 text-[2rem] font-extrabold leading-[1.07] tracking-tight sm:text-5xl lg:text-[3.75rem]"
              style={{ color: 'var(--text)' }}
            >
              {t.heroTitleStart}{' '}
              <span className="text-aurora">{t.heroTitleHighlight}</span>
            </h1>

            <p className="mt-4 max-w-2xl text-sm leading-relaxed sm:mt-5 sm:text-lg" style={{ color: 'var(--muted)' }}>
              {t.heroDesc}
            </p>

            <div className="mt-7 flex flex-col gap-3 sm:mt-8 sm:flex-row sm:flex-wrap sm:items-center">
              <ParticleButton
                onClick={onFreeDemo}
                className="group inline-flex w-full items-center justify-center gap-2 rounded-2xl px-7 py-3.5 text-sm font-extrabold sm:w-auto"
              >
                <Zap className="h-4 w-4" />
                {t.ctaDemo}
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
              </ParticleButton>

              <button
                onClick={() => onNavigate('dashboard')}
                className="btn-glass-pro inline-flex w-full items-center justify-center gap-2 rounded-2xl px-6 py-3.5 text-sm font-semibold sm:w-auto"
              >
                {t.ctaDashboard}
              </button>

              <button
                onClick={openPalette}
                className="hidden items-center gap-1.5 rounded-xl border px-3 py-2 text-xs font-semibold transition hover:border-[#C7FF2E] sm:inline-flex"
                style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}
              >
                <Command className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
                Ctrl + K
              </button>
            </div>

            {/* Honest Capability Showcase Strip */}
            <div className="mt-8 grid grid-cols-2 gap-2.5 sm:grid-cols-3 lg:grid-cols-5">
              {CAPABILITY_PILLS.map((p) => (
                <div
                  key={p.label}
                  data-anime-chip
                  className="glass-card rounded-xl px-3 py-2.5 text-center transition-transform duration-200 hover:-translate-y-0.5"
                >
                  <p className="text-sm font-extrabold" style={{ color: 'var(--accent)' }}>{p.val}</p>
                  <p className="mt-0.5 text-[10px] font-medium" style={{ color: 'var(--subtle)' }}>{p.label}</p>
                </div>
              ))}
            </div>
          </div>

          {/* Floating Interactive WhatsApp Phone Preview */}
          <div className="relative mx-auto w-full max-w-[365px] lg:col-span-5 lg:max-w-none">
            <div className="animate-spin-slow pointer-events-none absolute left-1/2 top-1/2 hidden h-[400px] w-[400px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-dashed border-[#C7FF2E]/28 sm:block" />
            <div className="animate-spin-slower pointer-events-none absolute left-1/2 top-1/2 hidden h-[465px] w-[465px] -translate-x-1/2 -translate-y-1/2 rounded-full border border-[#C9D0D6]/16 sm:block" />

            <div className="animate-float-slow relative z-10 mx-auto w-full max-w-[360px] overflow-hidden rounded-[2rem] border border-[#C9D0D6]/28 bg-[#0A0A0A]/75 p-1.5 shadow-[0_32px_90px_-20px_rgba(0,0,0,0.92),0_0_55px_-18px_rgba(199,255,46,0.3)] backdrop-blur-xl">
              <div className="relative overflow-hidden rounded-[1.65rem] border border-[#C9D0D6]/15 bg-[#0A0A0A]/92">
                <div className="animate-scanline pointer-events-none absolute inset-x-0 top-0 z-20 h-20 bg-gradient-to-b from-transparent via-[#C7FF2E]/14 to-transparent" />

                <div className="flex items-center justify-between border-b border-[#C9D0D6]/15 bg-[#F7F7F1]/[0.05] px-4 py-3">
                  <div className="flex items-center gap-2.5">
                    <BrandLogo compact showWordmark={false} />
                    <div>
                      <div className="flex items-center gap-1">
                        <p className="text-xs font-bold" style={{ color: 'var(--text)' }}>Sparkle Studio AI</p>
                        <ShieldCheck className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
                      </div>
                      <p className="text-[10px]" style={{ color: 'var(--muted)' }}>24/7 • Replies in 2 sec</p>
                    </div>
                  </div>
                  <MessageCircle className="h-4 w-4" style={{ color: 'var(--muted)' }} />
                </div>

                <div className="wa-wallpaper flex min-h-[265px] flex-col justify-end gap-2.5 p-3.5 text-[12px]">
                  <div className="max-w-[88%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-2 text-[#F7F7F1]">
                    <p>Apu party makeup er price koto? Ajke slot ache?</p>
                    <div className="mt-1 flex justify-end gap-1 text-[9px] opacity-80">
                      <span>02:14 PM</span>
                      <CheckCheck className="h-3 w-3" style={{ color: 'var(--accent)' }} />
                    </div>
                  </div>

                  {demoStep >= 1 && (
                    <motion.div
                      initial={{ opacity: 0, y: 8 }}
                      animate={{ opacity: 1, y: 0 }}
                      className="max-w-[92%] self-start rounded-2xl rounded-tl-sm border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.08] px-3 py-2"
                      style={{ color: 'var(--text)' }}
                    >
                      <p>
                        Party Makeup <strong style={{ color: 'var(--accent)' }}>৳3,500</strong> (60 min). Free slots:
                      </p>
                      <div className="mt-2 flex flex-wrap gap-1.5">
                        <button onClick={() => setDemoStep(2)} className="rounded-lg border px-2.5 py-1 text-[11px] font-bold" style={{ borderColor: 'var(--accent)', color: 'var(--accent)' }}>
                          Today • 04:00 PM
                        </button>
                        <button onClick={() => setDemoStep(2)} className="btn-glass-pro rounded-lg px-2.5 py-1 text-[11px] font-semibold">
                          Today • 06:00 PM
                        </button>
                      </div>
                    </motion.div>
                  )}

                  {demoStep >= 2 && (
                    <motion.div
                      initial={{ opacity: 0, y: 8 }}
                      animate={{ opacity: 1, y: 0 }}
                      className="max-w-[78%] self-end rounded-2xl rounded-tr-sm border border-[#C7FF2E]/30 bg-[#1B2410] px-3 py-1.5 text-[#F7F7F1]"
                    >
                      Today • 04:00 PM book korun
                    </motion.div>
                  )}

                  {demoStep >= 3 && (
                    <motion.div
                      initial={{ opacity: 0, y: 8 }}
                      animate={{ opacity: 1, y: 0 }}
                      className="max-w-[94%] self-start rounded-2xl rounded-tl-sm border p-3"
                      style={{
                        borderColor: 'var(--accent)',
                        backgroundColor: 'color-mix(in srgb, var(--accent) 12%, var(--surface))',
                        color: 'var(--text)',
                      }}
                    >
                      <p>
                        Booking confirm ✅ Party Makeup, Today 04:00 PM. Advance{' '}
                        <strong style={{ color: 'var(--accent)' }}>৳1,000</strong> link:
                      </p>
                      <p className="mt-1 break-all font-mono text-[11px] font-bold underline" style={{ color: 'var(--accent)' }}>
                        opareex.pay/sparkle/bk-408
                      </p>
                    </motion.div>
                  )}
                </div>

                <div className="flex items-center justify-between border-t px-3 py-2 text-[11px]" style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}>
                  <span>Interactive preview</span>
                  <button
                    onClick={() => setDemoStep((s) => (s >= 3 ? 1 : s + 1))}
                    className="btn-liquid rounded-lg px-2.5 py-1 text-[10px] font-extrabold"
                  >
                    {demoStep >= 3 ? 'Replay' : 'Next →'}
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* 3-STEP HOW IT WORKS */}
      <section className="cv-auto mx-auto max-w-7xl px-4 pb-12 sm:px-6">
        <div className="grid gap-4 md:grid-cols-3">
          {STEPS.map((step) => (
            <div key={step.no} data-gsap-card className="glass-card glass-card-hover rounded-2xl p-5 sm:p-6">
              <span className="font-mono text-2xl font-black" style={{ color: 'var(--accent)' }}>
                {step.no}
              </span>
              <h3 className="mt-2 text-base font-extrabold" style={{ color: 'var(--text)' }}>{step.title}</h3>
              <p className="mt-1.5 text-sm leading-relaxed" style={{ color: 'var(--muted)' }}>{step.desc}</p>
            </div>
          ))}
        </div>
      </section>

      {/* BENTO FEATURES */}
      <section className="cv-auto relative border-y py-14 sm:py-16" style={{ borderColor: 'var(--border)' }}>
        <div className="mx-auto max-w-7xl px-4 sm:px-6">
          <div data-reveal className="flex flex-wrap items-end justify-between gap-4">
            <div className="max-w-2xl">
              <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
                {t.featuresLabel}
              </p>
              <h2 className="mt-2 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
                {t.featuresHeading}
              </h2>
            </div>
            <button
              onClick={() => onNavigate('orders')}
              className="btn-glass-pro inline-flex items-center gap-1.5 rounded-xl px-4 py-2 text-xs font-bold"
            >
              <Printer className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
              Try OPX-T90X POS Printer
            </button>
          </div>

          <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {FEATURES.map((f) => {
              const Icon = f.icon;
              return (
                <div
                  key={f.title}
                  data-gsap-card
                  className={`glass-card glass-card-hover group rounded-2xl p-5 ${f.wide ? 'sm:col-span-2' : ''}`}
                >
                  <div
                    className="flex h-10 w-10 items-center justify-center rounded-xl border transition-transform duration-300 group-hover:scale-110 group-hover:rotate-6"
                    style={{
                      borderColor: 'color-mix(in srgb, var(--accent) 40%, transparent)',
                      backgroundColor: 'color-mix(in srgb, var(--accent) 12%, transparent)',
                      color: 'var(--accent)',
                    }}
                  >
                    <Icon className="h-5 w-5" />
                  </div>
                  <h3 className="mt-3.5 text-base font-extrabold" style={{ color: 'var(--text)' }}>{f.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed" style={{ color: 'var(--muted)' }}>{f.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      {/* INDUSTRIES */}
      <section className="cv-auto mx-auto max-w-7xl px-4 py-14 sm:px-6">
        <div data-reveal className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
          <div>
            <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--muted)' }}>
              {t.industriesLabel}
            </p>
            <h2 className="mt-2 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
              {t.industriesHeading}
            </h2>
          </div>
          <button
            onClick={() => onNavigate('website')}
            className="w-fit text-sm font-bold hover:underline"
            style={{ color: 'var(--accent)' }}
          >
            Preview Booking Page &amp; QR →
          </button>
        </div>

        <div className="mt-7 grid gap-3.5 sm:grid-cols-2 lg:grid-cols-3">
          {INDUSTRIES.map((ind) => {
            const Icon = ind.icon;
            return (
              <div key={ind.name} data-gsap-card className="glass-card glass-card-hover group flex items-center gap-4 rounded-2xl p-4 sm:p-5">
                <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl border transition-transform duration-300 group-hover:scale-110" style={{ borderColor: 'var(--border)', color: 'var(--accent)', backgroundColor: 'color-mix(in srgb, var(--accent) 10%, transparent)' }}>
                  <Icon className="h-5 w-5" />
                </div>
                <div className="min-w-0">
                  <h3 className="truncate font-extrabold" style={{ color: 'var(--text)' }}>{ind.name}</h3>
                  <p className="text-xs" style={{ color: 'var(--subtle)' }}>{ind.note}</p>
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* PRICING */}
      <section className="cv-auto border-y py-14 sm:py-16" style={{ borderColor: 'var(--border)' }}>
        <div className="mx-auto max-w-7xl px-4 sm:px-6">
          <div data-reveal className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
              {t.pricingLabel}
            </p>
            <h2 className="mt-2 text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
              {t.pricingHeading}
            </h2>
            <p className="mt-2 text-sm" style={{ color: 'var(--muted)' }}>{t.pricingSub}</p>
          </div>

          <div className="mx-auto mt-9 grid max-w-4xl gap-5 md:grid-cols-2 md:gap-6">
            <div data-gsap-card className="holo-border">
              <div className="holo-inner flex h-full flex-col p-6 sm:p-7">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <span className="rounded-full px-3 py-1 text-[11px] font-extrabold uppercase" style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
                    Bangladesh Plan
                  </span>
                  <span className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>50% advance to start</span>
                </div>
                <div className="mt-5">
                  <div className="flex flex-wrap items-baseline gap-2">
                    <span className="text-3xl font-extrabold sm:text-4xl" style={{ color: 'var(--text)' }}>৳9,999</span>
                    <span className="text-sm" style={{ color: 'var(--subtle)' }}>one-time setup</span>
                  </div>
                  <p className="mt-1.5 text-lg font-extrabold" style={{ color: 'var(--accent)' }}>
                    + ৳1,499 <span className="text-sm font-medium" style={{ color: 'var(--muted)' }}>/ month</span>
                  </p>
                </div>
                <ul className="mt-5 flex-1 space-y-2.5 text-sm" style={{ color: 'var(--muted)' }}>
                  {[
                    'Done-for-you setup with services, staff & hours',
                    'Bangla, Banglish & English + 12 full languages',
                    'Booking, Orders, 100K Hisab Ledger & QR Menu',
                    'bKash / Nagad links + OPX-T90X Thermal POS',
                    'Auto-detect ANY AI provider key',
                  ].map((x) => (
                    <li key={x} className="flex items-start gap-2.5">
                      <Check className="mt-0.5 h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
                      <span>{x}</span>
                    </li>
                  ))}
                </ul>
                <button onClick={onFreeDemo} className="btn-liquid mt-6 w-full rounded-xl py-3.5 text-sm font-extrabold">
                  {t.ctaDemo}
                </button>
              </div>
            </div>

            <div data-gsap-card className="glass-card glass-card-hover flex flex-col rounded-2xl p-6 sm:p-7">
              <span className="w-fit rounded-full border px-3 py-1 text-[11px] font-bold uppercase" style={{ borderColor: 'var(--border)', color: 'var(--text)' }}>
                Global Plan
              </span>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-3xl font-extrabold sm:text-4xl" style={{ color: 'var(--text)' }}>$29</span>
                  <span className="text-sm" style={{ color: 'var(--subtle)' }}>/ month</span>
                </div>
                <p className="mt-1.5 text-sm" style={{ color: 'var(--muted)' }}>
                  For international salons, clinics &amp; e-commerce stores
                </p>
              </div>
              <ul className="mt-5 flex-1 space-y-2.5 text-sm" style={{ color: 'var(--muted)' }}>
                {[
                  'WhatsApp, Instagram DM & Website AI replies',
                  'Appointment scheduling with conflict protection',
                  'Order read-back & payment link workflow',
                  'CRM, tags, notes & escalation rules',
                  '5,000 AI replies/month per business',
                ].map((x) => (
                  <li key={x} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0" style={{ color: 'var(--accent)' }} />
                    <span>{x}</span>
                  </li>
                ))}
              </ul>
              <button onClick={onFreeDemo} className="btn-glass-pro mt-6 w-full rounded-xl py-3.5 text-sm font-bold">
                {t.ctaDemo}
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ */}
      <section className="cv-auto mx-auto max-w-4xl px-4 py-14 sm:px-6">
        <h2 data-reveal className="text-center text-2xl font-extrabold sm:text-3xl" style={{ color: 'var(--text)' }}>
          {t.faqHeading}
        </h2>
        <div className="mt-7 space-y-3">
          {FAQ_ITEMS.map((item, idx) => {
            const open = openFaq === idx;
            return (
              <div key={item.q} className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(open ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-4 py-4 text-left sm:px-5"
                >
                  <span className="text-sm font-semibold sm:text-base" style={{ color: 'var(--text)' }}>{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 transition-transform duration-300 ${open ? 'rotate-180' : ''}`}
                    style={{ color: open ? 'var(--accent)' : 'var(--subtle)' }}
                  />
                </button>
                {open && (
                  <motion.div
                    initial={{ opacity: 0, height: 0 }}
                    animate={{ opacity: 1, height: 'auto' }}
                    transition={{ duration: 0.28, ease: [0.16, 1, 0.3, 1] }}
                    className="overflow-hidden border-t px-4 pb-4 pt-3 text-sm leading-relaxed sm:px-5"
                    style={{ borderColor: 'var(--border)', color: 'var(--muted)' }}
                  >
                    {item.a}
                  </motion.div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      {/* FOOTER */}
      <footer className="border-t backdrop-blur-xl" style={{ borderColor: 'var(--border)', backgroundColor: 'color-mix(in srgb, var(--bg) 72%, transparent)' }}>
        <div className="mx-auto max-w-2xl px-4 pt-8">
          <SmartImage
            src="/opx-showcase.svg"
            alt="Opareex 120fps Motion Engine Showcase"
            width={640}
            height={200}
            className="mx-auto w-full rounded-2xl opacity-95 shadow-lg"
          />
        </div>
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-4 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div className="flex items-center gap-3">
            <BrandLogo compact showWordmark={false} />
            <div>
              <p className="text-sm font-bold" style={{ color: 'var(--text)' }}>Opareex WhatsApp AI Agent</p>
              <p className="text-xs" style={{ color: 'var(--subtle)' }}>{t.footerNote}</p>
            </div>
          </div>
          <div className="flex flex-wrap items-center justify-center gap-4 text-xs" style={{ color: 'var(--muted)' }}>
            <a href="https://opareex.vercel.app" target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-bold hover:underline" style={{ color: 'var(--accent)' }}>
              opareex.vercel.app <ExternalLink className="h-3.5 w-3.5" />
            </a>
            <span>•</span>
            <span>© {new Date().getFullYear()} Opareex</span>
          </div>
        </div>
      </footer>
    </div>
  );
}
OPX_EOF

echo "5/6 Polishing liquid page transition sweep inside src/App.tsx..."
python3 - << 'PY_EOF'
with open("src/App.tsx", "r", encoding="utf-8") as f:
    code = f.read()

old_motion = """                initial={{ opacity: 0, y: 12 }}
                animate={{ opacity: 1, y: 0 }}
                exit={{ opacity: 0, y: -8 }}
                transition={{ duration: 0.28, ease: [0.16, 1, 0.3, 1] }}"""

new_motion = """                initial={{ opacity: 0, y: 18, scale: 0.986 }}
                animate={{ opacity: 1, y: 0, scale: 1 }}
                exit={{ opacity: 0, y: -12, scale: 1.006 }}
                transition={{ duration: 0.34, ease: [0.16, 1, 0.3, 1] }}"""

if old_motion in code:
    code = code.replace(old_motion, new_motion, 1)
    with open("src/App.tsx", "w", encoding="utf-8") as f:
        f.write(code)
print("App.tsx liquid transition upgraded.")
PY_EOF

echo "6/6 Verifying TypeScript + Production Vite Build..."
npx tsc --noEmit
npm run build

echo "ALL FIXED, ANIMATED & BUILT CLEANLY!"
echo "Push live to Vercel:"
echo "  cd /workspaces/WTp-Demo && git add . && git commit -m 'fix reports layout, logo dot, split bar + upgrade landing & magnetic bg' && git push"
