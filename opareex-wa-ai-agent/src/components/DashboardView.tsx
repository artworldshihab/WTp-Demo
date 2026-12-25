import { useMemo } from 'react';
import { useLanguage } from '../data/i18n';
import {
  AlertTriangle,
  ArrowRight,
  Banknote,
  Bot,
  CalendarCheck2,
  ShoppingBag,
  UserX,
  Wallet,
} from 'lucide-react';
import type {
  Booking,
  BusinessConfig,
  Conversation,
  DueItem,
  OrderItem,
  ViewTab,
} from '../types';
import { formatBDT, getOffsetDate, toDateKey } from '../data/seed';

interface DashboardViewProps {
  business: BusinessConfig;
  bookings: Booking[];
  orders: OrderItem[];
  pastDues: DueItem[];
  conversations: Conversation[];
  aiRepliesUsed: number;
  onNavigate: (tab: ViewTab) => void;
}

export function DashboardView({
  business,
  bookings,
  orders,
  pastDues,
  conversations,
  aiRepliesUsed,
  onNavigate,
}: DashboardViewProps) {
  const { t } = useLanguage();
  const todayKey = useMemo(() => toDateKey(getOffsetDate(0)), []);

  const metrics = useMemo(() => {
    const todayBookings = bookings.filter(
      (b) => b.dateKey === todayKey && b.status !== 'Cancelled'
    ).length;
    const noShows = bookings.filter((b) => b.status === 'No-show').length;
    const bookingAdvance = bookings
      .filter((b) => b.advancePaid && b.status !== 'Cancelled' && b.status !== 'No-show')
      .reduce((s, b) => s + b.advanceAmount, 0);
    const orderCollected = orders.reduce((s, o) => {
      if (o.paidStatus === 'Paid') return s + o.totalAmount;
      if (o.paidStatus === 'Advance Paid') return s + o.advanceAmount;
      return s;
    }, 0);
    const bookingDue = bookings
      .filter((b) => b.status !== 'Cancelled' && b.status !== 'No-show')
      .reduce((s, b) => s + Math.max(0, b.price - (b.advancePaid ? b.advanceAmount : 0)), 0);
    const overdueDue = pastDues.reduce((s, d) => s + d.amount, 0);
    return {
      todayBookings,
      ordersCount: orders.length,
      advanceCollected: bookingAdvance + orderCollected,
      dueRemaining: bookingDue + overdueDue,
      noShows,
      handoffs: conversations.filter((c) => c.needsAttention || c.mode === 'human'),
    };
  }, [bookings, orders, pastDues, conversations, todayKey]);

  const usagePct = Math.min(100, Math.round((aiRepliesUsed / business.aiMonthlyLimit) * 100));

  const cards = [
    {
      label: t.dashTodayBookings,
      value: String(metrics.todayBookings),
      sub: `${bookings.length} total active`,
      icon: CalendarCheck2,
      tone: 'bg-[#C9D0D6]/15 text-[#C9D0D6]',
    },
    {
      label: t.dashOrders,
      value: String(metrics.ordersCount),
      sub: `${orders.filter((o) => o.orderStatus !== 'Delivered').length} in progress`,
      icon: ShoppingBag,
      tone: 'bg-[#6F7780]/15 text-[#C9D0D6]',
    },
    {
      label: t.dashAdvanceCollected,
      value: formatBDT(metrics.advanceCollected),
      sub: 'bKash / Nagad verified',
      icon: Banknote,
      tone: 'bg-[#C7FF2E]/15 text-[#C7FF2E]',
    },
    {
      label: t.dashDueRemaining,
      value: formatBDT(metrics.dueRemaining),
      sub: 'Active + overdue ledger',
      icon: Wallet,
      tone: 'bg-[#C7FF2E]/15 text-[#C7FF2E]',
    },
    {
      label: t.dashAiReplies,
      value: aiRepliesUsed.toLocaleString('en-US'),
      sub: `${usagePct}% of ${business.aiMonthlyLimit.toLocaleString('en-US')}`,
      icon: Bot,
      tone: 'bg-[#C7FF2E]/15 text-[#C7FF2E]',
    },
    {
      label: t.dashNoShows,
      value: String(metrics.noShows),
      sub: 'Auto-reopened slots',
      icon: UserX,
      tone: 'bg-rose-500/15 text-rose-300',
    },
  ];

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
            {business.name} • Live Overview
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">{t.dashHeading}</h1>
        </div>
        <div className="flex flex-wrap gap-2">
          <button
            onClick={() => onNavigate('inbox')}
            className="rounded-xl bg-[#C7FF2E] px-4 py-2 text-xs font-bold text-[#0A0A0A] hover:bg-[#b5eb1d]"
          >
            Open Inbox / CRM
          </button>
          <button
            onClick={() => onNavigate('agent')}
            className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-4 py-2 text-xs font-semibold text-[#F7F7F1] hover:bg-[#C9D0D6]/12"
          >
            Test AI Agent
          </button>
        </div>
      </div>

      {/* 6 KPI Cards */}
      <div className="mt-6 grid grid-cols-2 gap-3.5 md:grid-cols-3 lg:grid-cols-6">
        {cards.map((c) => {
          const Icon = c.icon;
          return (
            <div key={c.label} className="glass-card rounded-2xl p-4">
              <div className="flex items-center justify-between">
                <span className="text-[11px] font-semibold text-[#6F7780]">{c.label}</span>
                <div className={`flex h-8 w-8 items-center justify-center rounded-xl ${c.tone}`}>
                  <Icon className="h-4 w-4" />
                </div>
              </div>
              <p className="mt-3 text-2xl font-extrabold text-[#F7F7F1]">{c.value}</p>
              <p className="mt-1 text-[11px] text-[#6F7780]">{c.sub}</p>
            </div>
          );
        })}
      </div>

      {/* AI Usage bar */}
      <div className="glass-card mt-5 rounded-2xl p-4">
        <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
          <span className="font-semibold text-[#C9D0D6]">
            Monthly AI Reply Quota (WhatsApp + Instagram + Web)
          </span>
          <span className="font-bold text-[#C7FF2E]">
            {aiRepliesUsed.toLocaleString('en-US')} / {business.aiMonthlyLimit.toLocaleString('en-US')} ({usagePct}%)
          </span>
        </div>
        <div className="mt-2 h-2.5 overflow-hidden rounded-full bg-[#C9D0D6]/12">
          <div
            className="h-full rounded-full bg-gradient-to-r from-[#C7FF2E] to-[#C7FF2E] transition-all"
            style={{ width: `${usagePct}%` }}
          />
        </div>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-12">
        {/* Human Handoff Alerts */}
        <div className="glass-card rounded-2xl p-5 lg:col-span-5">
          <div className="flex items-center justify-between">
            <h2 className="flex items-center gap-2 text-base font-bold text-[#F7F7F1]">
              <AlertTriangle className="h-4 w-4 text-[#C7FF2E]" />
              {t.dashHandoffQueue}
            </h2>
            <span className="rounded-full bg-rose-500/15 px-2.5 py-0.5 text-[11px] font-bold text-rose-300">
              {metrics.handoffs.length} active
            </span>
          </div>
          <div className="mt-4 space-y-3">
            {metrics.handoffs.length === 0 ? (
              <p className="rounded-xl border border-dashed border-[#C9D0D6]/20 py-6 text-center text-xs text-[#6F7780]">
                All chats are smoothly handled by AI.
              </p>
            ) : (
              metrics.handoffs.map((conv) => (
                <div
                  key={conv.id}
                  className="rounded-2xl border border-rose-500/25 bg-rose-500/[0.06] p-3.5"
                >
                  <div className="flex items-center justify-between">
                    <p className="text-sm font-bold text-[#F7F7F1]">{conv.customerName}</p>
                    <span className="text-[11px] text-[#6F7780]">{conv.channel}</span>
                  </div>
                  <p className="mt-1 text-xs leading-relaxed text-[#C9D0D6]">
                    {conv.handoffSummary || 'Switched to human reply mode.'}
                  </p>
                  <button
                    onClick={() => onNavigate('inbox')}
                    className="mt-2.5 inline-flex items-center gap-1 text-xs font-bold text-[#C7FF2E] hover:text-[#F7F7F1]"
                  >
                    Reply in Inbox <ArrowRight className="h-3.5 w-3.5" />
                  </button>
                </div>
              ))
            )}
          </div>
        </div>

        {/* Upcoming bookings + latest orders */}
        <div className="glass-card rounded-2xl p-5 lg:col-span-7">
          <div className="flex items-center justify-between">
            <h2 className="text-base font-bold text-[#F7F7F1]">{t.dashTodayActivity}</h2>
            <button
              onClick={() => onNavigate('booking')}
              className="text-xs font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
            >
              Manage all bookings →
            </button>
          </div>
          <div className="mt-4 space-y-2.5">
            {bookings.slice(0, 5).map((b) => (
              <div
                key={b.id}
                className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.025] px-3.5 py-2.5 text-xs"
              >
                <div>
                  <span className="font-bold text-[#F7F7F1]">{b.customerName}</span>
                  <span className="mx-1.5 text-[#6F7780]">•</span>
                  <span className="text-[#C7FF2E]">{b.serviceName}</span>
                  <p className="text-[11px] text-[#6F7780]">
                    {b.dateLabel} at {b.time} • Staff: {b.staffName}
                  </p>
                </div>
                <span className="rounded-full border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.05] px-2.5 py-1 text-[10px] font-bold text-[#C9D0D6]">
                  {b.status}
                </span>
              </div>
            ))}
          </div>

          <div className="mt-5 flex items-center justify-between border-t border-[#C9D0D6]/14 pt-4">
            <h3 className="text-sm font-bold text-[#F7F7F1]">{t.dashRecentOrders}</h3>
            <button
              onClick={() => onNavigate('orders')}
              className="text-xs font-semibold text-[#C7FF2E] hover:text-[#F7F7F1]"
            >
              Open orders →
            </button>
          </div>
          <div className="mt-3 space-y-2">
            {orders.slice(0, 3).map((o) => (
              <div
                key={o.id}
                className="flex items-center justify-between rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.02] px-3.5 py-2 text-xs"
              >
                <div>
                  <span className="font-bold text-[#C7FF2E]">{o.orderNumber}</span>{' '}
                  <span className="font-semibold text-[#F7F7F1]">{o.customerName}</span>
                  <span className="text-[#6F7780]"> — {o.itemName}</span>
                </div>
                <span className="font-bold text-[#F7F7F1]">{formatBDT(o.totalAmount)}</span>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
