import { useMemo, useState, type FormEvent } from 'react';
import {
  Calendar,
  CheckCircle2,
  Clock,
  MapPin,
  Phone,
  Sparkles,
  User,
  ArrowRight,
  MessageSquareMore,
  Lock,
} from 'lucide-react';
import type { Booking, Service } from '../types';
import {
  SERVICES,
  TIME_SLOTS,
  calculateAdvance,
  formatBDT,
  getNextSevenDays,
} from '../data/seed';
import { BUSINESS_PROFILE, buildWhatsAppMessage } from '../data/templates';
import { WhatsAppMockup } from './WhatsAppMockup';

interface BookingViewProps {
  bookings: Booking[];
  onConfirmBooking: (input: {
    service: Service;
    dateKey: string;
    dateLabel: string;
    time: string;
    customerName: string;
    phone: string;
  }) => { booking: Booking; confirmationText: string; queuedCount: number };
  onGoToQueue: () => void;
  onGoToDashboard: () => void;
}

export function BookingView({
  bookings,
  onConfirmBooking,
  onGoToQueue,
  onGoToDashboard,
}: BookingViewProps) {
  const days = useMemo(() => getNextSevenDays(), []);

  const [selectedServiceId, setSelectedServiceId] = useState<string>(SERVICES[0].id);
  const [selectedDateKey, setSelectedDateKey] = useState<string>(days[0].key);
  const [selectedTime, setSelectedTime] = useState<string>('');
  const [customerName, setCustomerName] = useState<string>('');
  const [phone, setPhone] = useState<string>('');
  const [error, setError] = useState<string>('');
  const [confirmedState, setConfirmedState] = useState<{
    booking: Booking;
    confirmationText: string;
    queuedCount: number;
  } | null>(null);

  const selectedService = SERVICES.find((s) => s.id === selectedServiceId) ?? SERVICES[0];
  const selectedDay = days.find((d) => d.key === selectedDateKey) ?? days[0];

  const bookedSlotsForDate = useMemo(() => {
    const set = new Set<string>();
    bookings.forEach((b) => {
      if (b.dateKey === selectedDateKey && b.status !== 'No-show') {
        set.add(b.time);
      }
    });
    return set;
  }, [bookings, selectedDateKey]);

  const handleDateChange = (key: string) => {
    setSelectedDateKey(key);
    setSelectedTime('');
    setError('');
  };

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    setError('');

    if (!selectedTime) {
      setError('Please pick an available time slot.');
      return;
    }
    if (bookedSlotsForDate.has(selectedTime)) {
      setError('That slot was just booked. Please pick another time.');
      setSelectedTime('');
      return;
    }
    const cleanName = customerName.trim();
    const cleanPhone = phone.trim();
    if (cleanName.length < 2) {
      setError('Please enter your full name.');
      return;
    }
    const digitsOnly = cleanPhone.replace(/\D/g, '');
    if (digitsOnly.length < 10) {
      setError('Please enter a valid WhatsApp number (e.g., 017XXXXXXXX).');
      return;
    }

    const result = onConfirmBooking({
      service: selectedService,
      dateKey: selectedDay.key,
      dateLabel: selectedDay.label,
      time: selectedTime,
      customerName: cleanName,
      phone: cleanPhone,
    });
    setConfirmedState(result);
  };

  const handleBookAnother = () => {
    setConfirmedState(null);
    setSelectedTime('');
    setCustomerName('');
    setPhone('');
    setError('');
  };

  if (confirmedState) {
    const { booking, confirmationText, queuedCount } = confirmedState;
    const oneDayPreview = buildWhatsAppMessage('reminder_1d', {
      name: booking.customerName,
      service: booking.serviceName,
      time: booking.time,
    });

    return (
      <div className="mx-auto max-w-5xl px-4 py-10 sm:px-6">
        <div className="glass-card animate-fade-in-up overflow-hidden rounded-3xl p-6 sm:p-10">
          <div className="grid items-center gap-10 lg:grid-cols-12">
            <div className="lg:col-span-6">
              <div className="inline-flex items-center gap-2 rounded-full border border-[#14B8A6]/40 bg-[#14B8A6]/15 px-3.5 py-1.5 text-xs font-bold text-[#14B8A6]">
                <CheckCircle2 className="h-4 w-4" />
                Booking Confirmed & Slot Locked
              </div>

              <h2 className="mt-4 text-3xl font-extrabold text-white">
                Thanks, {booking.customerName}!
              </h2>
              <p className="mt-2 text-sm leading-relaxed text-slate-300">
                Your slot at <strong className="text-white">{BUSINESS_PROFILE.name}</strong> is
                reserved and{' '}
                <strong className="text-[#14B8A6]">{queuedCount} WhatsApp messages</strong> have
                been automatically added to the Reminder Queue.
              </p>

              <div className="mt-6 space-y-2.5 rounded-2xl border border-white/10 bg-white/[0.03] p-4 text-sm">
                <div className="flex justify-between">
                  <span className="text-slate-400">Service</span>
                  <span className="font-semibold text-white">{booking.serviceName}</span>
                </div>
                <div className="flex justify-between">
                  <span className="text-slate-400">Date & Time</span>
                  <span className="font-semibold text-white">
                    {booking.dateLabel} • {booking.time}
                  </span>
                </div>
                <div className="flex justify-between">
                  <span className="text-slate-400">WhatsApp</span>
                  <span className="font-semibold text-white">{booking.phone}</span>
                </div>
                <div className="flex justify-between border-t border-white/10 pt-2.5">
                  <span className="text-slate-400">Total Fee</span>
                  <span className="font-bold text-[#FF7A1A]">{formatBDT(booking.price)}</span>
                </div>
                <div className="flex justify-between text-xs">
                  <span className="text-slate-400">Suggested Advance (bKash)</span>
                  <span className="font-semibold text-[#14B8A6]">
                    {formatBDT(booking.advanceAmount)}
                  </span>
                </div>
              </div>

              <div className="mt-5 rounded-2xl border border-[#14B8A6]/25 bg-[#14B8A6]/[0.07] p-3.5 text-xs text-slate-200">
                <p className="font-bold text-[#14B8A6]">3 Auto WhatsApp Messages Queued:</p>
                <ul className="mt-1.5 space-y-1 text-slate-300">
                  <li>1. Confirmation message (immediate)</li>
                  <li>2. 1-day before reminder ({booking.time})</li>
                  <li>3. 2-hour before reminder ({booking.time})</li>
                </ul>
              </div>

              <div className="mt-6 flex flex-wrap gap-3">
                <button
                  onClick={onGoToQueue}
                  className="inline-flex items-center gap-2 rounded-xl bg-[#14B8A6] px-4 py-2.5 text-sm font-bold text-[#0B1220] transition hover:bg-teal-400"
                >
                  <MessageSquareMore className="h-4 w-4" />
                  View Reminder Queue
                </button>
                <button
                  onClick={onGoToDashboard}
                  className="inline-flex items-center gap-2 rounded-xl border border-white/15 bg-white/[0.05] px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-white/[0.1]"
                >
                  Owner Dashboard
                </button>
                <button
                  onClick={handleBookAnother}
                  className="inline-flex items-center gap-1.5 rounded-xl px-3 py-2.5 text-sm font-medium text-slate-300 transition hover:text-white"
                >
                  Book Another Slot
                </button>
              </div>
            </div>

            <div className="lg:col-span-6">
              <WhatsAppMockup
                message={confirmationText}
                secondaryMessage={oneDayPreview}
                timestamp="Just now"
              />
            </div>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6">
      <div className="glass-card relative overflow-hidden rounded-3xl p-6 sm:p-8">
        <div className="pointer-events-none absolute -right-12 -top-12 h-48 w-48 rounded-full bg-[#FF7A1A]/15 blur-3xl" />
        <div className="relative flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
          <div>
            <div className="inline-flex items-center gap-1.5 rounded-full border border-[#FF7A1A]/35 bg-[#FF7A1A]/10 px-3 py-1 text-[11px] font-bold uppercase tracking-wide text-orange-200">
              <Sparkles className="h-3.5 w-3.5" /> Customer Booking Page Demo
            </div>
            <h1 className="mt-3 text-2xl font-extrabold text-white sm:text-3xl">
              {BUSINESS_PROFILE.name}
            </h1>
            <p className="mt-1 flex flex-wrap items-center gap-x-4 gap-y-1 text-sm text-slate-300">
              <span className="inline-flex items-center gap-1.5">
                <MapPin className="h-4 w-4 text-[#14B8A6]" />
                {BUSINESS_PROFILE.address}
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Clock className="h-4 w-4 text-[#FF7A1A]" />
                Open 10:00 AM – 8:00 PM
              </span>
            </p>
          </div>
          <div className="rounded-2xl border border-white/10 bg-white/[0.04] px-4 py-3 text-xs text-slate-300">
            <p className="font-semibold text-white">Instant WhatsApp confirmation</p>
            <p className="mt-0.5 text-slate-400">Booked slots lock automatically</p>
          </div>
        </div>
      </div>

      <form onSubmit={handleSubmit} className="mt-6 grid gap-6 lg:grid-cols-12">
        <div className="space-y-6 lg:col-span-8">
          <div className="glass-card rounded-2xl p-5 sm:p-6">
            <div className="flex items-center gap-2.5">
              <span className="flex h-6 w-6 items-center justify-center rounded-full bg-[#FF7A1A] text-xs font-bold text-white">
                1
              </span>
              <h2 className="text-base font-bold text-white sm:text-lg">Pick a Service</h2>
            </div>

            <div className="mt-4 grid gap-3 sm:grid-cols-2">
              {SERVICES.map((service) => {
                const active = service.id === selectedServiceId;
                return (
                  <button
                    key={service.id}
                    type="button"
                    onClick={() => setSelectedServiceId(service.id)}
                    className={`group flex flex-col justify-between rounded-2xl border p-4 text-left transition ${
                      active
                        ? 'border-[#FF7A1A] bg-[#FF7A1A]/12 shadow-lg shadow-[#FF7A1A]/15'
                        : 'border-white/10 bg-white/[0.025] hover:border-white/25 hover:bg-white/[0.05]'
                    }`}
                  >
                    <div>
                      <div className="flex items-start justify-between gap-2">
                        <span className="font-bold text-white">{service.name}</span>
                        {service.popular && (
                          <span className="rounded-full bg-[#14B8A6]/20 px-2 py-0.5 text-[10px] font-bold text-[#14B8A6]">
                            Popular
                          </span>
                        )}
                      </div>
                      <p className="mt-1 text-xs leading-relaxed text-slate-400">
                        {service.description}
                      </p>
                    </div>
                    <div className="mt-3 flex items-center justify-between border-t border-white/10 pt-2.5 text-xs">
                      <span className="inline-flex items-center gap-1 text-slate-300">
                        <Clock className="h-3.5 w-3.5 text-slate-400" />
                        {service.durationMin} min
                      </span>
                      <span className="text-sm font-extrabold text-[#FF7A1A]">
                        {formatBDT(service.price)}
                      </span>
                    </div>
                  </button>
                );
              })}
            </div>
          </div>

          <div className="glass-card rounded-2xl p-5 sm:p-6">
            <div className="flex items-center gap-2.5">
              <span className="flex h-6 w-6 items-center justify-center rounded-full bg-[#FF7A1A] text-xs font-bold text-white">
                2
              </span>
              <h2 className="text-base font-bold text-white sm:text-lg">Choose Date (Next 7 Days)</h2>
            </div>

            <div className="mt-4 grid grid-cols-3 gap-2.5 sm:grid-cols-7">
              {days.map((day) => {
                const active = day.key === selectedDateKey;
                return (
                  <button
                    key={day.key}
                    type="button"
                    onClick={() => handleDateChange(day.key)}
                    className={`flex flex-col items-center rounded-2xl border px-2 py-3 text-center transition ${
                      active
                        ? 'border-[#14B8A6] bg-[#14B8A6]/18 text-white shadow-lg shadow-[#14B8A6]/15'
                        : 'border-white/10 bg-white/[0.03] text-slate-300 hover:border-white/25 hover:text-white'
                    }`}
                  >
                    <span className="text-[10px] font-semibold uppercase tracking-wide opacity-80">
                      {day.weekday}
                    </span>
                    <span className="mt-1 text-xl font-extrabold">{day.dayNum}</span>
                    <span className="text-[11px] opacity-75">{day.month}</span>
                  </button>
                );
              })}
            </div>
          </div>

          <div className="glass-card rounded-2xl p-5 sm:p-6">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex items-center gap-2.5">
                <span className="flex h-6 w-6 items-center justify-center rounded-full bg-[#FF7A1A] text-xs font-bold text-white">
                  3
                </span>
                <h2 className="text-base font-bold text-white sm:text-lg">Pick Time Slot</h2>
              </div>
              <div className="flex items-center gap-3 text-[11px] text-slate-400">
                <span className="inline-flex items-center gap-1">
                  <span className="h-2.5 w-2.5 rounded-full bg-[#14B8A6]" /> Selected
                </span>
                <span className="inline-flex items-center gap-1">
                  <Lock className="h-3 w-3 text-rose-400" /> Booked
                </span>
              </div>
            </div>

            <div className="mt-4 grid grid-cols-2 gap-2.5 sm:grid-cols-4">
              {TIME_SLOTS.map((slot) => {
                const isBooked = bookedSlotsForDate.has(slot);
                const isSelected = selectedTime === slot;

                return (
                  <button
                    key={slot}
                    type="button"
                    disabled={isBooked}
                    onClick={() => {
                      setSelectedTime(slot);
                      setError('');
                    }}
                    className={`flex flex-col items-center justify-center rounded-xl border px-3 py-3 text-sm font-semibold transition ${
                      isBooked
                        ? 'cursor-not-allowed border-rose-500/20 bg-rose-500/[0.06] text-slate-500 line-through'
                        : isSelected
                          ? 'border-[#14B8A6] bg-[#14B8A6] text-[#0B1220] shadow-lg shadow-[#14B8A6]/25'
                          : 'border-white/10 bg-white/[0.03] text-slate-200 hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/10'
                    }`}
                  >
                    <span>{slot}</span>
                    {isBooked && (
                      <span className="mt-0.5 text-[10px] font-bold uppercase no-underline text-rose-300/80">
                        Booked
                      </span>
                    )}
                  </button>
                );
              })}
            </div>
          </div>
        </div>

        <div className="lg:col-span-4">
          <div className="glass-card sticky top-20 rounded-2xl p-5 sm:p-6">
            <h2 className="text-lg font-bold text-white">Your Booking Summary</h2>

            <div className="mt-4 space-y-2.5 rounded-2xl border border-white/10 bg-[#0B1220]/70 p-4 text-sm">
              <div className="flex justify-between gap-2">
                <span className="text-slate-400">Service</span>
                <span className="text-right font-semibold text-white">{selectedService.name}</span>
              </div>
              <div className="flex justify-between gap-2">
                <span className="text-slate-400">Duration</span>
                <span className="font-medium text-slate-200">{selectedService.durationMin} min</span>
              </div>
              <div className="flex justify-between gap-2">
                <span className="text-slate-400">Date</span>
                <span className="inline-flex items-center gap-1 font-medium text-slate-200">
                  <Calendar className="h-3.5 w-3.5 text-[#14B8A6]" />
                  {selectedDay.label}
                </span>
              </div>
              <div className="flex justify-between gap-2">
                <span className="text-slate-400">Time</span>
                <span className="font-semibold text-[#14B8A6]">
                  {selectedTime || 'Not selected'}
                </span>
              </div>
              <div className="flex justify-between border-t border-white/10 pt-2.5">
                <span className="text-slate-300">Total</span>
                <span className="text-lg font-extrabold text-[#FF7A1A]">
                  {formatBDT(selectedService.price)}
                </span>
              </div>
              <div className="flex justify-between text-xs text-slate-400">
                <span>Advance to lock slot</span>
                <span className="font-semibold text-slate-200">
                  {formatBDT(calculateAdvance(selectedService.price))} (bKash)
                </span>
              </div>
            </div>

            <div className="mt-5 space-y-3.5">
              <div>
                <label
                  htmlFor="booking-name"
                  className="mb-1.5 block text-xs font-semibold uppercase tracking-wide text-slate-300"
                >
                  Your Name
                </label>
                <div className="relative">
                  <User className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
                  <input
                    id="booking-name"
                    type="text"
                    placeholder="e.g., Ayesha Siddika"
                    value={customerName}
                    onChange={(e) => setCustomerName(e.target.value)}
                    className="w-full rounded-xl border border-white/15 bg-white/[0.04] py-2.5 pl-9 pr-3 text-sm text-white placeholder-slate-500 outline-none transition focus:border-[#14B8A6]"
                  />
                </div>
              </div>

              <div>
                <label
                  htmlFor="booking-phone"
                  className="mb-1.5 block text-xs font-semibold uppercase tracking-wide text-slate-300"
                >
                  WhatsApp Number
                </label>
                <div className="relative">
                  <Phone className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
                  <input
                    id="booking-phone"
                    type="tel"
                    placeholder="017XX-XXXXXX"
                    value={phone}
                    onChange={(e) => setPhone(e.target.value)}
                    className="w-full rounded-xl border border-white/15 bg-white/[0.04] py-2.5 pl-9 pr-3 text-sm text-white placeholder-slate-500 outline-none transition focus:border-[#14B8A6]"
                  />
                </div>
              </div>
            </div>

            {error && (
              <div className="mt-3 rounded-xl border border-rose-500/40 bg-rose-500/10 px-3 py-2 text-xs font-medium text-rose-200">
                {error}
              </div>
            )}

            <button
              type="submit"
              className="mt-5 flex w-full items-center justify-center gap-2 rounded-xl bg-[#FF7A1A] py-3.5 text-sm font-bold text-white shadow-lg shadow-[#FF7A1A]/30 transition hover:bg-orange-500"
            >
              Confirm Booking
              <ArrowRight className="h-4 w-4" />
            </button>

            <p className="mt-3 text-center text-[11px] leading-relaxed text-slate-400">
              Confirms your slot instantly & queues 3 automated WhatsApp messages in Banglish.
            </p>
          </div>
        </div>
      </form>
    </div>
  );
}
