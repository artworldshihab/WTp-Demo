import { useMemo, useState } from 'react';
import {
  CalendarCheck2,
  CheckCircle2,
  Banknote,
  AlertCircle,
  UserX,
  Search,
  Send,
  Star,
  Clock,
  Check,
  Wallet,
} from 'lucide-react';
import type { Booking, BookingStatus, DueItem } from '../types';
import { formatBDT, getOffsetDate, toDateKey } from '../data/seed';

interface DashboardViewProps {
  bookings: Booking[];
  pastDues: DueItem[];
  onConfirm: (id: string) => void;
  onMarkAdvancePaid: (id: string) => void;
  onMarkDone: (id: string) => void;
  onMarkNoShow: (id: string) => void;
  onSendDueReminder: (due: DueItem) => void;
}

const STATUS_BADGE: Record<BookingStatus, string> = {
  Pending: 'border-amber-400/35 bg-amber-400/15 text-amber-200',
  Confirmed: 'border-[#14B8A6]/35 bg-[#14B8A6]/15 text-teal-200',
  Done: 'border-sky-400/35 bg-sky-400/15 text-sky-200',
  'No-show': 'border-rose-400/35 bg-rose-400/15 text-rose-200',
};

export function DashboardView({
  bookings,
  pastDues,
  onConfirm,
  onMarkAdvancePaid,
  onMarkDone,
  onMarkNoShow,
  onSendDueReminder,
}: DashboardViewProps) {
  const [statusFilter, setStatusFilter] = useState<'All' | BookingStatus>('All');
  const [search, setSearch] = useState('');

  const todayKey = useMemo(() => toDateKey(getOffsetDate(0)), []);

  const stats = useMemo(() => {
    const todaysBookings = bookings.filter((b) => b.dateKey === todayKey).length;
    const confirmed = bookings.filter((b) => b.status === 'Confirmed').length;
    const noShows = bookings.filter((b) => b.status === 'No-show').length;
    const advanceCollected = bookings
      .filter((b) => b.advancePaid && b.status !== 'No-show')
      .reduce((sum, b) => sum + b.advanceAmount, 0);

    const activeBookingsDue = bookings
      .filter((b) => b.status !== 'No-show')
      .reduce((sum, b) => {
        const paid = b.advancePaid ? b.advanceAmount : 0;
        return sum + Math.max(0, b.price - paid);
      }, 0);

    const overdueLedgerSum = pastDues
      .filter((d) => !d.settled)
      .reduce((sum, d) => sum + d.amount, 0);

    return {
      todaysBookings,
      confirmed,
      advanceCollected,
      dueRemaining: activeBookingsDue + overdueLedgerSum,
      noShows,
      overdueLedgerSum,
    };
  }, [bookings, pastDues, todayKey]);

  const filteredBookings = useMemo(() => {
    const q = search.trim().toLowerCase();
    return bookings
      .filter((b) => statusFilter === 'All' || b.status === statusFilter)
      .filter(
        (b) =>
          !q ||
          b.customerName.toLowerCase().includes(q) ||
          b.serviceName.toLowerCase().includes(q) ||
          b.phone.toLowerCase().includes(q)
      )
      .sort((a, b) => {
        if (a.dateKey !== b.dateKey) return a.dateKey.localeCompare(b.dateKey);
        return a.time.localeCompare(b.time);
      });
  }, [bookings, statusFilter, search]);

  const combinedDueList = useMemo<DueItem[]>(() => {
    const doneUnpaid: DueItem[] = bookings
      .filter((b) => b.status === 'Done' && !b.advancePaid)
      .map((b) => ({
        id: `bk-due-${b.id}`,
        bookingId: b.id,
        customerName: b.customerName,
        phone: b.phone,
        serviceName: `${b.serviceName} (Unpaid)`,
        amount: b.price,
        daysOverdue: 0,
      }));
    return [...pastDues.filter((d) => !d.settled), ...doneUnpaid].sort(
      (a, b) => b.daysOverdue - a.daysOverdue
    );
  }, [bookings, pastDues]);

  const statCards = [
    {
      label: "Today's Bookings",
      value: String(stats.todaysBookings),
      sub: `${bookings.length} total scheduled`,
      icon: CalendarCheck2,
      iconClass: 'bg-sky-500/15 text-sky-300',
    },
    {
      label: 'Confirmed',
      value: String(stats.confirmed),
      sub: 'Slot locked & active',
      icon: CheckCircle2,
      iconClass: 'bg-[#14B8A6]/15 text-[#14B8A6]',
    },
    {
      label: 'Advance Collected',
      value: formatBDT(stats.advanceCollected),
      sub: 'Paid via bKash/Cash',
      icon: Banknote,
      iconClass: 'bg-emerald-500/15 text-emerald-300',
    },
    {
      label: 'Due Remaining',
      value: formatBDT(stats.dueRemaining),
      sub: `Includes ${formatBDT(stats.overdueLedgerSum)} overdue`,
      icon: AlertCircle,
      iconClass: 'bg-[#FF7A1A]/15 text-[#FF7A1A]',
    },
    {
      label: 'No-shows',
      value: String(stats.noShows),
      sub: 'Missed appointments',
      icon: UserX,
      iconClass: 'bg-rose-500/15 text-rose-300',
    },
  ];

  return (
    <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6">
      <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
            Owner Control Center • Sparkle Studio
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">
            Bookings, Advances & Due Collection
          </h1>
        </div>
        <p className="text-xs text-slate-400">
          Tip: Click <strong className="text-sky-300">Mark Done</strong> on any booking to trigger a
          Google review request in the Queue.
        </p>
      </div>

      <div className="mt-6 grid grid-cols-2 gap-3.5 sm:grid-cols-3 lg:grid-cols-5">
        {statCards.map((card) => {
          const Icon = card.icon;
          return (
            <div key={card.label} className="glass-card rounded-2xl p-4">
              <div className="flex items-center justify-between gap-2">
                <span className="text-xs font-semibold text-slate-400">{card.label}</span>
                <div
                  className={`flex h-8 w-8 shrink-0 items-center justify-center rounded-xl ${card.iconClass}`}
                >
                  <Icon className="h-4 w-4" />
                </div>
              </div>
              <p className="mt-3 text-2xl font-extrabold tracking-tight text-white">{card.value}</p>
              <p className="mt-1 text-[11px] text-slate-400">{card.sub}</p>
            </div>
          );
        })}
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-12">
        <div className="glass-card rounded-2xl p-5 lg:col-span-8">
          <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-center">
            <h2 className="text-lg font-bold text-white">Booking List ({filteredBookings.length})</h2>
            <div className="relative w-full sm:w-60">
              <Search className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
              <input
                type="text"
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                placeholder="Search name, phone, service..."
                className="w-full rounded-xl border border-white/10 bg-white/[0.04] py-2 pl-9 pr-3 text-xs text-white placeholder-slate-500 outline-none focus:border-[#14B8A6]"
              />
            </div>
          </div>

          <div className="mt-3.5 flex flex-wrap gap-1.5">
            {(['All', 'Pending', 'Confirmed', 'Done', 'No-show'] as const).map((status) => (
              <button
                key={status}
                onClick={() => setStatusFilter(status)}
                className={`rounded-full border px-3 py-1 text-xs font-semibold transition ${
                  statusFilter === status
                    ? 'border-[#FF7A1A] bg-[#FF7A1A] text-white'
                    : 'border-white/10 bg-white/[0.03] text-slate-300 hover:bg-white/[0.08]'
                }`}
              >
                {status}
              </button>
            ))}
          </div>

          <div className="mt-4 space-y-3">
            {filteredBookings.length === 0 ? (
              <div className="rounded-2xl border border-dashed border-white/15 py-10 text-center text-sm text-slate-400">
                No bookings match your current filter.
              </div>
            ) : (
              filteredBookings.map((booking) => (
                <div
                  key={booking.id}
                  className="rounded-2xl border border-white/10 bg-white/[0.025] p-4 transition hover:border-white/20"
                >
                  <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-start">
                    <div className="min-w-0">
                      <div className="flex flex-wrap items-center gap-2">
                        <p className="text-sm font-bold text-white">{booking.customerName}</p>
                        <span
                          className={`inline-flex items-center rounded-full border px-2.5 py-0.5 text-[11px] font-semibold ${STATUS_BADGE[booking.status]}`}
                        >
                          {booking.status}
                        </span>
                        {booking.advancePaid ? (
                          <span className="inline-flex items-center gap-1 rounded-full bg-emerald-500/15 px-2 py-0.5 text-[11px] font-semibold text-emerald-300">
                            <Check className="h-3 w-3" /> Advance Paid ({formatBDT(booking.advanceAmount)})
                          </span>
                        ) : (
                          <span className="inline-flex items-center gap-1 rounded-full bg-orange-500/15 px-2 py-0.5 text-[11px] font-semibold text-orange-200">
                            <Wallet className="h-3 w-3" /> Advance Due ({formatBDT(booking.advanceAmount)})
                          </span>
                        )}
                      </div>

                      <div className="mt-1.5 flex flex-wrap items-center gap-x-4 gap-y-1 text-xs text-slate-300">
                        <span className="font-semibold text-[#FF7A1A]">
                          {booking.serviceName} ({formatBDT(booking.price)})
                        </span>
                        <span className="inline-flex items-center gap-1 text-slate-400">
                          <Clock className="h-3.5 w-3.5" />
                          {booking.dateKey === todayKey ? 'Today' : booking.dateLabel} • {booking.time}
                        </span>
                        <span className="text-slate-400">{booking.phone}</span>
                      </div>
                      {booking.notes && (
                        <p className="mt-1 text-[11px] italic text-slate-400">Note: {booking.notes}</p>
                      )}
                    </div>
                  </div>

                  <div className="mt-3 flex flex-wrap items-center gap-2 border-t border-white/10 pt-3">
                    <button
                      onClick={() => onConfirm(booking.id)}
                      disabled={booking.status === 'Confirmed' || booking.status === 'Done'}
                      className="rounded-lg border border-[#14B8A6]/35 bg-[#14B8A6]/12 px-2.5 py-1.5 text-xs font-semibold text-teal-200 transition hover:bg-[#14B8A6]/25 disabled:cursor-not-allowed disabled:opacity-40"
                    >
                      Confirm
                    </button>
                    <button
                      onClick={() => onMarkAdvancePaid(booking.id)}
                      disabled={booking.advancePaid || booking.status === 'No-show'}
                      className="rounded-lg border border-emerald-400/35 bg-emerald-500/12 px-2.5 py-1.5 text-xs font-semibold text-emerald-200 transition hover:bg-emerald-500/25 disabled:cursor-not-allowed disabled:opacity-40"
                    >
                      {booking.advancePaid ? 'Advance Paid' : 'Mark Advance Paid'}
                    </button>
                    <button
                      onClick={() => onMarkDone(booking.id)}
                      disabled={booking.status === 'Done' || booking.status === 'No-show'}
                      className="inline-flex items-center gap-1 rounded-lg border border-sky-400/35 bg-sky-500/12 px-2.5 py-1.5 text-xs font-semibold text-sky-200 transition hover:bg-sky-500/25 disabled:cursor-not-allowed disabled:opacity-40"
                    >
                      <Star className="h-3 w-3" />
                      {booking.status === 'Done' ? 'Done' : 'Mark Done'}
                    </button>
                    <button
                      onClick={() => onMarkNoShow(booking.id)}
                      disabled={booking.status === 'No-show' || booking.status === 'Done'}
                      className="rounded-lg border border-rose-400/35 bg-rose-500/10 px-2.5 py-1.5 text-xs font-semibold text-rose-200 transition hover:bg-rose-500/20 disabled:cursor-not-allowed disabled:opacity-40"
                    >
                      No-show
                    </button>
                  </div>
                </div>
              ))
            )}
          </div>
        </div>

        <div className="lg:col-span-4">
          <div className="glass-card sticky top-20 rounded-2xl p-5">
            <div className="flex items-center justify-between gap-2">
              <h2 className="text-lg font-bold text-white">Due List</h2>
              <span className="rounded-full bg-[#FF7A1A]/15 px-2.5 py-0.5 text-xs font-bold text-[#FF7A1A]">
                {combinedDueList.length} pending
              </span>
            </div>
            <p className="mt-1 text-xs text-slate-400">
              One tap queues a polite bKash payment reminder in Bangla/Banglish.
            </p>

            <div className="mt-4 space-y-3">
              {combinedDueList.length === 0 ? (
                <div className="rounded-2xl border border-dashed border-white/15 py-8 text-center text-xs text-slate-400">
                  All dues cleared. Great job!
                </div>
              ) : (
                combinedDueList.map((due) => (
                  <div
                    key={due.id}
                    className="rounded-2xl border border-white/10 bg-white/[0.03] p-3.5"
                  >
                    <div className="flex items-start justify-between gap-2">
                      <div>
                        <p className="text-sm font-bold text-white">{due.customerName}</p>
                        <p className="text-xs text-slate-400">{due.serviceName}</p>
                        <p className="mt-0.5 text-[11px] text-slate-500">{due.phone}</p>
                      </div>
                      <div className="text-right">
                        <p className="text-base font-extrabold text-[#FF7A1A]">
                          {formatBDT(due.amount)}
                        </p>
                        <span
                          className={`mt-0.5 inline-block rounded-full px-2 py-0.5 text-[10px] font-bold ${
                            due.daysOverdue >= 7
                              ? 'bg-rose-500/20 text-rose-300'
                              : due.daysOverdue > 0
                                ? 'bg-amber-400/20 text-amber-200'
                                : 'bg-sky-500/20 text-sky-200'
                          }`}
                        >
                          {due.daysOverdue > 0 ? `${due.daysOverdue}d overdue` : 'Due today'}
                        </span>
                      </div>
                    </div>

                    {due.lastRemindedAt && (
                      <p className="mt-2 text-[11px] text-slate-400">
                        Last reminded: <span className="text-slate-300">{due.lastRemindedAt}</span>
                      </p>
                    )}

                    <button
                      onClick={() => onSendDueReminder(due)}
                      className="mt-3 flex w-full items-center justify-center gap-1.5 rounded-xl bg-[#FF7A1A] py-2 text-xs font-bold text-white transition hover:bg-orange-500"
                    >
                      <Send className="h-3.5 w-3.5" />
                      Send Due Reminder
                    </button>
                  </div>
                ))
              )}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
