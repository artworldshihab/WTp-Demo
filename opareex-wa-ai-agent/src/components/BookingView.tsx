import { useMemo, useState } from 'react';
import {
  CheckCheck,
  Clock,
  Lock,
  Printer,
  MessageSquareMore,
  Send,
  SendHorizontal,
  Star,
  Users,
} from 'lucide-react';
import type {
  Booking,
  BookingStatus,
  BusinessConfig,
  DueItem,
  QueuedMessage,
  ServiceItem,
  StaffMember,
} from '../types';
import { TIME_SLOTS, formatBDT, getNextSevenDays } from '../data/seed';
import { MESSAGE_TYPE_META } from '../data/templates';
import { useLanguage } from '../data/i18n';

interface BookingViewProps {
  business: BusinessConfig;
  services: ServiceItem[];
  staff: StaffMember[];
  bookings: Booking[];
  pastDues: DueItem[];
  queuedMessages: QueuedMessage[];
  onCreateQuickBooking: (input: {
    serviceId: string;
    dateKey: string;
    dateLabel: string;
    time: string;
    customerName: string;
    phone: string;
  }) => boolean;
  onUpdateStatus: (id: string, status: BookingStatus) => void;
  onMarkAdvancePaid: (id: string) => void;
  onSendDueReminder: (due: DueItem) => void;
  onSettleDue: (due: DueItem) => void;
  onSendQueued: (id: string) => void;
  onSendAllQueued: () => void;
  onPrintBooking: (booking: Booking) => void;
}

const BADGE: Record<BookingStatus, string> = {
  Pending: 'border-[#C7FF2E]/35 bg-[#C7FF2E]/15 text-[#C7FF2E]',
  Confirmed: 'border-[#C7FF2E]/35 bg-[#C7FF2E]/15 text-[#C9D0D6]',
  Done: 'border-[#C9D0D6]/35 bg-[#C9D0D6]/15 text-[#C9D0D6]',
  Cancelled: 'border-[#6F7780]/30 bg-[#6F7780]/15 text-[#C9D0D6]',
  'No-show': 'border-rose-400/35 bg-rose-500/15 text-rose-200',
};

export function BookingView({
  business,
  services,
  staff,
  bookings,
  pastDues,
  queuedMessages,
  onCreateQuickBooking,
  onUpdateStatus,
  onMarkAdvancePaid,
  onSendDueReminder,
  onSettleDue,
  onSendQueued,
  onSendAllQueued,
  onPrintBooking,
}: BookingViewProps) {
  const { t } = useLanguage();
  const days = useMemo(() => getNextSevenDays(), []);
  const [selectedDayKey, setSelectedDayKey] = useState(days[0].key);
  const [subTab, setSubTab] = useState<'calendar' | 'queue'>('calendar');
  const [quickService, setQuickService] = useState(services[0]?.id ?? '');
  const [quickName, setQuickName] = useState('');
  const [quickPhone, setQuickPhone] = useState('');
  const [quickTime, setQuickTime] = useState('');

  const selectedDay = days.find((d) => d.key === selectedDayKey) ?? days[0];
  const bookedSlots = useMemo(() => {
    const s = new Set<string>();
    bookings.forEach((b) => {
      if (b.dateKey === selectedDayKey && b.status !== 'Cancelled' && b.status !== 'No-show') {
        s.add(b.time);
      }
    });
    return s;
  }, [bookings, selectedDayKey]);

  const queuedPending = queuedMessages.filter((m) => m.status === 'Queued').length;

  const handleQuickBook = () => {
    if (!quickTime || !quickName.trim() || !quickPhone.trim()) return;
    const ok = onCreateQuickBooking({
      serviceId: quickService || services[0].id,
      dateKey: selectedDay.key,
      dateLabel: selectedDay.label,
      time: quickTime,
      customerName: quickName.trim(),
      phone: quickPhone.trim(),
    });
    if (ok) {
      setQuickName('');
      setQuickPhone('');
      setQuickTime('');
    }
  };

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
            Appointments • Hours: {business.hours}
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">
            {t.bookingHeading}
          </h1>
        </div>
        <div className="flex gap-1.5 rounded-2xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.04] p-1">
          <button
            onClick={() => setSubTab('calendar')}
            className={`rounded-xl px-3.5 py-2 text-xs font-bold transition ${
              subTab === 'calendar' ? 'bg-[#C7FF2E] text-[#0A0A0A]' : 'text-[#C9D0D6] hover:text-[#F7F7F1]'
            }`}
          >
            Calendar & Slots
          </button>
          <button
            onClick={() => setSubTab('queue')}
            className={`inline-flex items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-bold transition ${
              subTab === 'queue' ? 'bg-[#C7FF2E] text-[#0A0A0A]' : 'text-[#C9D0D6] hover:text-[#F7F7F1]'
            }`}
          >
            <MessageSquareMore className="h-3.5 w-3.5" />
            Reminder Queue ({queuedPending})
          </button>
        </div>
      </div>

      {subTab === 'calendar' ? (
        <div className="mt-6 grid gap-6 lg:grid-cols-12">
          <div className="space-y-6 lg:col-span-8">
            {/* Services & Staff Strip */}
            <div className="grid gap-4 sm:grid-cols-2">
              <div className="glass-card rounded-2xl p-4">
                <p className="text-xs font-bold uppercase tracking-wider text-[#6F7780]">
                  Services ({services.length})
                </p>
                <div className="mt-3 space-y-2">
                  {services.map((s) => (
                    <div key={s.id} className="flex items-center justify-between text-xs">
                      <span className="font-semibold text-[#F7F7F1]">
                        {s.name} <span className="font-normal text-[#6F7780]">({s.durationMin}m)</span>
                      </span>
                      <span className="font-bold text-[#C7FF2E]">{formatBDT(s.price)}</span>
                    </div>
                  ))}
                </div>
              </div>
              <div className="glass-card rounded-2xl p-4">
                <p className="flex items-center gap-1.5 text-xs font-bold uppercase tracking-wider text-[#6F7780]">
                  <Users className="h-3.5 w-3.5" /> Staff Roster
                </p>
                <div className="mt-3 space-y-2.5">
                  {staff.map((st) => (
                    <div key={st.id} className="flex items-center justify-between text-xs">
                      <div>
                        <p className="font-semibold text-[#F7F7F1]">{st.name}</p>
                        <p className="text-[11px] text-[#6F7780]">{st.role}</p>
                      </div>
                      <span className="rounded-full bg-[#C7FF2E]/15 px-2 py-0.5 text-[10px] font-bold text-[#C7FF2E]">
                        {st.availableDays}
                      </span>
                    </div>
                  ))}
                </div>
              </div>
            </div>

            {/* Calendar Dates & Slots */}
            <div className="glass-card rounded-2xl p-5">
              <div className="grid grid-cols-3 gap-2 sm:grid-cols-7">
                {days.map((d) => (
                  <button
                    key={d.key}
                    onClick={() => {
                      setSelectedDayKey(d.key);
                      setQuickTime('');
                    }}
                    className={`rounded-xl border px-2 py-2.5 text-center transition ${
                      d.key === selectedDayKey
                        ? 'border-[#C7FF2E] bg-[#C7FF2E]/20 text-[#F7F7F1]'
                        : 'border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] text-[#C9D0D6] hover:border-[#C9D0D6]/30'
                    }`}
                  >
                    <p className="text-[10px] uppercase opacity-75">{d.weekday}</p>
                    <p className="text-lg font-extrabold">{d.dayNum}</p>
                    <p className="text-[10px] opacity-75">{d.month}</p>
                  </button>
                ))}
              </div>

              <div className="mt-4 grid grid-cols-2 gap-2 sm:grid-cols-4">
                {TIME_SLOTS.map((slot) => {
                  const locked = bookedSlots.has(slot);
                  const active = quickTime === slot;
                  return (
                    <button
                      key={slot}
                      disabled={locked}
                      onClick={() => setQuickTime(slot)}
                      className={`flex flex-col items-center rounded-xl border px-3 py-2.5 text-xs font-semibold transition ${
                        locked
                          ? 'cursor-not-allowed border-rose-500/20 bg-rose-500/[0.06] text-[#6F7780] line-through'
                          : active
                            ? 'border-[#C7FF2E] bg-[#C7FF2E] text-[#0A0A0A]'
                            : 'border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] text-[#C9D0D6] hover:border-[#C7FF2E]/50'
                      }`}
                    >
                      <span>{slot}</span>
                      {locked && (
                        <span className="mt-0.5 inline-flex items-center gap-0.5 text-[9px] uppercase text-rose-300/80 no-underline">
                          <Lock className="h-2.5 w-2.5" /> Booked
                        </span>
                      )}
                    </button>
                  );
                })}
              </div>

              {/* Quick Slot Booking Bar */}
              <div className="mt-4 grid gap-2 border-t border-[#C9D0D6]/14 pt-4 sm:grid-cols-4">
                <select
                  value={quickService}
                  onChange={(e) => setQuickService(e.target.value)}
                  className="rounded-xl border border-[#C9D0D6]/20 bg-[#0A0A0A] px-2.5 py-2 text-xs text-[#F7F7F1] outline-none"
                >
                  {services.map((s) => (
                    <option key={s.id} value={s.id}>
                      {s.name} ({formatBDT(s.price)})
                    </option>
                  ))}
                </select>
                <input
                  value={quickName}
                  onChange={(e) => setQuickName(e.target.value)}
                  placeholder="Customer name"
                  className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
                />
                <input
                  value={quickPhone}
                  onChange={(e) => setQuickPhone(e.target.value)}
                  placeholder="017XX-XXXXXX"
                  className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
                />
                <button
                  onClick={handleQuickBook}
                  disabled={!quickTime || !quickName.trim() || !quickPhone.trim()}
                  className="rounded-xl bg-[#C7FF2E] px-3 py-2 text-xs font-bold text-[#0A0A0A] transition hover:bg-[#b5eb1d] disabled:cursor-not-allowed disabled:opacity-40"
                >
                  {quickTime ? `Book ${quickTime}` : 'Pick Slot First'}
                </button>
              </div>
            </div>

            {/* Bookings Management List */}
            <div className="glass-card rounded-2xl p-5">
              <h2 className="text-base font-bold text-[#F7F7F1]">All Bookings ({bookings.length})</h2>
              <div className="mt-3 space-y-3">
                {bookings.map((b) => (
                  <div
                    key={b.id}
                    className="rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.025] p-3.5"
                  >
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <div>
                        <span className="text-sm font-bold text-[#F7F7F1]">{b.customerName}</span>
                        <span
                          className={`ml-2 rounded-full border px-2 py-0.5 text-[10px] font-bold ${BADGE[b.status]}`}
                        >
                          {b.status}
                        </span>
                        {b.advancePaid && (
                          <span className="ml-1.5 rounded-full bg-[#C7FF2E]/15 px-2 py-0.5 text-[10px] font-bold text-[#C7FF2E]">
                            Adv Paid ({formatBDT(b.advanceAmount)})
                          </span>
                        )}
                        <p className="mt-1 text-xs text-[#6F7780]">
                          <span className="font-semibold text-[#C7FF2E]">{b.serviceName}</span> •{' '}
                          {b.dateLabel} {b.time} • Staff: {b.staffName} • {b.phone}
                        </p>
                      </div>
                    </div>
                    <div className="mt-2.5 flex flex-wrap gap-1.5 border-t border-[#C9D0D6]/14 pt-2.5">
                      <button
                        onClick={() => onUpdateStatus(b.id, 'Confirmed')}
                        disabled={b.status === 'Confirmed' || b.status === 'Done'}
                        className="rounded-lg border border-[#C7FF2E]/35 bg-[#C7FF2E]/12 px-2.5 py-1 text-[11px] font-semibold text-[#C9D0D6] disabled:opacity-35"
                      >
                        Confirm
                      </button>
                      <button
                        onClick={() => onMarkAdvancePaid(b.id)}
                        disabled={b.advancePaid || b.status === 'Cancelled'}
                        className="rounded-lg border border-[#C7FF2E]/35 bg-[#C7FF2E]/12 px-2.5 py-1 text-[11px] font-semibold text-[#C7FF2E] disabled:opacity-35"
                      >
                        Mark Adv Paid
                      </button>
                      <button
                        onClick={() => onUpdateStatus(b.id, 'Done')}
                        disabled={b.status === 'Done' || b.status === 'Cancelled'}
                        className="inline-flex items-center gap-1 rounded-lg border border-[#C9D0D6]/35 bg-[#C9D0D6]/12 px-2.5 py-1 text-[11px] font-semibold text-[#C9D0D6] disabled:opacity-35"
                      >
                        <Star className="h-3 w-3" /> Done + Review
                      </button>
                      <button
                        onClick={() => onUpdateStatus(b.id, 'No-show')}
                        disabled={b.status === 'No-show' || b.status === 'Done'}
                        className="rounded-lg border border-rose-400/35 bg-rose-500/10 px-2.5 py-1 text-[11px] font-semibold text-rose-200 disabled:opacity-35"
                      >
                        No-show
                      </button>
                      <button
                        onClick={() => onPrintBooking(b)}
                        className="inline-flex items-center gap-1 rounded-lg border px-2.5 py-1 text-[11px] font-semibold"
                        style={{ borderColor: 'var(--accent)', color: 'var(--accent)' }}
                      >
                        <Printer className="h-3 w-3" /> Receipt
                      </button>
                      <button
                        onClick={() => onUpdateStatus(b.id, 'Cancelled')}
                        disabled={b.status === 'Cancelled' || b.status === 'Done'}
                        className="rounded-lg border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-2.5 py-1 text-[11px] font-semibold text-[#C9D0D6] disabled:opacity-35"
                      >
                        Cancel
                      </button>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>

          {/* Overdue Due List */}
          <div className="lg:col-span-4">
            <div className="glass-card sticky top-20 rounded-2xl p-5">
              <h2 className="text-base font-bold text-[#F7F7F1]">Overdue Dues (bKash Reminder)</h2>
              <p className="mt-1 text-xs text-[#6F7780]">
                One tap queues the Bangla due reminder template with bKash number.
              </p>
              <div className="mt-4 space-y-3">
                {pastDues.map((due) => (
                  <div
                    key={due.id}
                    className="rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] p-3.5"
                  >
                    <div className="flex items-start justify-between">
                      <div>
                        <p className="text-sm font-bold text-[#F7F7F1]">{due.customerName}</p>
                        <p className="text-xs text-[#6F7780]">{due.serviceName}</p>
                      </div>
                      <span className="text-base font-extrabold text-[#C7FF2E]">
                        {formatBDT(due.amount)}
                      </span>
                    </div>
                    <p className="mt-1 text-[11px] text-[#C7FF2E]">
                      {due.daysOverdue} days overdue{' '}
                      {due.lastRemindedAt ? `• Last reminded: ${due.lastRemindedAt}` : ''}
                    </p>
                    <div className="mt-2.5 flex gap-2">
                      <button
                        onClick={() => onSendDueReminder(due)}
                        className="btn-liquid flex flex-1 items-center justify-center gap-1 rounded-lg py-2 text-[11px] font-extrabold"
                      >
                        <Send className="h-3 w-3" /> Remind
                      </button>
                      <button
                        onClick={() => onSettleDue(due)}
                        className="btn-glass-pro flex-1 rounded-lg py-2 text-[11px] font-bold"
                      >
                        Mark Paid
                      </button>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </div>
      ) : (
        <div className="mt-6 space-y-4">
          <div className="glass-card flex flex-wrap items-center justify-between gap-3 rounded-2xl p-4">
            <p className="text-sm text-[#C9D0D6]">
              <strong className="text-[#F7F7F1]">{queuedPending}</strong> messages queued (Bangla/Banglish templates). Meta API mock mode.
            </p>
            <button
              onClick={onSendAllQueued}
              disabled={queuedPending === 0}
              className="inline-flex items-center gap-1.5 rounded-xl bg-[#C7FF2E] px-4 py-2 text-xs font-bold text-[#0A0A0A] hover:bg-[#d6dde3] disabled:opacity-40"
            >
              <SendHorizontal className="h-4 w-4" /> Send All Queued
            </button>
          </div>

          {queuedMessages.map((m) => {
            const meta = MESSAGE_TYPE_META[m.type];
            const sent = m.status === 'Sent';
            return (
              <div key={m.id} className="glass-card rounded-2xl p-4">
                <div className="grid gap-4 lg:grid-cols-12 lg:items-center">
                  <div className="lg:col-span-5">
                    <div className="flex flex-wrap items-center gap-2">
                      <span
                        className={`rounded-full border px-2.5 py-0.5 text-[10px] font-bold ${meta.badgeClass}`}
                      >
                        {meta.label}
                      </span>
                      <span
                        className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                          sent ? 'bg-[#C7FF2E]/15 text-[#C7FF2E]' : 'bg-[#C7FF2E]/15 text-[#C7FF2E]'
                        }`}
                      >
                        {m.status}
                      </span>
                    </div>
                    <p className="mt-2 text-sm font-bold text-[#F7F7F1]">
                      {m.customerName} <span className="font-normal text-[#6F7780]">({m.phone})</span>
                    </p>
                    <p className="mt-0.5 text-xs text-[#6F7780]">
                      <Clock className="mr-1 inline h-3 w-3" /> {m.scheduledFor}
                    </p>
                    {!sent && (
                      <button
                        onClick={() => onSendQueued(m.id)}
                        className="mt-3 inline-flex items-center gap-1.5 rounded-xl bg-[#C7FF2E] px-3.5 py-1.5 text-xs font-bold text-[#0A0A0A] hover:bg-[#b5eb1d]"
                      >
                        <Send className="h-3.5 w-3.5" /> Send Now (Mock)
                      </button>
                    )}
                  </div>
                  <div className="lg:col-span-7">
                    <div className="wa-wallpaper rounded-xl border border-[#C9D0D6]/14 p-3">
                      <div
                        className={`rounded-2xl rounded-tl-sm px-3.5 py-2.5 text-[12.5px] leading-relaxed font-bn ${
                          sent ? 'bg-[#1B2410]/90 text-[#F7F7F1]' : 'bg-[#161818] text-[#F7F7F1]'
                        }`}
                      >
                        {m.body}
                        <div className="mt-1 flex justify-end gap-1 text-[10px] opacity-70">
                          <span>{sent ? m.sentAt : m.scheduledFor}</span>
                          <CheckCheck className={`h-3.5 w-3.5 ${sent ? 'text-[#C9D0D6]' : ''}`} />
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
