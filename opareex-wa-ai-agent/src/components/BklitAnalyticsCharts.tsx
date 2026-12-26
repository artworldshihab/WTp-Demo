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

/**
 * Bklit UI-inspired animated Area Chart + Radial Ring built with motion/react + SVG.
 */
export function BklitAnalyticsCharts({ confirmRate = 78 }: { confirmRate?: number }) {
  const [hoverIdx, setHoverIdx] = useState<number>(AREA_SERIES.length - 1);

  const W = 520;
  const H = 180;
  const PAD = 24;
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

  const r = 48;
  const circ = 2 * Math.PI * r;
  const clamped = Math.min(100, Math.max(0, confirmRate));

  return (
    <div className="mt-6 grid gap-5 lg:grid-cols-12">
      {/* Animated Gradient Area Chart */}
      <div className="glass-card gpu-layer rounded-2xl p-5 lg:col-span-8">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div>
            <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
              Bklit-Style Live Area Chart
            </p>
            <h3 className="text-base font-extrabold" style={{ color: 'var(--text)' }}>
              Weekly Revenue &amp; AI Reply Trend
            </h3>
          </div>
          <div className="rounded-xl border px-3 py-1.5 text-right text-xs" style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}>
            <span className="font-mono font-bold" style={{ color: 'var(--accent)' }}>
              {active.day}: ৳{active.revenue.toLocaleString('en-US')}
            </span>
            <p className="text-[10px]" style={{ color: 'var(--subtle)' }}>
              {active.aiReplies} AI replies
            </p>
          </div>
        </div>

        <svg viewBox={`0 0 ${W} ${H}`} className="mt-4 h-48 w-full overflow-visible">
          <defs>
            <linearGradient id="bklitAreaGrad" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%" stopColor="var(--accent)" stopOpacity="0.38" />
              <stop offset="100%" stopColor="var(--accent)" stopOpacity="0" />
            </linearGradient>
          </defs>

          {/* Subtle horizontal gridlines */}
          {[0.25, 0.5, 0.75, 1].map((g) => (
            <line
              key={g}
              x1={PAD}
              x2={W - PAD}
              y1={H - PAD - g * (H - PAD * 2)}
              y2={H - PAD - g * (H - PAD * 2)}
              stroke="var(--border)"
              strokeDasharray="4 4"
            />
          ))}

          {/* Crosshair guide */}
          <line
            x1={active.x}
            x2={active.x}
            y1={PAD}
            y2={H - PAD}
            stroke="var(--accent)"
            strokeOpacity="0.45"
            strokeDasharray="3 3"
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
            strokeWidth="2.8"
            strokeLinecap="round"
            initial={{ pathLength: 0 }}
            animate={{ pathLength: 1 }}
            transition={{ duration: 1.1, ease: [0.16, 1, 0.3, 1] }}
          />

          {points.map((p, idx) => (
            <g
              key={p.day}
              onMouseEnter={() => setHoverIdx(idx)}
              onClick={() => setHoverIdx(idx)}
              className="cursor-pointer"
            >
              <circle cx={p.x} cy={p.y} r="14" fill="transparent" />
              <circle
                cx={p.x}
                cy={p.y}
                r={hoverIdx === idx ? 5.5 : 3.5}
                fill={hoverIdx === idx ? 'var(--accent)' : 'var(--bg)'}
                stroke="var(--accent)"
                strokeWidth="2"
              />
              <text
                x={p.x}
                y={H - 5}
                textAnchor="middle"
                fontSize="10"
                fill="var(--subtle)"
                fontWeight="700"
              >
                {p.day}
              </text>
            </g>
          ))}
        </svg>
      </div>

      {/* Animated Radial Gauge */}
      <div className="glass-card gpu-layer flex flex-col items-center justify-center rounded-2xl p-5 text-center lg:col-span-4">
        <p className="text-[11px] font-bold uppercase tracking-widest" style={{ color: 'var(--accent)' }}>
          Confirmation Efficiency
        </p>
        <div className="relative mt-3 flex h-36 w-36 items-center justify-center">
          <svg viewBox="0 0 120 120" className="h-full w-full -rotate-90">
            <circle cx="60" cy="60" r={r} fill="none" stroke="var(--border)" strokeWidth="10" />
            <motion.circle
              cx="60"
              cy="60"
              r={r}
              fill="none"
              stroke="var(--accent)"
              strokeWidth="10"
              strokeLinecap="round"
              strokeDasharray={circ}
              initial={{ strokeDashoffset: circ }}
              animate={{ strokeDashoffset: circ * (1 - clamped / 100) }}
              transition={{ duration: 1.15, ease: [0.16, 1, 0.3, 1] }}
            />
          </svg>
          <div className="absolute text-center">
            <p className="text-3xl font-extrabold tabular-nums" style={{ color: 'var(--text)' }}>
              {clamped}%
            </p>
            <p className="text-[10px]" style={{ color: 'var(--subtle)' }}>Auto-Booked</p>
          </div>
        </div>
        <p className="mt-2 text-xs" style={{ color: 'var(--muted)' }}>
          Driven by 24/7 AI slot buttons &amp; bKash reminders.
        </p>
      </div>
    </div>
  );
}
