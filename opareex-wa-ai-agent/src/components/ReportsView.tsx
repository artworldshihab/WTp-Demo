import { useMemo } from 'react';
import { Banknote, CalendarCheck, RefreshCcw, Star } from 'lucide-react';
import type { Booking, Conversation, OrderItem, QueuedMessage } from '../types';
import { formatBDT } from '../data/seed';
import { BklitAnalyticsCharts } from './BklitAnalyticsCharts';
import { useLanguage } from '../data/i18n';

interface ReportsViewProps {
  bookings: Booking[];
  orders: OrderItem[];
  queuedMessages: QueuedMessage[];
  conversations: Conversation[];
  followUpsSent: number;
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
      { label: 'Confirmed', count: bookings.filter((b) => b.status === 'Confirmed').length, color: 'bg-[#C7FF2E]' },
      { label: 'Done', count: bookings.filter((b) => b.status === 'Done').length, color: 'bg-[#C9D0D6]' },
      { label: 'Pending', count: bookings.filter((b) => b.status === 'Pending').length, color: 'bg-[#C7FF2E]' },
      { label: 'No-show', count: bookings.filter((b) => b.status === 'No-show').length, color: 'bg-rose-400' },
      { label: 'Cancelled', count: bookings.filter((b) => b.status === 'Cancelled').length, color: 'bg-[#6F7780]' },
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
    };
  }, [bookings, orders, queuedMessages, conversations]);

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <div>
        <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
          Analytics & Automation ROI
        </p>
        <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">{t.reportsHeading}</h1>
      </div>

      <div className="mt-6 grid grid-cols-2 gap-4 lg:grid-cols-4">
        <div className="glass-card rounded-2xl p-5">
          <CalendarCheck className="h-5 w-5 text-[#C9D0D6]" />
          <p className="mt-3 text-2xl font-extrabold text-[#F7F7F1]">{bookings.length}</p>
          <p className="text-xs text-[#6F7780]">Total Bookings Tracked</p>
        </div>
        <div className="glass-card rounded-2xl p-5">
          <Banknote className="h-5 w-5 text-[#C7FF2E]" />
          <p className="mt-3 text-2xl font-extrabold text-[#F7F7F1]">{formatBDT(data.totalRevenue)}</p>
          <p className="text-xs text-[#6F7780]">
            Bookings {formatBDT(data.bookingRevenue)} + Orders {formatBDT(data.orderRevenue)}
          </p>
        </div>
        <div className="glass-card rounded-2xl p-5">
          <Star className="h-5 w-5 text-[#C7FF2E]" />
          <p className="mt-3 text-2xl font-extrabold text-[#F7F7F1]">{data.reviewsSent}</p>
          <p className="text-xs text-[#6F7780]">Google Review Requests Sent</p>
        </div>
        <div className="glass-card rounded-2xl p-5">
          <RefreshCcw className="h-5 w-5 text-[#C7FF2E]" />
          <p className="mt-3 text-2xl font-extrabold text-[#F7F7F1]">{followUpsSent}</p>
          <p className="text-xs text-[#6F7780]">Automated Follow-ups Sent</p>
        </div>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-2">
        <BklitAnalyticsCharts confirmRate={Math.round((bookings.filter((b) => b.status === 'Confirmed' || b.status === 'Done').length / Math.max(1, bookings.length)) * 100)} />

      {/* Booking Status Distribution */}
        <div className="glass-card rounded-2xl p-5">
          <h2 className="text-base font-bold text-[#F7F7F1]">Bookings by Status</h2>
          <div className="mt-5 space-y-3.5">
            {data.statusCounts.map((s) => (
              <div key={s.label}>
                <div className="mb-1 flex justify-between text-xs">
                  <span className="font-semibold text-[#C9D0D6]">{s.label}</span>
                  <span className="font-bold text-[#F7F7F1]">{s.count}</span>
                </div>
                <div className="h-2.5 overflow-hidden rounded-full bg-[#C9D0D6]/12">
                  <div
                    className={`h-full rounded-full ${s.color} transition-all`}
                    style={{ width: `${(s.count / data.maxStatus) * 100}%` }}
                  />
                </div>
              </div>
            ))}
          </div>
        </div>

        {/* AI Automation & Languages */}
        <div className="space-y-6">
          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-[#F7F7F1]">AI vs Human Handoff Split</h2>
            <div className="mt-4 flex h-4 overflow-hidden rounded-full bg-[#C9D0D6]/12">
              <div
                className="bg-[#C7FF2E] transition-all"
                style={{ width: `${data.aiPct}%` }}
              />
              <div
                className="bg-[#C7FF2E] transition-all"
                style={{ width: `${data.humanPct}%` }}
              />
            </div>
            <div className="mt-3 flex justify-between text-xs">
              <span className="font-semibold text-[#C7FF2E]">AI Automated: {data.aiPct}%</span>
              <span className="font-semibold text-[#C7FF2E]">Human Handoff: {data.humanPct}%</span>
            </div>
          </div>

          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-[#F7F7F1]">Customer Language Auto-Detection</h2>
            <div className="mt-4 grid grid-cols-3 gap-3 text-center">
              <div className="rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] p-3">
                <p className="text-xl font-extrabold text-[#F7F7F1]">{data.langCounts.banglish}</p>
                <p className="text-xs text-[#C7FF2E]">Banglish</p>
              </div>
              <div className="rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] p-3">
                <p className="text-xl font-extrabold text-[#F7F7F1]">{data.langCounts.bn}</p>
                <p className="font-bn text-xs text-[#C7FF2E]">বাংলা</p>
              </div>
              <div className="rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] p-3">
                <p className="text-xl font-extrabold text-[#F7F7F1]">{data.langCounts.en}</p>
                <p className="text-xs text-[#C9D0D6]">English</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
