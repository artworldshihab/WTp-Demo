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
