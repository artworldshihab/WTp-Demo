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
