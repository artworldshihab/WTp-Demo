import { useMemo, useState, type FormEvent } from 'react';
import { CalendarCheck, CheckCircle2, Globe, QrCode, ShoppingBag } from 'lucide-react';
import type { Booking, BusinessConfig, MenuItem, ServiceItem } from '../types';
import { useLanguage } from '../data/i18n';
import { STORE_MENU_ITEMS, TIME_SLOTS, formatBDT, getNextSevenDays } from '../data/seed';

interface WebsiteQrViewProps {
  business: BusinessConfig;
  services: ServiceItem[];
  bookings: Booking[];
  onPublicBook: (input: {
    serviceId: string;
    dateKey: string;
    dateLabel: string;
    time: string;
    customerName: string;
    phone: string;
  }) => boolean;
  onQrOrder: (item: MenuItem, table: string, customerName: string, phone: string) => void;
}

/** Crisp decorative QR pattern SVG (zero external QR library needed). */
function FakeQrCode({ label }: { label: string }) {
  const cells = useMemo(() => {
    const grid: boolean[] = [];
    for (let r = 0; r < 11; r++) {
      for (let c = 0; c < 11; c++) {
        const corner = (r < 3 && c < 3) || (r < 3 && c > 7) || (r > 7 && c < 3);
        grid.push(corner || ((r * 7 + c * 13 + label.length * 3) % 3 === 0));
      }
    }
    return grid;
  }, [label]);

  return (
    <div className="inline-flex flex-col items-center rounded-2xl bg-[#F7F7F1] p-3.5 shadow-xl">
      <svg width="110" height="110" viewBox="0 0 11 11" className="block">
        {cells.map((filled, idx) =>
          filled ? (
            <rect
              key={idx}
              x={idx % 11}
              y={Math.floor(idx / 11)}
              width={0.92}
              height={0.92}
              rx={0.12}
              fill="#0A0A0A"
            />
          ) : null
        )}
      </svg>
      <span className="mt-1.5 text-[10px] font-bold tracking-wider text-[#0A0A0A]">{label}</span>
    </div>
  );
}

export function WebsiteQrView({
  business,
  services,
  bookings,
  onPublicBook,
  onQrOrder,
}: WebsiteQrViewProps) {
  const { t } = useLanguage();
  const days = useMemo(() => getNextSevenDays(), []);
  const [svcId, setSvcId] = useState(services[0]?.id ?? '');
  const [dateKey, setDateKey] = useState(days[0].key);
  const [time, setTime] = useState('');
  const [name, setName] = useState('');
  const [phone, setPhone] = useState('');
  const [bookedDone, setBookedDone] = useState(false);

  const [tableNo, setTableNo] = useState('Table 04');
  const [guestName, setGuestName] = useState('Walk-in Guest');
  const [guestPhone, setGuestPhone] = useState('01700-000000');

  const day = days.find((d) => d.key === dateKey) ?? days[0];
  const taken = useMemo(
    () =>
      new Set(
        bookings
          .filter((b) => b.dateKey === dateKey && b.status !== 'No-show' && b.status !== 'Cancelled')
          .map((b) => b.time)
      ),
    [bookings, dateKey]
  );

  const handleBook = (e: FormEvent) => {
    e.preventDefault();
    if (!time || !name.trim() || !phone.trim()) return;
    const ok = onPublicBook({
      serviceId: svcId || services[0].id,
      dateKey: day.key,
      dateLabel: day.label,
      time,
      customerName: name.trim(),
      phone: phone.trim(),
    });
    if (ok) {
      setBookedDone(true);
      setTime('');
    }
  };

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <div>
        <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
          Customer-Facing Storefront
        </p>
        <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">
          {t.websiteHeading}
        </h1>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-2">
        {/* Public Booking Page Preview */}
        <div className="glass-card overflow-hidden rounded-3xl">
          <div className="flex items-center justify-between border-b border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.04] px-5 py-3">
            <span className="inline-flex items-center gap-2 text-xs font-bold text-[#C7FF2E]">
              <Globe className="h-4 w-4" /> opareex.vercel.app/book/sparkle-studio
            </span>
            <span className="rounded-full bg-[#C7FF2E]/15 px-2 py-0.5 text-[10px] font-bold text-[#C7FF2E]">
              LIVE
            </span>
          </div>

          <form onSubmit={handleBook} className="space-y-4 p-5">
            <div>
              <h2 className="text-xl font-extrabold text-[#F7F7F1]">{business.name}</h2>
              <p className="text-xs text-[#6F7780]">{business.address}</p>
            </div>

            {bookedDone && (
              <div className="flex items-center gap-2 rounded-xl border border-[#C7FF2E]/40 bg-[#C7FF2E]/15 px-3 py-2 text-xs font-semibold text-[#F7F7F1]">
                <CheckCircle2 className="h-4 w-4" /> Booked! Slot locked & WhatsApp reminders queued.
              </div>
            )}

            <div className="grid gap-2 sm:grid-cols-2">
              {services.map((s) => (
                <button
                  type="button"
                  key={s.id}
                  onClick={() => setSvcId(s.id)}
                  className={`rounded-xl border p-3 text-left text-xs transition ${
                    svcId === s.id
                      ? 'border-[#C7FF2E] bg-[#C7FF2E]/15'
                      : 'border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03]'
                  }`}
                >
                  <p className="font-bold text-[#F7F7F1]">{s.name}</p>
                  <p className="mt-0.5 text-[#C7FF2E]">
                    {formatBDT(s.price)} • {s.durationMin}m
                  </p>
                </button>
              ))}
            </div>

            <div className="flex gap-1.5 overflow-x-auto pb-1">
              {days.slice(0, 5).map((d) => (
                <button
                  type="button"
                  key={d.key}
                  onClick={() => {
                    setDateKey(d.key);
                    setTime('');
                  }}
                  className={`shrink-0 rounded-xl border px-3 py-2 text-xs font-semibold ${
                    dateKey === d.key
                      ? 'border-[#C7FF2E] bg-[#C7FF2E]/20 text-[#F7F7F1]'
                      : 'border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] text-[#C9D0D6]'
                  }`}
                >
                  {d.weekday} ({d.dayNum})
                </button>
              ))}
            </div>

            <div className="grid grid-cols-3 gap-1.5 sm:grid-cols-4">
              {TIME_SLOTS.slice(0, 8).map((slot) => {
                const disabled = taken.has(slot);
                return (
                  <button
                    type="button"
                    key={slot}
                    disabled={disabled}
                    onClick={() => setTime(slot)}
                    className={`rounded-lg border py-2 text-[11px] font-semibold ${
                      disabled
                        ? 'cursor-not-allowed border-rose-500/20 bg-rose-500/[0.06] text-[#6F7780] line-through'
                        : time === slot
                          ? 'border-[#C7FF2E] bg-[#C7FF2E] text-[#0A0A0A]'
                          : 'border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.03] text-[#C9D0D6]'
                    }`}
                  >
                    {slot}
                  </button>
                );
              })}
            </div>

            <div className="grid gap-2 sm:grid-cols-2">
              <input
                required
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="Your name"
                className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
              />
              <input
                required
                value={phone}
                onChange={(e) => setPhone(e.target.value)}
                placeholder="WhatsApp number"
                className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
              />
            </div>

            <button
              type="submit"
              disabled={!time}
              className="flex w-full items-center justify-center gap-2 rounded-xl bg-[#C7FF2E] py-3 text-sm font-bold text-[#0A0A0A] hover:bg-[#b5eb1d] disabled:opacity-40"
            >
              <CalendarCheck className="h-4 w-4" />
              {time ? `Confirm ${day.weekday} • ${time}` : 'Select an available slot'}
            </button>
          </form>
        </div>

        {/* QR Menu / Mini Store Preview */}
        <div className="glass-card overflow-hidden rounded-3xl">
          <div className="flex items-center justify-between border-b border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.04] px-5 py-3">
            <span className="inline-flex items-center gap-2 text-xs font-bold text-[#C7FF2E]">
              <QrCode className="h-4 w-4" /> QR Menu & Express Store
            </span>
            <select
              value={tableNo}
              onChange={(e) => setTableNo(e.target.value)}
              className="rounded-lg border border-[#C9D0D6]/20 bg-[#0A0A0A] px-2 py-1 text-[11px] font-semibold text-[#F7F7F1]"
            >
              {['Table 01', 'Table 04', 'Table 07', 'Home Delivery'].map((t) => (
                <option key={t}>{t}</option>
              ))}
            </select>
          </div>

          <div className="p-5">
            <div className="flex flex-col items-center gap-4 rounded-2xl border border-[#C9D0D6]/14 bg-[#0A0A0A]/70 p-4 sm:flex-row">
              <FakeQrCode label={tableNo.toUpperCase()} />
              <div className="text-center sm:text-left">
                <h2 className="text-lg font-extrabold text-[#F7F7F1]">Scan to Order</h2>
                <p className="mt-1 text-xs leading-relaxed text-[#6F7780]">
                  Customers scan at your salon chair, restaurant table, or counter. Orders land
                  instantly in the <strong className="text-[#C7FF2E]">Orders</strong> tab with a
                  bKash/Nagad link.
                </p>
                <div className="mt-3 grid gap-2 sm:grid-cols-2">
                  <input
                    value={guestName}
                    onChange={(e) => setGuestName(e.target.value)}
                    placeholder="Guest name"
                    className="rounded-lg border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-2.5 py-1.5 text-xs text-[#F7F7F1] outline-none"
                  />
                  <input
                    value={guestPhone}
                    onChange={(e) => setGuestPhone(e.target.value)}
                    placeholder="WhatsApp number"
                    className="rounded-lg border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-2.5 py-1.5 text-xs text-[#F7F7F1] outline-none"
                  />
                </div>
              </div>
            </div>

            <div className="mt-4 grid gap-2.5 sm:grid-cols-2">
              {STORE_MENU_ITEMS.map((item) => (
                <div
                  key={item.id}
                  className="flex flex-col justify-between rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.025] p-3"
                >
                  <div>
                    <div className="flex items-start justify-between gap-2">
                      <p className="text-xs font-bold text-[#F7F7F1]">{item.name}</p>
                      <span className="text-xs font-extrabold text-[#C7FF2E]">
                        {formatBDT(item.price)}
                      </span>
                    </div>
                    <p className="text-[10px] text-[#C7FF2E]">{item.variant}</p>
                    <p className="mt-1 text-[11px] text-[#6F7780]">{item.desc}</p>
                  </div>
                  <button
                    onClick={() => onQrOrder(item, tableNo, guestName || 'QR Guest', guestPhone)}
                    className="mt-2.5 inline-flex w-full items-center justify-center gap-1 rounded-lg bg-[#C7FF2E] py-1.5 text-[11px] font-bold text-[#0A0A0A] hover:bg-[#d6dde3]"
                  >
                    <ShoppingBag className="h-3 w-3" /> Order ({tableNo})
                  </button>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
