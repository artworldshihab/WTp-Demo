set -e

mkdir -p whatsapp-utility-engine/src/data whatsapp-utility-engine/src/components
cd whatsapp-utility-engine

echo "Creating project configuration..."

cat << 'OPX_EOF' > package.json
{
  "name": "whatsapp-utility-engine",
  "private": true,
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite --host",
    "build": "tsc && vite build",
    "preview": "vite preview --host"
  },
  "dependencies": {
    "lucide-react": "^0.469.0",
    "react": "^18.3.1",
    "react-dom": "^18.3.1"
  },
  "devDependencies": {
    "@types/react": "^18.3.18",
    "@types/react-dom": "^18.3.5",
    "@vitejs/plugin-react": "^4.3.4",
    "autoprefixer": "^10.4.20",
    "postcss": "^8.4.49",
    "tailwindcss": "^3.4.17",
    "typescript": "^5.7.2",
    "vite": "^6.0.5"
  }
}
OPX_EOF

cat << 'OPX_EOF' > tsconfig.json
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "isolatedModules": true,
    "moduleDetection": "force",
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true
  },
  "include": ["src"]
}
OPX_EOF

cat << 'OPX_EOF' > vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: {
    host: true,
    port: 5173,
  },
});
OPX_EOF

cat << 'OPX_EOF' > postcss.config.js
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
OPX_EOF

cat << 'OPX_EOF' > tailwind.config.js
/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Plus Jakarta Sans"', 'Inter', 'system-ui', 'sans-serif'],
      },
      colors: {
        navy: '#0B1220',
        brand: {
          orange: '#FF7A1A',
          teal: '#14B8A6',
        },
      },
      animation: {
        'fade-in-up': 'fadeInUp 0.45s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'slide-in-right': 'slideInRight 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'pulse-soft': 'pulseSoft 3s ease-in-out infinite',
      },
      keyframes: {
        fadeInUp: {
          '0%': { opacity: '0', transform: 'translateY(14px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
        slideInRight: {
          '0%': { opacity: '0', transform: 'translateX(24px)' },
          '100%': { opacity: '1', transform: 'translateX(0)' },
        },
        pulseSoft: {
          '0%, 100%': { opacity: '0.55' },
          '50%': { opacity: '0.9' },
        },
      },
    },
  },
  plugins: [],
};
OPX_EOF

cat << 'OPX_EOF' > index.html
<!doctype html>
<html lang="en" class="dark">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>WhatsApp Utility Engine — by Opareex</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap"
      rel="stylesheet"
    />
  </head>
  <body class="bg-[#0B1220] text-white antialiased selection:bg-[#FF7A1A]/30 selection:text-white">
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
OPX_EOF

echo "Creating source files..."

cat << 'OPX_EOF' > src/vite-env.d.ts
/// <reference types="vite/client" />
OPX_EOF

cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  body {
    background-color: #0b1220;
    color: #ffffff;
    font-family: 'Plus Jakarta Sans', 'Inter', system-ui, sans-serif;
    overflow-x: hidden;
  }
}

.glass-card {
  background: linear-gradient(
    145deg,
    rgba(255, 255, 255, 0.055) 0%,
    rgba(255, 255, 255, 0.02) 100%
  );
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border: 1px solid rgba(255, 255, 255, 0.09);
  box-shadow: 0 20px 50px -20px rgba(0, 0, 0, 0.65);
}

.glass-card-hover {
  transition: transform 0.22s ease, border-color 0.22s ease, box-shadow 0.22s ease;
}
.glass-card-hover:hover {
  transform: translateY(-2px);
  border-color: rgba(255, 122, 26, 0.35);
  box-shadow: 0 24px 60px -24px rgba(255, 122, 26, 0.2);
}

.wa-wallpaper {
  background-color: #0b141a;
  background-image:
    radial-gradient(rgba(255, 255, 255, 0.04) 1px, transparent 1px),
    radial-gradient(rgba(20, 184, 166, 0.035) 1px, transparent 1px);
  background-size: 26px 26px;
  background-position: 0 0, 13px 13px;
}

::-webkit-scrollbar {
  width: 7px;
  height: 7px;
}
::-webkit-scrollbar-track {
  background: #0b1220;
}
::-webkit-scrollbar-thumb {
  background: rgba(255, 255, 255, 0.14);
  border-radius: 999px;
}
::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 122, 26, 0.45);
}
OPX_EOF

cat << 'OPX_EOF' > src/types.ts
export type ViewTab = 'landing' | 'booking' | 'dashboard' | 'queue';

export type BookingStatus = 'Pending' | 'Confirmed' | 'Done' | 'No-show';

export type MessageType =
  | 'confirmation'
  | 'reminder_1d'
  | 'reminder_2h'
  | 'due_reminder'
  | 'review_request';

export type MessageStatus = 'Queued' | 'Sent';

export interface Service {
  id: string;
  name: string;
  price: number;
  durationMin: number;
  category: 'Bridal' | 'Makeup' | 'Hair' | 'Skin';
  description: string;
  popular?: boolean;
}

export interface Booking {
  id: string;
  customerName: string;
  phone: string;
  serviceId: string;
  serviceName: string;
  price: number;
  durationMin: number;
  advanceAmount: number;
  advancePaid: boolean;
  dateKey: string;
  dateLabel: string;
  time: string;
  status: BookingStatus;
  createdAt: string;
  notes?: string;
}

export interface DueItem {
  id: string;
  bookingId?: string;
  customerName: string;
  phone: string;
  serviceName: string;
  amount: number;
  daysOverdue: number;
  lastRemindedAt?: string;
  settled?: boolean;
}

export interface QueuedMessage {
  id: string;
  bookingId?: string;
  dueId?: string;
  type: MessageType;
  customerName: string;
  phone: string;
  scheduledFor: string;
  status: MessageStatus;
  body: string;
  createdAt: string;
  sentAt?: string;
}

export interface ToastItem {
  id: string;
  title: string;
  description?: string;
  variant: 'success' | 'info' | 'warning' | 'error';
}

export interface AppDataSnapshot {
  bookings: Booking[];
  pastDues: DueItem[];
  messages: QueuedMessage[];
}
OPX_EOF

cat << 'OPX_EOF' > src/data/templates.ts
import type { MessageType } from '../types';

export const BUSINESS_PROFILE = {
  name: 'Sparkle Studio',
  area: 'Dhanmondi',
  address: 'House 42, Road 27 (Old), Dhanmondi, Dhaka 1209',
  phone: '+880 1711-000000',
  bkashDisplay: '01XXXXXXXXX',
  reviewLink: 'https://g.page/r/sparkle-studio-dhanmondi/review',
};

export function buildWhatsAppMessage(
  type: MessageType,
  params: {
    name: string;
    service?: string;
    date?: string;
    time?: string;
    amount?: number;
    reviewLink?: string;
  }
): string {
  const {
    name,
    service = 'appointment',
    date = '',
    time = '',
    amount = 0,
    reviewLink = BUSINESS_PROFILE.reviewLink,
  } = params;

  switch (type) {
    case 'confirmation':
      return `Assalamu Alaikum ${name}! Apnar booking confirm hoyeche ✅ ${service}, ${date} ${time} te, Sparkle Studio, Dhanmondi. Advance pathiye slot confirm rakhun. Dhonnobad!`;

    case 'reminder_1d':
      return `Reminder: Agamikal ${time} te apnar ${service} booking ache Sparkle Studio te. Somoy moto ashle amra ready thakbo In Sha Allah.`;

    case 'reminder_2h':
      return `Apnar booking ar 2 ghonta pore (${time}). Location: Dhanmondi. Kono problem hole ei number e janaben.`;

    case 'due_reminder':
      return `Assalamu Alaikum ${name}, apnar ৳${amount.toLocaleString('en-US')} due baki ache. bKash (Personal): ${BUSINESS_PROFILE.bkashDisplay} e pathiye screenshot din, please. Dhonnobad!`;

    case 'review_request':
      return `Dhonnobad ${name}! Service valo lagle Google e ekta choto review dile khub upokar hobe ⭐ ${reviewLink}`;
  }
}

export const MESSAGE_TYPE_META: Record<
  MessageType,
  { label: string; shortLabel: string; badgeClass: string; triggerNote: string }
> = {
  confirmation: {
    label: 'Booking Confirmation',
    shortLabel: 'Confirmation',
    badgeClass: 'bg-teal-500/15 text-teal-300 border-teal-500/30',
    triggerNote: 'Sent immediately on booking',
  },
  reminder_1d: {
    label: '1-Day Reminder',
    shortLabel: '1-Day Before',
    badgeClass: 'bg-sky-500/15 text-sky-300 border-sky-500/30',
    triggerNote: 'Scheduled 24 hours before slot',
  },
  reminder_2h: {
    label: '2-Hour Reminder',
    shortLabel: '2 Hours Before',
    badgeClass: 'bg-indigo-500/15 text-indigo-300 border-indigo-500/30',
    triggerNote: 'Scheduled 2 hours before slot',
  },
  due_reminder: {
    label: 'Due / Payment Reminder',
    shortLabel: 'Due Reminder',
    badgeClass: 'bg-[#FF7A1A]/15 text-orange-300 border-[#FF7A1A]/35',
    triggerNote: 'Triggered from Owner Due List',
  },
  review_request: {
    label: 'Google Review Request',
    shortLabel: 'Review Request',
    badgeClass: 'bg-amber-400/15 text-amber-200 border-amber-400/35',
    triggerNote: 'Triggered when marked Done',
  },
};
OPX_EOF

cat << 'OPX_EOF' > src/data/seed.ts
import type { Booking, DueItem, QueuedMessage, Service } from '../types';
import { buildWhatsAppMessage } from './templates';

export function toDateKey(date: Date): string {
  const y = date.getFullYear();
  const m = String(date.getMonth() + 1).padStart(2, '0');
  const d = String(date.getDate()).padStart(2, '0');
  return `${y}-${m}-${d}`;
}

export function getOffsetDate(offsetDays: number): Date {
  const d = new Date();
  d.setHours(12, 0, 0, 0);
  d.setDate(d.getDate() + offsetDays);
  return d;
}

export function formatShortDate(date: Date): string {
  return date.toLocaleDateString('en-GB', {
    weekday: 'short',
    day: 'numeric',
    month: 'short',
  });
}

export function getNextSevenDays() {
  return Array.from({ length: 7 }, (_, i) => {
    const date = getOffsetDate(i);
    return {
      key: toDateKey(date),
      weekday:
        i === 0
          ? 'Today'
          : i === 1
            ? 'Tomorrow'
            : date.toLocaleDateString('en-GB', { weekday: 'short' }),
      dayNum: date.getDate(),
      month: date.toLocaleDateString('en-GB', { month: 'short' }),
      label: formatShortDate(date),
    };
  });
}

export const TIME_SLOTS: string[] = [
  '10:00 AM',
  '11:00 AM',
  '12:00 PM',
  '01:00 PM',
  '02:00 PM',
  '03:00 PM',
  '04:00 PM',
  '05:00 PM',
  '06:00 PM',
  '07:00 PM',
  '08:00 PM',
];

export const SERVICES: Service[] = [
  {
    id: 'bridal-makeover',
    name: 'Bridal Makeover',
    price: 8500,
    durationMin: 120,
    category: 'Bridal',
    description: 'Signature HD bridal look, hair styling, draping & lash set.',
    popular: true,
  },
  {
    id: 'party-makeup',
    name: 'Party Makeup',
    price: 3500,
    durationMin: 60,
    category: 'Makeup',
    description: 'Soft-glam or evening makeup with blow-dry or light styling.',
    popular: true,
  },
  {
    id: 'hair-spa',
    name: 'Hair Spa',
    price: 1800,
    durationMin: 45,
    category: 'Hair',
    description: 'Deep keratin mask, steam therapy & scalp relaxation massage.',
  },
  {
    id: 'facial',
    name: 'Facial',
    price: 2200,
    durationMin: 60,
    category: 'Skin',
    description: 'Hydrating glow facial with gentle extraction and cooling mask.',
  },
  {
    id: 'haircut',
    name: 'Haircut',
    price: 600,
    durationMin: 30,
    category: 'Hair',
    description: 'Consultation, precision layer/trim cut & fresh blow-dry finish.',
  },
];

export function formatBDT(amount: number): string {
  return `৳${Math.round(amount).toLocaleString('en-US')}`;
}

export function calculateAdvance(price: number): number {
  return Math.max(200, Math.round((price * 0.3) / 100) * 100);
}

export function createSeedData(): {
  bookings: Booking[];
  pastDues: DueItem[];
  messages: QueuedMessage[];
} {
  const today = getOffsetDate(0);
  const tomorrow = getOffsetDate(1);
  const dayAfter = getOffsetDate(2);

  const todayKey = toDateKey(today);
  const tomorrowKey = toDateKey(tomorrow);
  const dayAfterKey = toDateKey(dayAfter);

  const todayLabel = formatShortDate(today);
  const tomorrowLabel = formatShortDate(tomorrow);
  const dayAfterLabel = formatShortDate(dayAfter);

  const bookings: Booking[] = [
    {
      id: 'bk-101',
      customerName: 'Nusrat Jahan',
      phone: '01712-458921',
      serviceId: 'bridal-makeover',
      serviceName: 'Bridal Makeover',
      price: 8500,
      durationMin: 120,
      advanceAmount: 2500,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '10:00 AM',
      status: 'Done',
      createdAt: 'Yesterday, 06:15 PM',
      notes: 'Walima reception look',
    },
    {
      id: 'bk-102',
      customerName: 'Farhana Akter',
      phone: '01819-773402',
      serviceId: 'party-makeup',
      serviceName: 'Party Makeup',
      price: 3500,
      durationMin: 60,
      advanceAmount: 1000,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '12:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 09:40 PM',
    },
    {
      id: 'bk-103',
      customerName: 'Tasnim Chowdhury',
      phone: '01674-229183',
      serviceId: 'hair-spa',
      serviceName: 'Hair Spa',
      price: 1800,
      durationMin: 45,
      advanceAmount: 500,
      advancePaid: false,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '02:00 PM',
      status: 'Pending',
      createdAt: 'Today, 08:30 AM',
    },
    {
      id: 'bk-104',
      customerName: 'Samia Rahman',
      phone: '01911-664512',
      serviceId: 'facial',
      serviceName: 'Facial',
      price: 2200,
      durationMin: 60,
      advanceAmount: 700,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '04:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 04:10 PM',
    },
    {
      id: 'bk-105',
      customerName: 'Maliha Islam',
      phone: '01755-882314',
      serviceId: 'haircut',
      serviceName: 'Haircut',
      price: 600,
      durationMin: 30,
      advanceAmount: 200,
      advancePaid: false,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '06:00 PM',
      status: 'No-show',
      createdAt: '2 days ago',
      notes: 'Did not pick up confirmation call',
    },
    {
      id: 'bk-106',
      customerName: 'Jannatul Ferdous',
      phone: '01730-914277',
      serviceId: 'party-makeup',
      serviceName: 'Party Makeup',
      price: 3500,
      durationMin: 60,
      advanceAmount: 1000,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '07:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 11:05 AM',
    },
    {
      id: 'bk-107',
      customerName: 'Raisa Karim',
      phone: '01842-331908',
      serviceId: 'bridal-makeover',
      serviceName: 'Bridal Makeover',
      price: 8500,
      durationMin: 120,
      advanceAmount: 2500,
      advancePaid: true,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '11:00 AM',
      status: 'Confirmed',
      createdAt: '2 days ago',
      notes: 'Holud morning slot',
    },
    {
      id: 'bk-108',
      customerName: 'Nadia Sultana',
      phone: '01681-547290',
      serviceId: 'facial',
      serviceName: 'Facial',
      price: 2200,
      durationMin: 60,
      advanceAmount: 700,
      advancePaid: false,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '01:00 PM',
      status: 'Pending',
      createdAt: 'Today, 09:20 AM',
    },
    {
      id: 'bk-109',
      customerName: 'Sabrina Haque',
      phone: '01798-203415',
      serviceId: 'hair-spa',
      serviceName: 'Hair Spa',
      price: 1800,
      durationMin: 45,
      advanceAmount: 500,
      advancePaid: true,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '05:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 07:45 PM',
    },
    {
      id: 'bk-110',
      customerName: 'Lamia Tabassum',
      phone: '01925-441802',
      serviceId: 'party-makeup',
      serviceName: 'Party Makeup',
      price: 3500,
      durationMin: 60,
      advanceAmount: 1000,
      advancePaid: false,
      dateKey: dayAfterKey,
      dateLabel: dayAfterLabel,
      time: '03:00 PM',
      status: 'Pending',
      createdAt: 'Today, 10:15 AM',
    },
  ];

  const pastDues: DueItem[] = [
    {
      id: 'due-201',
      customerName: 'Mehzabin Alam',
      phone: '01714-882109',
      serviceName: 'Bridal Makeover (Balance)',
      amount: 3500,
      daysOverdue: 6,
      lastRemindedAt: '3 days ago',
    },
    {
      id: 'due-202',
      customerName: 'Tanjila Noor',
      phone: '01822-391044',
      serviceName: 'Party Makeup + Hair',
      amount: 1800,
      daysOverdue: 3,
    },
    {
      id: 'due-203',
      customerName: 'Afsana Mimi',
      phone: '01679-550132',
      serviceName: 'Facial & Hair Spa',
      amount: 1200,
      daysOverdue: 9,
      lastRemindedAt: '5 days ago',
    },
  ];

  const messages: QueuedMessage[] = [
    {
      id: 'msg-301',
      bookingId: 'bk-102',
      type: 'reminder_2h',
      customerName: 'Farhana Akter',
      phone: '01819-773402',
      scheduledFor: 'Today, 10:00 AM',
      status: 'Queued',
      body: buildWhatsAppMessage('reminder_2h', {
        name: 'Farhana Akter',
        time: '12:00 PM',
      }),
      createdAt: 'Yesterday, 09:40 PM',
    },
    {
      id: 'msg-302',
      bookingId: 'bk-107',
      type: 'reminder_1d',
      customerName: 'Raisa Karim',
      phone: '01842-331908',
      scheduledFor: 'Today, 11:00 AM',
      status: 'Queued',
      body: buildWhatsAppMessage('reminder_1d', {
        name: 'Raisa Karim',
        service: 'Bridal Makeover',
        time: '11:00 AM',
      }),
      createdAt: '2 days ago',
    },
    {
      id: 'msg-303',
      dueId: 'due-202',
      type: 'due_reminder',
      customerName: 'Tanjila Noor',
      phone: '01822-391044',
      scheduledFor: 'Ready to send',
      status: 'Queued',
      body: buildWhatsAppMessage('due_reminder', {
        name: 'Tanjila Noor',
        amount: 1800,
      }),
      createdAt: 'Today, 09:00 AM',
    },
    {
      id: 'msg-304',
      bookingId: 'bk-103',
      type: 'confirmation',
      customerName: 'Tasnim Chowdhury',
      phone: '01674-229183',
      scheduledFor: 'Today, 08:30 AM',
      status: 'Queued',
      body: buildWhatsAppMessage('confirmation', {
        name: 'Tasnim Chowdhury',
        service: 'Hair Spa',
        date: todayLabel,
        time: '02:00 PM',
      }),
      createdAt: 'Today, 08:30 AM',
    },
    {
      id: 'msg-305',
      bookingId: 'bk-101',
      type: 'review_request',
      customerName: 'Nusrat Jahan',
      phone: '01712-458921',
      scheduledFor: 'Today, 12:15 PM',
      status: 'Sent',
      body: buildWhatsAppMessage('review_request', {
        name: 'Nusrat Jahan',
      }),
      createdAt: 'Today, 12:10 PM',
      sentAt: 'Today, 12:15 PM',
    },
  ];

  return { bookings, pastDues, messages };
}

export const FAQ_ITEMS = [
  {
    q: 'Does it work with my existing salon/clinic WhatsApp number?',
    a: 'Yes. We connect via official WhatsApp Business API or approved gateway workflows so your customers keep messaging the same number they already trust.',
  },
  {
    q: 'Can customers see booked slots and avoid double bookings?',
    a: 'Yes. Every confirmed or pending booking locks its date and time slot immediately. You can try this right now in the Public Booking tab above.',
  },
  {
    q: 'Are the WhatsApp reminders in Bangla or English?',
    a: 'You can choose natural Bangla, Banglish (like our Sparkle Studio demo), or English — customized per service and business type.',
  },
  {
    q: 'What businesses is WhatsApp Utility Engine built for?',
    a: 'Beauty salons, dental & medical clinics, diagnostic centers, coaching centers, tutoring batches, and home-service studios across Bangladesh.',
  },
  {
    q: 'How does the ৳9,999 setup work?',
    a: 'We set up your online booking page, service catalog, custom WhatsApp templates, bKash due reminders, and Google review link — ready to take bookings in 3–5 days.',
  },
];
OPX_EOF

cat << 'OPX_EOF' > src/data/repository.ts
import type { AppDataSnapshot } from '../types';
import { createSeedData } from './seed';

/**
 * Local storage backed data layer for v1.
 * Replace these functions with Supabase / REST API calls for production.
 */
const STORAGE_KEY = 'opareex_wa_utility_v1';

export function loadInitialSnapshot(): AppDataSnapshot {
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as AppDataSnapshot;
      if (
        Array.isArray(parsed.bookings) &&
        Array.isArray(parsed.pastDues) &&
        Array.isArray(parsed.messages)
      ) {
        return parsed;
      }
    }
  } catch {
    // Fall back to fresh seed data.
  }
  return createSeedData();
}

export function persistSnapshot(snapshot: AppDataSnapshot): void {
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(snapshot));
  } catch {
    // Safe to ignore storage quota errors in demo mode.
  }
}

export function resetToSeedSnapshot(): AppDataSnapshot {
  const seed = createSeedData();
  persistSnapshot(seed);
  return seed;
}

export function generateId(prefix: string): string {
  return `${prefix}-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 6)}`;
}

export function nowTimeLabel(): string {
  const t = new Date().toLocaleTimeString('en-US', {
    hour: '2-digit',
    minute: '2-digit',
  });
  return `Today, ${t}`;
}
OPX_EOF

cat << 'OPX_EOF' > src/components/Navbar.tsx
import {
  CalendarCheck,
  LayoutDashboard,
  MessageSquareMore,
  Sparkles,
  RotateCcw,
} from 'lucide-react';
import type { ViewTab } from '../types';

interface NavbarProps {
  activeTab: ViewTab;
  onSelectTab: (tab: ViewTab) => void;
  queuedCount: number;
  onResetDemo: () => void;
}

const TABS: {
  id: ViewTab;
  label: string;
  shortLabel: string;
  icon: typeof Sparkles;
}[] = [
  { id: 'landing', label: 'Overview', shortLabel: 'Home', icon: Sparkles },
  { id: 'booking', label: 'Public Booking', shortLabel: 'Book', icon: CalendarCheck },
  { id: 'dashboard', label: 'Owner Dashboard', shortLabel: 'Dashboard', icon: LayoutDashboard },
  { id: 'queue', label: 'Reminder Queue', shortLabel: 'Queue', icon: MessageSquareMore },
];

export function Navbar({ activeTab, onSelectTab, queuedCount, onResetDemo }: NavbarProps) {
  return (
    <header className="sticky top-0 z-40 border-b border-white/10 bg-[#0B1220]/80 backdrop-blur-xl">
      <div className="mx-auto flex max-w-7xl items-center justify-between gap-3 px-4 py-3 sm:px-6">
        <button
          onClick={() => onSelectTab('landing')}
          className="group flex shrink-0 items-center gap-2.5 text-left"
        >
          <div className="relative flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-[#FF7A1A] to-orange-600 shadow-lg shadow-[#FF7A1A]/25">
            <MessageSquareMore className="h-5 w-5 text-white" />
            <span className="absolute -right-0.5 -top-0.5 h-2.5 w-2.5 rounded-full border-2 border-[#0B1220] bg-[#14B8A6]" />
          </div>
          <div className="hidden sm:block">
            <p className="text-sm font-bold leading-none tracking-tight text-white group-hover:text-orange-100">
              WhatsApp Utility Engine
            </p>
            <p className="mt-1 text-[11px] font-medium leading-none text-slate-400">
              by <span className="text-[#14B8A6]">Opareex</span>
            </p>
          </div>
        </button>

        <nav
          aria-label="Primary"
          className="flex items-center gap-1 overflow-x-auto rounded-2xl border border-white/10 bg-white/[0.04] p-1"
        >
          {TABS.map((tab) => {
            const Icon = tab.icon;
            const active = activeTab === tab.id;
            return (
              <button
                key={tab.id}
                onClick={() => onSelectTab(tab.id)}
                className={`relative flex shrink-0 items-center gap-1.5 rounded-xl px-3 py-2 text-xs font-semibold transition-all sm:px-3.5 sm:text-sm ${
                  active
                    ? 'bg-[#FF7A1A] text-white shadow-md shadow-[#FF7A1A]/30'
                    : 'text-slate-300 hover:bg-white/[0.06] hover:text-white'
                }`}
              >
                <Icon className="h-4 w-4 shrink-0" />
                <span className="hidden md:inline">{tab.label}</span>
                <span className="md:hidden">{tab.shortLabel}</span>

                {tab.id === 'queue' && queuedCount > 0 && (
                  <span
                    className={`ml-0.5 inline-flex min-w-[20px] items-center justify-center rounded-full px-1.5 py-0.5 text-[10px] font-bold leading-none ${
                      active
                        ? 'bg-[#0B1220] text-[#14B8A6]'
                        : 'bg-[#14B8A6] text-[#0B1220]'
                    }`}
                  >
                    {queuedCount}
                  </span>
                )}
              </button>
            );
          })}
        </nav>

        <button
          onClick={onResetDemo}
          title="Reset demo seed data"
          className="hidden shrink-0 items-center gap-1.5 rounded-xl border border-white/10 bg-white/[0.04] px-3 py-2 text-xs font-medium text-slate-300 transition hover:border-white/25 hover:bg-white/[0.08] hover:text-white lg:flex"
        >
          <RotateCcw className="h-3.5 w-3.5" />
          Reset Demo
        </button>
      </div>
    </header>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/ToastContainer.tsx
import { CheckCircle2, Info, AlertTriangle, XCircle, X } from 'lucide-react';
import type { ToastItem } from '../types';

interface ToastContainerProps {
  toasts: ToastItem[];
  onDismiss: (id: string) => void;
}

const VARIANT_STYLES: Record<
  ToastItem['variant'],
  { border: string; iconColor: string; Icon: typeof CheckCircle2 }
> = {
  success: {
    border: 'border-[#14B8A6]/40',
    iconColor: 'text-[#14B8A6]',
    Icon: CheckCircle2,
  },
  info: {
    border: 'border-sky-400/40',
    iconColor: 'text-sky-400',
    Icon: Info,
  },
  warning: {
    border: 'border-[#FF7A1A]/40',
    iconColor: 'text-[#FF7A1A]',
    Icon: AlertTriangle,
  },
  error: {
    border: 'border-rose-400/40',
    iconColor: 'text-rose-400',
    Icon: XCircle,
  },
};

export function ToastContainer({ toasts, onDismiss }: ToastContainerProps) {
  if (toasts.length === 0) return null;

  return (
    <div
      aria-live="polite"
      className="pointer-events-none fixed bottom-4 right-4 z-50 flex w-[calc(100vw-2rem)] max-w-sm flex-col gap-2.5"
    >
      {toasts.map((toast) => {
        const { border, iconColor, Icon } = VARIANT_STYLES[toast.variant];
        return (
          <div
            key={toast.id}
            className={`pointer-events-auto animate-slide-in-right flex items-start gap-3 rounded-2xl border ${border} bg-[#0F182B]/95 p-3.5 shadow-2xl shadow-black/60 backdrop-blur-xl`}
          >
            <Icon className={`mt-0.5 h-5 w-5 shrink-0 ${iconColor}`} />
            <div className="min-w-0 flex-1">
              <p className="text-sm font-semibold text-white">{toast.title}</p>
              {toast.description && (
                <p className="mt-0.5 text-xs leading-relaxed text-slate-300">
                  {toast.description}
                </p>
              )}
            </div>
            <button
              onClick={() => onDismiss(toast.id)}
              aria-label="Dismiss notification"
              className="rounded-lg p-1 text-slate-400 transition hover:bg-white/10 hover:text-white"
            >
              <X className="h-4 w-4" />
            </button>
          </div>
        );
      })}
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/WhatsAppMockup.tsx
import { CheckCheck, ShieldCheck, Phone, MoreVertical } from 'lucide-react';

interface WhatsAppMockupProps {
  message: string;
  businessName?: string;
  timestamp?: string;
  secondaryMessage?: string;
  compact?: boolean;
}

export function WhatsAppMockup({
  message,
  businessName = 'Sparkle Studio',
  timestamp = 'Just now',
  secondaryMessage,
  compact = false,
}: WhatsAppMockupProps) {
  return (
    <div
      className={`mx-auto w-full ${
        compact ? 'max-w-[320px]' : 'max-w-[340px]'
      } overflow-hidden rounded-[2rem] border-[6px] border-slate-800/90 bg-[#0B141A] shadow-2xl shadow-black/70 ring-1 ring-white/10`}
    >
      <div className="flex items-center justify-between bg-[#1F2C34] px-3.5 py-2.5">
        <div className="flex items-center gap-2.5">
          <div className="flex h-8 w-8 items-center justify-center rounded-full bg-gradient-to-br from-[#FF7A1A] to-orange-600 text-xs font-bold text-white">
            SS
          </div>
          <div>
            <div className="flex items-center gap-1">
              <p className="text-xs font-semibold text-white">{businessName}</p>
              <ShieldCheck className="h-3.5 w-3.5 text-[#14B8A6]" />
            </div>
            <p className="text-[10px] text-emerald-300/90">Business Account • Auto</p>
          </div>
        </div>
        <div className="flex items-center gap-2 text-slate-300">
          <Phone className="h-3.5 w-3.5" />
          <MoreVertical className="h-3.5 w-3.5" />
        </div>
      </div>

      <div className="wa-wallpaper flex min-h-[200px] flex-col justify-end gap-2.5 p-3.5">
        <div className="mx-auto mb-1 rounded-lg bg-[#182229]/90 px-2.5 py-1 text-[10px] font-medium text-slate-300">
          Today
        </div>

        <div className="max-w-[92%] self-start rounded-2xl rounded-tl-sm bg-[#202C33] px-3 py-2.5 text-[12.5px] leading-relaxed text-[#E9EDEF] shadow-md">
          <p className="whitespace-pre-line">{message}</p>
          <div className="mt-1.5 flex items-center justify-end gap-1 text-[10px] text-slate-400">
            <span>{timestamp}</span>
            <CheckCheck className="h-3.5 w-3.5 text-sky-400" />
          </div>
        </div>

        {secondaryMessage && (
          <div className="max-w-[88%] self-start rounded-2xl rounded-tl-sm border border-[#14B8A6]/20 bg-[#005C4B]/70 px-3 py-2 text-[11.5px] leading-relaxed text-emerald-50 shadow">
            <p>{secondaryMessage}</p>
            <div className="mt-1 flex items-center justify-end gap-1 text-[10px] text-emerald-200/80">
              <span>Queued</span>
              <CheckCheck className="h-3 w-3" />
            </div>
          </div>
        )}
      </div>

      <div className="flex items-center gap-2 bg-[#1F2C34] px-3 py-2">
        <div className="flex-1 rounded-full bg-[#2A3942] px-3 py-1.5 text-[11px] text-slate-400">
          Type a message
        </div>
        <div className="flex h-7 w-7 items-center justify-center rounded-full bg-[#00A884] text-[10px] font-bold text-white">
          WA
        </div>
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/LandingView.tsx
import { useState } from 'react';
import {
  ArrowRight,
  BellRing,
  CalendarCheck,
  Check,
  ChevronDown,
  LayoutDashboard,
  PhoneMissed,
  Star,
  UserX,
  Wallet,
  ExternalLink,
  MessageSquareMore,
  Sparkles,
} from 'lucide-react';
import type { ViewTab } from '../types';
import { FAQ_ITEMS } from '../data/seed';
import { buildWhatsAppMessage } from '../data/templates';
import { WhatsAppMockup } from './WhatsAppMockup';

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onDemoRequest: () => void;
}

const PROBLEMS = [
  {
    icon: PhoneMissed,
    title: 'Missed calls lose bookings',
    desc: 'While serving a client or teaching a batch, incoming calls go unanswered and customers move to the next shop.',
    stat: 'Lost leads',
  },
  {
    icon: UserX,
    title: 'Sudden no-shows waste slots',
    desc: 'Without timely reminders, clients forget appointments and prime evening slots stay empty.',
    stat: 'Empty chairs',
  },
  {
    icon: Wallet,
    title: 'Forgotten dues pile up',
    desc: 'Chasing partial payments awkwardly on phone calls eats hours every week and hurts cash flow.',
    stat: 'Unpaid balances',
  },
  {
    icon: Star,
    title: 'Zero Google reviews',
    desc: 'Happy clients leave without reviewing simply because nobody sends them the direct link at the right moment.',
    stat: 'Low local trust',
  },
];

const FEATURES = [
  {
    icon: CalendarCheck,
    title: 'Online Booking Page',
    desc: 'Branded 24/7 page with service prices, durations, live slot conflict protection, and mobile-first UX.',
    accent: 'from-[#FF7A1A]/20 to-orange-500/5 border-[#FF7A1A]/25 text-[#FF7A1A]',
  },
  {
    icon: BellRing,
    title: 'WhatsApp Reminders',
    desc: 'Automatic confirmation, 1-day before, and 2-hour before reminders sent in natural Bangla/Banglish.',
    accent: 'from-[#14B8A6]/20 to-teal-500/5 border-[#14B8A6]/25 text-[#14B8A6]',
  },
  {
    icon: Wallet,
    title: 'Due Collection',
    desc: 'Track overdue amounts and fire polite bKash payment reminders with one tap from the owner dashboard.',
    accent: 'from-amber-400/20 to-amber-500/5 border-amber-400/25 text-amber-300',
  },
  {
    icon: Star,
    title: 'Review Requests',
    desc: 'Mark a service as Done and automatically send your direct Google review link while satisfaction is highest.',
    accent: 'from-sky-400/20 to-sky-500/5 border-sky-400/25 text-sky-300',
  },
  {
    icon: LayoutDashboard,
    title: 'Owner Dashboard',
    desc: 'See today’s bookings, confirmed count, advance collected (৳), due remaining (৳), and no-shows at a glance.',
    accent: 'from-indigo-400/20 to-indigo-500/5 border-indigo-400/25 text-indigo-300',
  },
];

export function LandingView({ onNavigate, onDemoRequest }: LandingViewProps) {
  const [openFaq, setOpenFaq] = useState<number | null>(0);

  const sampleConfirm = buildWhatsAppMessage('confirmation', {
    name: 'Nusrat',
    service: 'Bridal Makeover',
    date: 'Tomorrow',
    time: '04:00 PM',
  });

  const sampleReminder = buildWhatsAppMessage('reminder_2h', {
    name: 'Nusrat',
    time: '04:00 PM',
  });

  return (
    <div className="relative overflow-hidden">
      <div className="pointer-events-none absolute -top-24 left-1/2 h-[420px] w-[760px] -translate-x-1/2 rounded-full bg-[#FF7A1A]/15 blur-[120px] animate-pulse-soft" />
      <div className="pointer-events-none absolute right-0 top-[360px] h-[340px] w-[420px] rounded-full bg-[#14B8A6]/12 blur-[120px]" />

      <section className="relative mx-auto max-w-7xl px-4 pb-16 pt-12 sm:px-6 lg:pb-24 lg:pt-16">
        <div className="grid items-center gap-12 lg:grid-cols-12">
          <div className="animate-fade-in-up lg:col-span-7">
            <div className="inline-flex items-center gap-2 rounded-full border border-[#14B8A6]/30 bg-[#14B8A6]/10 px-3.5 py-1.5 text-xs font-semibold text-[#14B8A6]">
              <Sparkles className="h-3.5 w-3.5" />
              Built for Bangladesh • Salons, Clinics & Coaching Centers
            </div>

            <h1 className="mt-5 text-4xl font-extrabold leading-[1.1] tracking-tight text-white sm:text-5xl lg:text-6xl">
              Booking, reminder, due —{' '}
              <span className="bg-gradient-to-r from-[#FF7A1A] via-orange-400 to-[#14B8A6] bg-clip-text text-transparent">
                sob WhatsApp e automatic.
              </span>
            </h1>

            <p className="mt-5 max-w-2xl text-base leading-relaxed text-slate-300 sm:text-lg">
              Stop losing appointments to missed calls, forgotten dues, and silent no-shows.
              Customers book online in 30 seconds — and WhatsApp automatically sends confirmations,
              reminders, bKash due alerts, and Google review requests.
            </p>

            <div className="mt-8 flex flex-wrap items-center gap-3.5">
              <button
                onClick={() => onNavigate('booking')}
                className="group inline-flex items-center gap-2 rounded-2xl bg-[#FF7A1A] px-6 py-3.5 text-sm font-bold text-white shadow-xl shadow-[#FF7A1A]/30 transition hover:bg-orange-500"
              >
                Try Live Booking Demo
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-0.5" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="inline-flex items-center gap-2 rounded-2xl border border-white/15 bg-white/[0.05] px-6 py-3.5 text-sm font-semibold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/10"
              >
                Open Owner Dashboard
              </button>
            </div>

            <div className="mt-8 flex flex-wrap items-center gap-x-6 gap-y-2 text-xs font-medium text-slate-400">
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Bangla / Banglish templates
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> bKash due reminders
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Slot conflict prevention
              </span>
            </div>
          </div>

          <div className="lg:col-span-5">
            <div className="relative">
              <div className="pointer-events-none absolute -inset-4 rounded-[2.5rem] bg-gradient-to-tr from-[#FF7A1A]/20 via-transparent to-[#14B8A6]/20 blur-2xl" />
              <div className="relative">
                <WhatsAppMockup
                  message={sampleConfirm}
                  secondaryMessage={sampleReminder}
                  timestamp="03:12 PM"
                />
                <div className="mt-3 flex items-center justify-center gap-2 text-xs text-slate-400">
                  <span className="h-2 w-2 rounded-full bg-[#14B8A6]" />
                  Live preview: Sparkle Studio, Dhanmondi
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              The Problem
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Every missed follow-up quietly leaks revenue
            </h2>
            <p className="mt-2 text-sm text-slate-400 sm:text-base">
              Manual notebooks and Messenger chats cannot keep up during peak hours.
            </p>
          </div>

          <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {PROBLEMS.map((p) => {
              const Icon = p.icon;
              return (
                <div key={p.title} className="glass-card rounded-2xl p-5">
                  <div className="flex items-center justify-between">
                    <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-rose-500/15 text-rose-300">
                      <Icon className="h-5 w-5" />
                    </div>
                    <span className="rounded-full bg-white/[0.06] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-wide text-slate-300">
                      {p.stat}
                    </span>
                  </div>
                  <h3 className="mt-4 text-base font-bold text-white">{p.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed text-slate-400">{p.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
        <div className="flex flex-col items-start justify-between gap-4 sm:flex-row sm:items-end">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
              Everything Automated
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              One lightweight engine for bookings, reminders & dues
            </h2>
          </div>
          <button
            onClick={() => onNavigate('queue')}
            className="inline-flex items-center gap-1.5 text-sm font-semibold text-[#14B8A6] transition hover:text-teal-300"
          >
            Inspect WhatsApp Queue <ArrowRight className="h-4 w-4" />
          </button>
        </div>

        <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {FEATURES.map((f) => {
            const Icon = f.icon;
            return (
              <div
                key={f.title}
                className="glass-card glass-card-hover flex flex-col rounded-2xl p-6"
              >
                <div
                  className={`flex h-11 w-11 items-center justify-center rounded-xl border bg-gradient-to-br ${f.accent}`}
                >
                  <Icon className="h-5 w-5" />
                </div>
                <h3 className="mt-4 text-lg font-bold text-white">{f.title}</h3>
                <p className="mt-2 text-sm leading-relaxed text-slate-400">{f.desc}</p>
              </div>
            );
          })}

          <button
            onClick={() => onNavigate('booking')}
            className="group flex flex-col items-start justify-between rounded-2xl border border-dashed border-[#FF7A1A]/40 bg-[#FF7A1A]/[0.06] p-6 text-left transition hover:bg-[#FF7A1A]/[0.11]"
          >
            <div>
              <span className="inline-flex items-center gap-1.5 rounded-full bg-[#FF7A1A]/20 px-2.5 py-1 text-[11px] font-semibold text-orange-200">
                <MessageSquareMore className="h-3.5 w-3.5" /> Interactive Walkthrough
              </span>
              <h3 className="mt-4 text-lg font-bold text-white">
                Test the full client flow now
              </h3>
              <p className="mt-1.5 text-sm text-slate-300">
                Book a service on Sparkle Studio, watch the slot lock, check your dashboard stats,
                and send queued WhatsApp messages.
              </p>
            </div>
            <span className="mt-5 inline-flex items-center gap-1.5 text-sm font-bold text-[#FF7A1A]">
              Start Walkthrough
              <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
            </span>
          </button>
        </div>
      </section>

      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              Transparent Pricing
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Simple plans. No hidden contracts.
            </h2>
            <p className="mt-2 text-sm text-slate-400">
              See your own business running inside a live demo before you pay anything.
            </p>
          </div>

          <div className="mx-auto mt-10 grid max-w-4xl gap-6 md:grid-cols-2">
            <div className="glass-card relative flex flex-col rounded-2xl border-[#FF7A1A]/45 p-7 ring-1 ring-[#FF7A1A]/25">
              <div className="inline-flex w-fit items-center rounded-full bg-[#FF7A1A] px-3 py-1 text-[11px] font-bold uppercase tracking-wide text-white">
                Bangladesh Plan
              </div>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">৳9,999</span>
                  <span className="text-sm font-medium text-slate-400">one-time setup</span>
                </div>
                <p className="mt-1.5 text-lg font-bold text-[#14B8A6]">
                  + ৳1,499 <span className="text-sm font-medium text-slate-300">/ month</span>
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-3 text-sm text-slate-300">
                {[
                  'Custom online booking page for your brand',
                  'Bangla / Banglish WhatsApp templates',
                  'Confirmation, 1-day & 2-hour reminders',
                  'bKash due reminder workflow',
                  'Google review automation + Owner Dashboard',
                  'Setup & onboarding support by Opareex',
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{item}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onDemoRequest}
                className="mt-7 w-full rounded-xl bg-[#FF7A1A] py-3.5 text-sm font-bold text-white shadow-lg shadow-[#FF7A1A]/25 transition hover:bg-orange-500"
              >
                Free Demo First
              </button>
            </div>

            <div className="glass-card flex flex-col rounded-2xl p-7">
              <div className="inline-flex w-fit items-center rounded-full border border-[#14B8A6]/40 bg-[#14B8A6]/15 px-3 py-1 text-[11px] font-bold uppercase tracking-wide text-[#14B8A6]">
                International
              </div>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">$29</span>
                  <span className="text-sm font-medium text-slate-400">/ month</span>
                </div>
                <p className="mt-1.5 text-sm text-slate-400">
                  For global salons, clinics & service studios
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-3 text-sm text-slate-300">
                {[
                  'Everything in the Bangladesh plan',
                  'English & multilingual WhatsApp templates',
                  'Local currency formatting & timezone support',
                  'Priority webhook & API integration option',
                  'Self-serve dashboard & review tracking',
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{item}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onDemoRequest}
                className="mt-7 w-full rounded-xl border border-white/15 bg-white/[0.06] py-3.5 text-sm font-bold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/15"
              >
                Free Demo First
              </button>
            </div>
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-4xl px-4 py-16 sm:px-6">
        <div className="text-center">
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">FAQ</p>
          <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
            Common questions from owners
          </h2>
        </div>

        <div className="mt-8 space-y-3">
          {FAQ_ITEMS.map((item, idx) => {
            const isOpen = openFaq === idx;
            return (
              <div key={item.q} className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(isOpen ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-5 py-4 text-left"
                >
                  <span className="text-sm font-semibold text-white sm:text-base">{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 text-slate-400 transition-transform ${
                      isOpen ? 'rotate-180 text-[#FF7A1A]' : ''
                    }`}
                  />
                </button>
                {isOpen && (
                  <div className="border-t border-white/5 px-5 pb-4 pt-3 text-sm leading-relaxed text-slate-300">
                    {item.a}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      <footer className="border-t border-white/10 bg-[#080E1A]">
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-4 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div>
            <p className="text-sm font-bold text-white">
              WhatsApp Utility Engine{' '}
              <span className="font-medium text-slate-400">by Opareex</span>
            </p>
            <p className="mt-0.5 text-xs text-slate-500">
              Booking, reminder, due — automated for service businesses in Bangladesh.
            </p>
          </div>
          <div className="flex flex-wrap items-center justify-center gap-4 text-xs text-slate-400">
            <a
              href="https://opareex.vercel.app"
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 font-semibold text-[#14B8A6] transition hover:text-teal-300"
            >
              opareex.vercel.app <ExternalLink className="h-3.5 w-3.5" />
            </a>
            <span className="text-slate-600">•</span>
            <span>© {new Date().getFullYear()} Opareex</span>
          </div>
        </div>
      </footer>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/BookingView.tsx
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
OPX_EOF

cat << 'OPX_EOF' > src/components/DashboardView.tsx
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
OPX_EOF

cat << 'OPX_EOF' > src/components/QueueView.tsx
import { useMemo, useState } from 'react';
import {
  CheckCheck,
  Clock,
  Send,
  MessageSquareMore,
  SendHorizontal,
  ShieldCheck,
} from 'lucide-react';
import type { MessageStatus, MessageType, QueuedMessage } from '../types';
import { MESSAGE_TYPE_META } from '../data/templates';

interface QueueViewProps {
  messages: QueuedMessage[];
  onSendMessage: (id: string) => void;
  onSendAllQueued: () => void;
}

export function QueueView({ messages, onSendMessage, onSendAllQueued }: QueueViewProps) {
  const [statusFilter, setStatusFilter] = useState<'All' | MessageStatus>('All');
  const [typeFilter, setTypeFilter] = useState<'All' | MessageType>('All');

  const queuedCount = useMemo(
    () => messages.filter((m) => m.status === 'Queued').length,
    [messages]
  );
  const sentCount = messages.length - queuedCount;

  const filtered = useMemo(() => {
    return messages
      .filter((m) => statusFilter === 'All' || m.status === statusFilter)
      .filter((m) => typeFilter === 'All' || m.type === typeFilter);
  }, [messages, statusFilter, typeFilter]);

  return (
    <div className="mx-auto max-w-6xl px-4 py-8 sm:px-6">
      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
            WhatsApp Automation Queue
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">
            Reminder & Message Queue
          </h1>
          <p className="mt-1 text-sm text-slate-400">
            Preview every automated Banglish message before dispatch. Mock sending marks messages
            as Sent instantly.
          </p>
        </div>

        <button
          onClick={onSendAllQueued}
          disabled={queuedCount === 0}
          className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl bg-[#14B8A6] px-4 py-2.5 text-sm font-bold text-[#0B1220] shadow-lg shadow-[#14B8A6]/20 transition hover:bg-teal-400 disabled:cursor-not-allowed disabled:opacity-40"
        >
          <SendHorizontal className="h-4 w-4" />
          Send All Queued ({queuedCount})
        </button>
      </div>

      <div className="glass-card mt-6 flex flex-col gap-3 rounded-2xl p-4 sm:flex-row sm:items-center sm:justify-between">
        <div className="flex flex-wrap items-center gap-2">
          {(['All', 'Queued', 'Sent'] as const).map((status) => {
            const count =
              status === 'All'
                ? messages.length
                : status === 'Queued'
                  ? queuedCount
                  : sentCount;
            return (
              <button
                key={status}
                onClick={() => setStatusFilter(status)}
                className={`rounded-full border px-3.5 py-1.5 text-xs font-semibold transition ${
                  statusFilter === status
                    ? 'border-[#FF7A1A] bg-[#FF7A1A] text-white'
                    : 'border-white/10 bg-white/[0.03] text-slate-300 hover:bg-white/[0.08]'
                }`}
              >
                {status} ({count})
              </button>
            );
          })}
        </div>

        <select
          value={typeFilter}
          onChange={(e) => setTypeFilter(e.target.value as 'All' | MessageType)}
          aria-label="Filter by message type"
          className="rounded-xl border border-white/15 bg-[#0B1220] px-3 py-2 text-xs font-medium text-slate-200 outline-none focus:border-[#14B8A6]"
        >
          <option value="All">All Message Types</option>
          {(Object.keys(MESSAGE_TYPE_META) as MessageType[]).map((type) => (
            <option key={type} value={type}>
              {MESSAGE_TYPE_META[type].label}
            </option>
          ))}
        </select>
      </div>

      <div className="mt-6 space-y-4">
        {filtered.length === 0 ? (
          <div className="glass-card rounded-2xl py-14 text-center">
            <MessageSquareMore className="mx-auto h-10 w-10 text-slate-500" />
            <p className="mt-3 text-sm font-semibold text-slate-300">No messages in this filter.</p>
          </div>
        ) : (
          filtered.map((msg) => {
            const meta = MESSAGE_TYPE_META[msg.type];
            const isSent = msg.status === 'Sent';

            return (
              <div
                key={msg.id}
                className="glass-card animate-fade-in-up overflow-hidden rounded-2xl p-5"
              >
                <div className="grid gap-5 lg:grid-cols-12 lg:items-center">
                  <div className="lg:col-span-5">
                    <div className="flex flex-wrap items-center gap-2">
                      <span
                        className={`inline-flex items-center rounded-full border px-2.5 py-0.5 text-[11px] font-bold ${meta.badgeClass}`}
                      >
                        {meta.label}
                      </span>
                      <span
                        className={`inline-flex items-center gap-1 rounded-full px-2.5 py-0.5 text-[11px] font-bold ${
                          isSent
                            ? 'bg-emerald-500/15 text-emerald-300'
                            : 'bg-[#FF7A1A]/15 text-orange-200'
                        }`}
                      >
                        {isSent ? (
                          <>
                            <CheckCheck className="h-3.5 w-3.5" /> Sent
                          </>
                        ) : (
                          <>
                            <Clock className="h-3 w-3" /> Queued
                          </>
                        )}
                      </span>
                    </div>

                    <div className="mt-3">
                      <p className="text-base font-bold text-white">{msg.customerName}</p>
                      <p className="text-xs text-slate-400">WhatsApp: {msg.phone}</p>
                    </div>

                    <div className="mt-3 space-y-1 text-xs text-slate-400">
                      <p>
                        Scheduled:{' '}
                        <span className="font-medium text-slate-200">{msg.scheduledFor}</span>
                      </p>
                      <p className="text-[11px] text-slate-500">{meta.triggerNote}</p>
                      {isSent && msg.sentAt && (
                        <p className="text-[11px] text-emerald-300/90">Dispatched: {msg.sentAt}</p>
                      )}
                    </div>

                    <div className="mt-4">
                      {isSent ? (
                        <span className="inline-flex items-center gap-1.5 rounded-xl border border-emerald-500/25 bg-emerald-500/10 px-3.5 py-2 text-xs font-semibold text-emerald-300">
                          <CheckCheck className="h-4 w-4" /> Delivered (Mock)
                        </span>
                      ) : (
                        <button
                          onClick={() => onSendMessage(msg.id)}
                          className="inline-flex items-center gap-2 rounded-xl bg-[#FF7A1A] px-4 py-2 text-xs font-bold text-white shadow-md shadow-[#FF7A1A]/25 transition hover:bg-orange-500"
                        >
                          <Send className="h-3.5 w-3.5" />
                          Send Now
                        </button>
                      )}
                    </div>
                  </div>

                  <div className="lg:col-span-7">
                    <div className="wa-wallpaper rounded-2xl border border-white/10 p-4">
                      <div className="mb-2 flex items-center gap-1.5 text-[10px] font-semibold uppercase tracking-wide text-slate-400">
                        <ShieldCheck className="h-3.5 w-3.5 text-[#14B8A6]" />
                        Sparkle Studio • WhatsApp Preview
                      </div>
                      <div
                        className={`max-w-[95%] rounded-2xl rounded-tl-sm px-3.5 py-2.5 text-[13px] leading-relaxed shadow ${
                          isSent
                            ? 'bg-[#005C4B]/90 text-emerald-50'
                            : 'bg-[#202C33] text-[#E9EDEF]'
                        }`}
                      >
                        <p>{msg.body}</p>
                        <div className="mt-1.5 flex items-center justify-end gap-1 text-[10px] opacity-75">
                          <span>{isSent ? msg.sentAt || 'Sent' : msg.scheduledFor}</span>
                          <CheckCheck
                            className={`h-3.5 w-3.5 ${isSent ? 'text-sky-300' : 'text-slate-400'}`}
                          />
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            );
          })
        )}
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/App.tsx
import { useCallback, useEffect, useMemo, useState } from 'react';
import type {
  Booking,
  DueItem,
  QueuedMessage,
  Service,
  ToastItem,
  ViewTab,
} from './types';
import { calculateAdvance, formatBDT } from './data/seed';
import { buildWhatsAppMessage } from './data/templates';
import {
  generateId,
  loadInitialSnapshot,
  nowTimeLabel,
  persistSnapshot,
  resetToSeedSnapshot,
} from './data/repository';
import { Navbar } from './components/Navbar';
import { LandingView } from './components/LandingView';
import { BookingView } from './components/BookingView';
import { DashboardView } from './components/DashboardView';
import { QueueView } from './components/QueueView';
import { ToastContainer } from './components/ToastContainer';

export function App() {
  const initial = useMemo(() => loadInitialSnapshot(), []);

  const [activeTab, setActiveTab] = useState<ViewTab>('landing');
  const [bookings, setBookings] = useState<Booking[]>(initial.bookings);
  const [pastDues, setPastDues] = useState<DueItem[]>(initial.pastDues);
  const [messages, setMessages] = useState<QueuedMessage[]>(initial.messages);
  const [toasts, setToasts] = useState<ToastItem[]>([]);

  useEffect(() => {
    persistSnapshot({ bookings, pastDues, messages });
  }, [bookings, pastDues, messages]);

  const dismissToast = useCallback((id: string) => {
    setToasts((prev) => prev.filter((t) => t.id !== id));
  }, []);

  const pushToast = useCallback(
    (title: string, description?: string, variant: ToastItem['variant'] = 'success') => {
      const id = generateId('toast');
      setToasts((prev) => [...prev.slice(-3), { id, title, description, variant }]);
      window.setTimeout(() => {
        setToasts((prev) => prev.filter((t) => t.id !== id));
      }, 4200);
    },
    []
  );

  const queuedCount = useMemo(
    () => messages.filter((m) => m.status === 'Queued').length,
    [messages]
  );

  const handleSelectTab = (tab: ViewTab) => {
    setActiveTab(tab);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleDemoRequest = () => {
    pushToast(
      'Demo mode ready!',
      'Try booking a slot on Sparkle Studio or managing bookings in the Owner Dashboard.',
      'info'
    );
    handleSelectTab('booking');
  };

  const handleResetDemo = () => {
    const fresh = resetToSeedSnapshot();
    setBookings(fresh.bookings);
    setPastDues(fresh.pastDues);
    setMessages(fresh.messages);
    pushToast('Demo data reset', 'Restored fresh Sparkle Studio sample bookings and queue.', 'info');
  };

  const handleConfirmBooking = (input: {
    service: Service;
    dateKey: string;
    dateLabel: string;
    time: string;
    customerName: string;
    phone: string;
  }) => {
    const bookingId = generateId('bk');
    const createdAt = nowTimeLabel();
    const newBooking: Booking = {
      id: bookingId,
      customerName: input.customerName,
      phone: input.phone,
      serviceId: input.service.id,
      serviceName: input.service.name,
      price: input.service.price,
      durationMin: input.service.durationMin,
      advanceAmount: calculateAdvance(input.service.price),
      advancePaid: false,
      dateKey: input.dateKey,
      dateLabel: input.dateLabel,
      time: input.time,
      status: 'Pending',
      createdAt,
    };

    const confirmationText = buildWhatsAppMessage('confirmation', {
      name: input.customerName,
      service: input.service.name,
      date: input.dateLabel,
      time: input.time,
    });

    const reminder1dText = buildWhatsAppMessage('reminder_1d', {
      name: input.customerName,
      service: input.service.name,
      time: input.time,
    });

    const reminder2hText = buildWhatsAppMessage('reminder_2h', {
      name: input.customerName,
      time: input.time,
    });

    const newMessages: QueuedMessage[] = [
      {
        id: generateId('msg'),
        bookingId,
        type: 'confirmation',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: 'Immediate',
        status: 'Queued',
        body: confirmationText,
        createdAt,
      },
      {
        id: generateId('msg'),
        bookingId,
        type: 'reminder_1d',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `1 day before ${input.time}`,
        status: 'Queued',
        body: reminder1dText,
        createdAt,
      },
      {
        id: generateId('msg'),
        bookingId,
        type: 'reminder_2h',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `2 hrs before ${input.time} (${input.dateLabel})`,
        status: 'Queued',
        body: reminder2hText,
        createdAt,
      },
    ];

    setBookings((prev) => [newBooking, ...prev]);
    setMessages((prev) => [...newMessages, ...prev]);

    pushToast(
      `Booking confirmed for ${input.customerName}`,
      `${input.service.name} on ${input.dateLabel} at ${input.time}. 3 WhatsApp messages queued.`,
      'success'
    );

    return { booking: newBooking, confirmationText, queuedCount: newMessages.length };
  };

  const handleConfirmStatus = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;
    setBookings((prev) => prev.map((b) => (b.id === id ? { ...b, status: 'Confirmed' } : b)));
    pushToast('Booking confirmed', `${target.customerName}'s slot is now confirmed.`, 'success');
  };

  const handleMarkAdvancePaid = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;
    setBookings((prev) =>
      prev.map((b) =>
        b.id === id
          ? {
              ...b,
              advancePaid: true,
              status: b.status === 'Pending' ? 'Confirmed' : b.status,
            }
          : b
      )
    );
    pushToast(
      'Advance payment recorded',
      `${formatBDT(target.advanceAmount)} marked paid for ${target.customerName}.`,
      'success'
    );
  };

  const handleMarkDone = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;

    setBookings((prev) => prev.map((b) => (b.id === id ? { ...b, status: 'Done' } : b)));

    const alreadyQueued = messages.some(
      (m) => m.bookingId === id && m.type === 'review_request'
    );

    if (!alreadyQueued) {
      const reviewMsg: QueuedMessage = {
        id: generateId('msg'),
        bookingId: id,
        type: 'review_request',
        customerName: target.customerName,
        phone: target.phone,
        scheduledFor: 'Send now (post-service)',
        status: 'Queued',
        body: buildWhatsAppMessage('review_request', { name: target.customerName }),
        createdAt: nowTimeLabel(),
      };
      setMessages((prev) => [reviewMsg, ...prev]);
      pushToast(
        'Marked Done + Review queued ⭐',
        `Google review request for ${target.customerName} added to Reminder Queue.`,
        'info'
      );
    } else {
      pushToast('Booking marked Done', `${target.customerName}'s service is complete.`, 'success');
    }
  };

  const handleMarkNoShow = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;
    setBookings((prev) => prev.map((b) => (b.id === id ? { ...b, status: 'No-show' } : b)));
    pushToast(
      'Marked as No-show',
      `${target.time} slot on ${target.dateLabel} is now reopened for booking.`,
      'warning'
    );
  };

  const handleSendDueReminder = (due: DueItem) => {
    const createdAt = nowTimeLabel();
    const dueMsg: QueuedMessage = {
      id: generateId('msg'),
      dueId: due.id,
      bookingId: due.bookingId,
      type: 'due_reminder',
      customerName: due.customerName,
      phone: due.phone,
      scheduledFor: 'Ready to send',
      status: 'Queued',
      body: buildWhatsAppMessage('due_reminder', {
        name: due.customerName,
        amount: due.amount,
      }),
      createdAt,
    };

    setMessages((prev) => [dueMsg, ...prev]);
    setPastDues((prev) =>
      prev.map((d) => (d.id === due.id ? { ...d, lastRemindedAt: createdAt } : d))
    );

    pushToast(
      'Due reminder queued',
      `bKash payment reminder for ${formatBDT(due.amount)} queued for ${due.customerName}.`,
      'warning'
    );
  };

  const handleSendMessage = (id: string) => {
    const target = messages.find((m) => m.id === id);
    if (!target || target.status === 'Sent') return;
    const sentAt = nowTimeLabel();
    setMessages((prev) =>
      prev.map((m) => (m.id === id ? { ...m, status: 'Sent', sentAt } : m))
    );
    pushToast(
      'WhatsApp message sent (mock)',
      `Delivered to ${target.customerName} (${target.phone}).`,
      'success'
    );
  };

  const handleSendAllQueued = () => {
    const count = messages.filter((m) => m.status === 'Queued').length;
    if (count === 0) return;
    const sentAt = nowTimeLabel();
    setMessages((prev) =>
      prev.map((m) => (m.status === 'Queued' ? { ...m, status: 'Sent', sentAt } : m))
    );
    pushToast(
      `${count} message${count > 1 ? 's' : ''} sent (mock)`,
      'All queued WhatsApp messages are now marked as Sent.',
      'success'
    );
  };

  return (
    <div className="min-h-screen bg-[#0B1220] text-white">
      <Navbar
        activeTab={activeTab}
        onSelectTab={handleSelectTab}
        queuedCount={queuedCount}
        onResetDemo={handleResetDemo}
      />

      <main className="pb-14">
        {activeTab === 'landing' && (
          <LandingView onNavigate={handleSelectTab} onDemoRequest={handleDemoRequest} />
        )}
        {activeTab === 'booking' && (
          <BookingView
            bookings={bookings}
            onConfirmBooking={handleConfirmBooking}
            onGoToQueue={() => handleSelectTab('queue')}
            onGoToDashboard={() => handleSelectTab('dashboard')}
          />
        )}
        {activeTab === 'dashboard' && (
          <DashboardView
            bookings={bookings}
            pastDues={pastDues}
            onConfirm={handleConfirmStatus}
            onMarkAdvancePaid={handleMarkAdvancePaid}
            onMarkDone={handleMarkDone}
            onMarkNoShow={handleMarkNoShow}
            onSendDueReminder={handleSendDueReminder}
          />
        )}
        {activeTab === 'queue' && (
          <QueueView
            messages={messages}
            onSendMessage={handleSendMessage}
            onSendAllQueued={handleSendAllQueued}
          />
        )}
      </main>

      <ToastContainer toasts={toasts} onDismiss={dismissToast} />
    </div>
  );
}

export default App;
OPX_EOF

cat << 'OPX_EOF' > src/main.tsx
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import App from './App';
import './index.css';

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>
);
OPX_EOF

echo "Installing dependencies..."
npm install

echo "All files created successfully! Starting dev server on port 5173..."
npm run dev
MASTER_EOFcat << 'MASTER_EOF' > setup.sh && bash setup.sh
set -e

mkdir -p whatsapp-utility-engine/src/data whatsapp-utility-engine/src/components
cd whatsapp-utility-engine

echo "Creating project configuration..."

cat << 'OPX_EOF' > package.json
{
  "name": "whatsapp-utility-engine",
  "private": true,
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite --host",
    "build": "tsc && vite build",
    "preview": "vite preview --host"
  },
  "dependencies": {
    "lucide-react": "^0.469.0",
    "react": "^18.3.1",
    "react-dom": "^18.3.1"
  },
  "devDependencies": {
    "@types/react": "^18.3.18",
    "@types/react-dom": "^18.3.5",
    "@vitejs/plugin-react": "^4.3.4",
    "autoprefixer": "^10.4.20",
    "postcss": "^8.4.49",
    "tailwindcss": "^3.4.17",
    "typescript": "^5.7.2",
    "vite": "^6.0.5"
  }
}
OPX_EOF

cat << 'OPX_EOF' > tsconfig.json
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "isolatedModules": true,
    "moduleDetection": "force",
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true
  },
  "include": ["src"]
}
OPX_EOF

cat << 'OPX_EOF' > vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  server: {
    host: true,
    port: 5173,
  },
});
OPX_EOF

cat << 'OPX_EOF' > postcss.config.js
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
OPX_EOF

cat << 'OPX_EOF' > tailwind.config.js
/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Plus Jakarta Sans"', 'Inter', 'system-ui', 'sans-serif'],
      },
      colors: {
        navy: '#0B1220',
        brand: {
          orange: '#FF7A1A',
          teal: '#14B8A6',
        },
      },
      animation: {
        'fade-in-up': 'fadeInUp 0.45s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'slide-in-right': 'slideInRight 0.35s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'pulse-soft': 'pulseSoft 3s ease-in-out infinite',
      },
      keyframes: {
        fadeInUp: {
          '0%': { opacity: '0', transform: 'translateY(14px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
        slideInRight: {
          '0%': { opacity: '0', transform: 'translateX(24px)' },
          '100%': { opacity: '1', transform: 'translateX(0)' },
        },
        pulseSoft: {
          '0%, 100%': { opacity: '0.55' },
          '50%': { opacity: '0.9' },
        },
      },
    },
  },
  plugins: [],
};
OPX_EOF

cat << 'OPX_EOF' > index.html
<!doctype html>
<html lang="en" class="dark">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>WhatsApp Utility Engine — by Opareex</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap"
      rel="stylesheet"
    />
  </head>
  <body class="bg-[#0B1220] text-white antialiased selection:bg-[#FF7A1A]/30 selection:text-white">
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
OPX_EOF

echo "Creating source files..."

cat << 'OPX_EOF' > src/vite-env.d.ts
/// <reference types="vite/client" />
OPX_EOF

cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer base {
  body {
    background-color: #0b1220;
    color: #ffffff;
    font-family: 'Plus Jakarta Sans', 'Inter', system-ui, sans-serif;
    overflow-x: hidden;
  }
}

.glass-card {
  background: linear-gradient(
    145deg,
    rgba(255, 255, 255, 0.055) 0%,
    rgba(255, 255, 255, 0.02) 100%
  );
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border: 1px solid rgba(255, 255, 255, 0.09);
  box-shadow: 0 20px 50px -20px rgba(0, 0, 0, 0.65);
}

.glass-card-hover {
  transition: transform 0.22s ease, border-color 0.22s ease, box-shadow 0.22s ease;
}
.glass-card-hover:hover {
  transform: translateY(-2px);
  border-color: rgba(255, 122, 26, 0.35);
  box-shadow: 0 24px 60px -24px rgba(255, 122, 26, 0.2);
}

.wa-wallpaper {
  background-color: #0b141a;
  background-image:
    radial-gradient(rgba(255, 255, 255, 0.04) 1px, transparent 1px),
    radial-gradient(rgba(20, 184, 166, 0.035) 1px, transparent 1px);
  background-size: 26px 26px;
  background-position: 0 0, 13px 13px;
}

::-webkit-scrollbar {
  width: 7px;
  height: 7px;
}
::-webkit-scrollbar-track {
  background: #0b1220;
}
::-webkit-scrollbar-thumb {
  background: rgba(255, 255, 255, 0.14);
  border-radius: 999px;
}
::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 122, 26, 0.45);
}
OPX_EOF

cat << 'OPX_EOF' > src/types.ts
export type ViewTab = 'landing' | 'booking' | 'dashboard' | 'queue';

export type BookingStatus = 'Pending' | 'Confirmed' | 'Done' | 'No-show';

export type MessageType =
  | 'confirmation'
  | 'reminder_1d'
  | 'reminder_2h'
  | 'due_reminder'
  | 'review_request';

export type MessageStatus = 'Queued' | 'Sent';

export interface Service {
  id: string;
  name: string;
  price: number;
  durationMin: number;
  category: 'Bridal' | 'Makeup' | 'Hair' | 'Skin';
  description: string;
  popular?: boolean;
}

export interface Booking {
  id: string;
  customerName: string;
  phone: string;
  serviceId: string;
  serviceName: string;
  price: number;
  durationMin: number;
  advanceAmount: number;
  advancePaid: boolean;
  dateKey: string;
  dateLabel: string;
  time: string;
  status: BookingStatus;
  createdAt: string;
  notes?: string;
}

export interface DueItem {
  id: string;
  bookingId?: string;
  customerName: string;
  phone: string;
  serviceName: string;
  amount: number;
  daysOverdue: number;
  lastRemindedAt?: string;
  settled?: boolean;
}

export interface QueuedMessage {
  id: string;
  bookingId?: string;
  dueId?: string;
  type: MessageType;
  customerName: string;
  phone: string;
  scheduledFor: string;
  status: MessageStatus;
  body: string;
  createdAt: string;
  sentAt?: string;
}

export interface ToastItem {
  id: string;
  title: string;
  description?: string;
  variant: 'success' | 'info' | 'warning' | 'error';
}

export interface AppDataSnapshot {
  bookings: Booking[];
  pastDues: DueItem[];
  messages: QueuedMessage[];
}
OPX_EOF

cat << 'OPX_EOF' > src/data/templates.ts
import type { MessageType } from '../types';

export const BUSINESS_PROFILE = {
  name: 'Sparkle Studio',
  area: 'Dhanmondi',
  address: 'House 42, Road 27 (Old), Dhanmondi, Dhaka 1209',
  phone: '+880 1711-000000',
  bkashDisplay: '01XXXXXXXXX',
  reviewLink: 'https://g.page/r/sparkle-studio-dhanmondi/review',
};

export function buildWhatsAppMessage(
  type: MessageType,
  params: {
    name: string;
    service?: string;
    date?: string;
    time?: string;
    amount?: number;
    reviewLink?: string;
  }
): string {
  const {
    name,
    service = 'appointment',
    date = '',
    time = '',
    amount = 0,
    reviewLink = BUSINESS_PROFILE.reviewLink,
  } = params;

  switch (type) {
    case 'confirmation':
      return `Assalamu Alaikum ${name}! Apnar booking confirm hoyeche ✅ ${service}, ${date} ${time} te, Sparkle Studio, Dhanmondi. Advance pathiye slot confirm rakhun. Dhonnobad!`;

    case 'reminder_1d':
      return `Reminder: Agamikal ${time} te apnar ${service} booking ache Sparkle Studio te. Somoy moto ashle amra ready thakbo In Sha Allah.`;

    case 'reminder_2h':
      return `Apnar booking ar 2 ghonta pore (${time}). Location: Dhanmondi. Kono problem hole ei number e janaben.`;

    case 'due_reminder':
      return `Assalamu Alaikum ${name}, apnar ৳${amount.toLocaleString('en-US')} due baki ache. bKash (Personal): ${BUSINESS_PROFILE.bkashDisplay} e pathiye screenshot din, please. Dhonnobad!`;

    case 'review_request':
      return `Dhonnobad ${name}! Service valo lagle Google e ekta choto review dile khub upokar hobe ⭐ ${reviewLink}`;
  }
}

export const MESSAGE_TYPE_META: Record<
  MessageType,
  { label: string; shortLabel: string; badgeClass: string; triggerNote: string }
> = {
  confirmation: {
    label: 'Booking Confirmation',
    shortLabel: 'Confirmation',
    badgeClass: 'bg-teal-500/15 text-teal-300 border-teal-500/30',
    triggerNote: 'Sent immediately on booking',
  },
  reminder_1d: {
    label: '1-Day Reminder',
    shortLabel: '1-Day Before',
    badgeClass: 'bg-sky-500/15 text-sky-300 border-sky-500/30',
    triggerNote: 'Scheduled 24 hours before slot',
  },
  reminder_2h: {
    label: '2-Hour Reminder',
    shortLabel: '2 Hours Before',
    badgeClass: 'bg-indigo-500/15 text-indigo-300 border-indigo-500/30',
    triggerNote: 'Scheduled 2 hours before slot',
  },
  due_reminder: {
    label: 'Due / Payment Reminder',
    shortLabel: 'Due Reminder',
    badgeClass: 'bg-[#FF7A1A]/15 text-orange-300 border-[#FF7A1A]/35',
    triggerNote: 'Triggered from Owner Due List',
  },
  review_request: {
    label: 'Google Review Request',
    shortLabel: 'Review Request',
    badgeClass: 'bg-amber-400/15 text-amber-200 border-amber-400/35',
    triggerNote: 'Triggered when marked Done',
  },
};
OPX_EOF

cat << 'OPX_EOF' > src/data/seed.ts
import type { Booking, DueItem, QueuedMessage, Service } from '../types';
import { buildWhatsAppMessage } from './templates';

export function toDateKey(date: Date): string {
  const y = date.getFullYear();
  const m = String(date.getMonth() + 1).padStart(2, '0');
  const d = String(date.getDate()).padStart(2, '0');
  return `${y}-${m}-${d}`;
}

export function getOffsetDate(offsetDays: number): Date {
  const d = new Date();
  d.setHours(12, 0, 0, 0);
  d.setDate(d.getDate() + offsetDays);
  return d;
}

export function formatShortDate(date: Date): string {
  return date.toLocaleDateString('en-GB', {
    weekday: 'short',
    day: 'numeric',
    month: 'short',
  });
}

export function getNextSevenDays() {
  return Array.from({ length: 7 }, (_, i) => {
    const date = getOffsetDate(i);
    return {
      key: toDateKey(date),
      weekday:
        i === 0
          ? 'Today'
          : i === 1
            ? 'Tomorrow'
            : date.toLocaleDateString('en-GB', { weekday: 'short' }),
      dayNum: date.getDate(),
      month: date.toLocaleDateString('en-GB', { month: 'short' }),
      label: formatShortDate(date),
    };
  });
}

export const TIME_SLOTS: string[] = [
  '10:00 AM',
  '11:00 AM',
  '12:00 PM',
  '01:00 PM',
  '02:00 PM',
  '03:00 PM',
  '04:00 PM',
  '05:00 PM',
  '06:00 PM',
  '07:00 PM',
  '08:00 PM',
];

export const SERVICES: Service[] = [
  {
    id: 'bridal-makeover',
    name: 'Bridal Makeover',
    price: 8500,
    durationMin: 120,
    category: 'Bridal',
    description: 'Signature HD bridal look, hair styling, draping & lash set.',
    popular: true,
  },
  {
    id: 'party-makeup',
    name: 'Party Makeup',
    price: 3500,
    durationMin: 60,
    category: 'Makeup',
    description: 'Soft-glam or evening makeup with blow-dry or light styling.',
    popular: true,
  },
  {
    id: 'hair-spa',
    name: 'Hair Spa',
    price: 1800,
    durationMin: 45,
    category: 'Hair',
    description: 'Deep keratin mask, steam therapy & scalp relaxation massage.',
  },
  {
    id: 'facial',
    name: 'Facial',
    price: 2200,
    durationMin: 60,
    category: 'Skin',
    description: 'Hydrating glow facial with gentle extraction and cooling mask.',
  },
  {
    id: 'haircut',
    name: 'Haircut',
    price: 600,
    durationMin: 30,
    category: 'Hair',
    description: 'Consultation, precision layer/trim cut & fresh blow-dry finish.',
  },
];

export function formatBDT(amount: number): string {
  return `৳${Math.round(amount).toLocaleString('en-US')}`;
}

export function calculateAdvance(price: number): number {
  return Math.max(200, Math.round((price * 0.3) / 100) * 100);
}

export function createSeedData(): {
  bookings: Booking[];
  pastDues: DueItem[];
  messages: QueuedMessage[];
} {
  const today = getOffsetDate(0);
  const tomorrow = getOffsetDate(1);
  const dayAfter = getOffsetDate(2);

  const todayKey = toDateKey(today);
  const tomorrowKey = toDateKey(tomorrow);
  const dayAfterKey = toDateKey(dayAfter);

  const todayLabel = formatShortDate(today);
  const tomorrowLabel = formatShortDate(tomorrow);
  const dayAfterLabel = formatShortDate(dayAfter);

  const bookings: Booking[] = [
    {
      id: 'bk-101',
      customerName: 'Nusrat Jahan',
      phone: '01712-458921',
      serviceId: 'bridal-makeover',
      serviceName: 'Bridal Makeover',
      price: 8500,
      durationMin: 120,
      advanceAmount: 2500,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '10:00 AM',
      status: 'Done',
      createdAt: 'Yesterday, 06:15 PM',
      notes: 'Walima reception look',
    },
    {
      id: 'bk-102',
      customerName: 'Farhana Akter',
      phone: '01819-773402',
      serviceId: 'party-makeup',
      serviceName: 'Party Makeup',
      price: 3500,
      durationMin: 60,
      advanceAmount: 1000,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '12:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 09:40 PM',
    },
    {
      id: 'bk-103',
      customerName: 'Tasnim Chowdhury',
      phone: '01674-229183',
      serviceId: 'hair-spa',
      serviceName: 'Hair Spa',
      price: 1800,
      durationMin: 45,
      advanceAmount: 500,
      advancePaid: false,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '02:00 PM',
      status: 'Pending',
      createdAt: 'Today, 08:30 AM',
    },
    {
      id: 'bk-104',
      customerName: 'Samia Rahman',
      phone: '01911-664512',
      serviceId: 'facial',
      serviceName: 'Facial',
      price: 2200,
      durationMin: 60,
      advanceAmount: 700,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '04:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 04:10 PM',
    },
    {
      id: 'bk-105',
      customerName: 'Maliha Islam',
      phone: '01755-882314',
      serviceId: 'haircut',
      serviceName: 'Haircut',
      price: 600,
      durationMin: 30,
      advanceAmount: 200,
      advancePaid: false,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '06:00 PM',
      status: 'No-show',
      createdAt: '2 days ago',
      notes: 'Did not pick up confirmation call',
    },
    {
      id: 'bk-106',
      customerName: 'Jannatul Ferdous',
      phone: '01730-914277',
      serviceId: 'party-makeup',
      serviceName: 'Party Makeup',
      price: 3500,
      durationMin: 60,
      advanceAmount: 1000,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '07:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 11:05 AM',
    },
    {
      id: 'bk-107',
      customerName: 'Raisa Karim',
      phone: '01842-331908',
      serviceId: 'bridal-makeover',
      serviceName: 'Bridal Makeover',
      price: 8500,
      durationMin: 120,
      advanceAmount: 2500,
      advancePaid: true,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '11:00 AM',
      status: 'Confirmed',
      createdAt: '2 days ago',
      notes: 'Holud morning slot',
    },
    {
      id: 'bk-108',
      customerName: 'Nadia Sultana',
      phone: '01681-547290',
      serviceId: 'facial',
      serviceName: 'Facial',
      price: 2200,
      durationMin: 60,
      advanceAmount: 700,
      advancePaid: false,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '01:00 PM',
      status: 'Pending',
      createdAt: 'Today, 09:20 AM',
    },
    {
      id: 'bk-109',
      customerName: 'Sabrina Haque',
      phone: '01798-203415',
      serviceId: 'hair-spa',
      serviceName: 'Hair Spa',
      price: 1800,
      durationMin: 45,
      advanceAmount: 500,
      advancePaid: true,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '05:00 PM',
      status: 'Confirmed',
      createdAt: 'Yesterday, 07:45 PM',
    },
    {
      id: 'bk-110',
      customerName: 'Lamia Tabassum',
      phone: '01925-441802',
      serviceId: 'party-makeup',
      serviceName: 'Party Makeup',
      price: 3500,
      durationMin: 60,
      advanceAmount: 1000,
      advancePaid: false,
      dateKey: dayAfterKey,
      dateLabel: dayAfterLabel,
      time: '03:00 PM',
      status: 'Pending',
      createdAt: 'Today, 10:15 AM',
    },
  ];

  const pastDues: DueItem[] = [
    {
      id: 'due-201',
      customerName: 'Mehzabin Alam',
      phone: '01714-882109',
      serviceName: 'Bridal Makeover (Balance)',
      amount: 3500,
      daysOverdue: 6,
      lastRemindedAt: '3 days ago',
    },
    {
      id: 'due-202',
      customerName: 'Tanjila Noor',
      phone: '01822-391044',
      serviceName: 'Party Makeup + Hair',
      amount: 1800,
      daysOverdue: 3,
    },
    {
      id: 'due-203',
      customerName: 'Afsana Mimi',
      phone: '01679-550132',
      serviceName: 'Facial & Hair Spa',
      amount: 1200,
      daysOverdue: 9,
      lastRemindedAt: '5 days ago',
    },
  ];

  const messages: QueuedMessage[] = [
    {
      id: 'msg-301',
      bookingId: 'bk-102',
      type: 'reminder_2h',
      customerName: 'Farhana Akter',
      phone: '01819-773402',
      scheduledFor: 'Today, 10:00 AM',
      status: 'Queued',
      body: buildWhatsAppMessage('reminder_2h', {
        name: 'Farhana Akter',
        time: '12:00 PM',
      }),
      createdAt: 'Yesterday, 09:40 PM',
    },
    {
      id: 'msg-302',
      bookingId: 'bk-107',
      type: 'reminder_1d',
      customerName: 'Raisa Karim',
      phone: '01842-331908',
      scheduledFor: 'Today, 11:00 AM',
      status: 'Queued',
      body: buildWhatsAppMessage('reminder_1d', {
        name: 'Raisa Karim',
        service: 'Bridal Makeover',
        time: '11:00 AM',
      }),
      createdAt: '2 days ago',
    },
    {
      id: 'msg-303',
      dueId: 'due-202',
      type: 'due_reminder',
      customerName: 'Tanjila Noor',
      phone: '01822-391044',
      scheduledFor: 'Ready to send',
      status: 'Queued',
      body: buildWhatsAppMessage('due_reminder', {
        name: 'Tanjila Noor',
        amount: 1800,
      }),
      createdAt: 'Today, 09:00 AM',
    },
    {
      id: 'msg-304',
      bookingId: 'bk-103',
      type: 'confirmation',
      customerName: 'Tasnim Chowdhury',
      phone: '01674-229183',
      scheduledFor: 'Today, 08:30 AM',
      status: 'Queued',
      body: buildWhatsAppMessage('confirmation', {
        name: 'Tasnim Chowdhury',
        service: 'Hair Spa',
        date: todayLabel,
        time: '02:00 PM',
      }),
      createdAt: 'Today, 08:30 AM',
    },
    {
      id: 'msg-305',
      bookingId: 'bk-101',
      type: 'review_request',
      customerName: 'Nusrat Jahan',
      phone: '01712-458921',
      scheduledFor: 'Today, 12:15 PM',
      status: 'Sent',
      body: buildWhatsAppMessage('review_request', {
        name: 'Nusrat Jahan',
      }),
      createdAt: 'Today, 12:10 PM',
      sentAt: 'Today, 12:15 PM',
    },
  ];

  return { bookings, pastDues, messages };
}

export const FAQ_ITEMS = [
  {
    q: 'Does it work with my existing salon/clinic WhatsApp number?',
    a: 'Yes. We connect via official WhatsApp Business API or approved gateway workflows so your customers keep messaging the same number they already trust.',
  },
  {
    q: 'Can customers see booked slots and avoid double bookings?',
    a: 'Yes. Every confirmed or pending booking locks its date and time slot immediately. You can try this right now in the Public Booking tab above.',
  },
  {
    q: 'Are the WhatsApp reminders in Bangla or English?',
    a: 'You can choose natural Bangla, Banglish (like our Sparkle Studio demo), or English — customized per service and business type.',
  },
  {
    q: 'What businesses is WhatsApp Utility Engine built for?',
    a: 'Beauty salons, dental & medical clinics, diagnostic centers, coaching centers, tutoring batches, and home-service studios across Bangladesh.',
  },
  {
    q: 'How does the ৳9,999 setup work?',
    a: 'We set up your online booking page, service catalog, custom WhatsApp templates, bKash due reminders, and Google review link — ready to take bookings in 3–5 days.',
  },
];
OPX_EOF

cat << 'OPX_EOF' > src/data/repository.ts
import type { AppDataSnapshot } from '../types';
import { createSeedData } from './seed';

/**
 * Local storage backed data layer for v1.
 * Replace these functions with Supabase / REST API calls for production.
 */
const STORAGE_KEY = 'opareex_wa_utility_v1';

export function loadInitialSnapshot(): AppDataSnapshot {
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as AppDataSnapshot;
      if (
        Array.isArray(parsed.bookings) &&
        Array.isArray(parsed.pastDues) &&
        Array.isArray(parsed.messages)
      ) {
        return parsed;
      }
    }
  } catch {
    // Fall back to fresh seed data.
  }
  return createSeedData();
}

export function persistSnapshot(snapshot: AppDataSnapshot): void {
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(snapshot));
  } catch {
    // Safe to ignore storage quota errors in demo mode.
  }
}

export function resetToSeedSnapshot(): AppDataSnapshot {
  const seed = createSeedData();
  persistSnapshot(seed);
  return seed;
}

export function generateId(prefix: string): string {
  return `${prefix}-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 6)}`;
}

export function nowTimeLabel(): string {
  const t = new Date().toLocaleTimeString('en-US', {
    hour: '2-digit',
    minute: '2-digit',
  });
  return `Today, ${t}`;
}
OPX_EOF

cat << 'OPX_EOF' > src/components/Navbar.tsx
import {
  CalendarCheck,
  LayoutDashboard,
  MessageSquareMore,
  Sparkles,
  RotateCcw,
} from 'lucide-react';
import type { ViewTab } from '../types';

interface NavbarProps {
  activeTab: ViewTab;
  onSelectTab: (tab: ViewTab) => void;
  queuedCount: number;
  onResetDemo: () => void;
}

const TABS: {
  id: ViewTab;
  label: string;
  shortLabel: string;
  icon: typeof Sparkles;
}[] = [
  { id: 'landing', label: 'Overview', shortLabel: 'Home', icon: Sparkles },
  { id: 'booking', label: 'Public Booking', shortLabel: 'Book', icon: CalendarCheck },
  { id: 'dashboard', label: 'Owner Dashboard', shortLabel: 'Dashboard', icon: LayoutDashboard },
  { id: 'queue', label: 'Reminder Queue', shortLabel: 'Queue', icon: MessageSquareMore },
];

export function Navbar({ activeTab, onSelectTab, queuedCount, onResetDemo }: NavbarProps) {
  return (
    <header className="sticky top-0 z-40 border-b border-white/10 bg-[#0B1220]/80 backdrop-blur-xl">
      <div className="mx-auto flex max-w-7xl items-center justify-between gap-3 px-4 py-3 sm:px-6">
        <button
          onClick={() => onSelectTab('landing')}
          className="group flex shrink-0 items-center gap-2.5 text-left"
        >
          <div className="relative flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-[#FF7A1A] to-orange-600 shadow-lg shadow-[#FF7A1A]/25">
            <MessageSquareMore className="h-5 w-5 text-white" />
            <span className="absolute -right-0.5 -top-0.5 h-2.5 w-2.5 rounded-full border-2 border-[#0B1220] bg-[#14B8A6]" />
          </div>
          <div className="hidden sm:block">
            <p className="text-sm font-bold leading-none tracking-tight text-white group-hover:text-orange-100">
              WhatsApp Utility Engine
            </p>
            <p className="mt-1 text-[11px] font-medium leading-none text-slate-400">
              by <span className="text-[#14B8A6]">Opareex</span>
            </p>
          </div>
        </button>

        <nav
          aria-label="Primary"
          className="flex items-center gap-1 overflow-x-auto rounded-2xl border border-white/10 bg-white/[0.04] p-1"
        >
          {TABS.map((tab) => {
            const Icon = tab.icon;
            const active = activeTab === tab.id;
            return (
              <button
                key={tab.id}
                onClick={() => onSelectTab(tab.id)}
                className={`relative flex shrink-0 items-center gap-1.5 rounded-xl px-3 py-2 text-xs font-semibold transition-all sm:px-3.5 sm:text-sm ${
                  active
                    ? 'bg-[#FF7A1A] text-white shadow-md shadow-[#FF7A1A]/30'
                    : 'text-slate-300 hover:bg-white/[0.06] hover:text-white'
                }`}
              >
                <Icon className="h-4 w-4 shrink-0" />
                <span className="hidden md:inline">{tab.label}</span>
                <span className="md:hidden">{tab.shortLabel}</span>

                {tab.id === 'queue' && queuedCount > 0 && (
                  <span
                    className={`ml-0.5 inline-flex min-w-[20px] items-center justify-center rounded-full px-1.5 py-0.5 text-[10px] font-bold leading-none ${
                      active
                        ? 'bg-[#0B1220] text-[#14B8A6]'
                        : 'bg-[#14B8A6] text-[#0B1220]'
                    }`}
                  >
                    {queuedCount}
                  </span>
                )}
              </button>
            );
          })}
        </nav>

        <button
          onClick={onResetDemo}
          title="Reset demo seed data"
          className="hidden shrink-0 items-center gap-1.5 rounded-xl border border-white/10 bg-white/[0.04] px-3 py-2 text-xs font-medium text-slate-300 transition hover:border-white/25 hover:bg-white/[0.08] hover:text-white lg:flex"
        >
          <RotateCcw className="h-3.5 w-3.5" />
          Reset Demo
        </button>
      </div>
    </header>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/ToastContainer.tsx
import { CheckCircle2, Info, AlertTriangle, XCircle, X } from 'lucide-react';
import type { ToastItem } from '../types';

interface ToastContainerProps {
  toasts: ToastItem[];
  onDismiss: (id: string) => void;
}

const VARIANT_STYLES: Record<
  ToastItem['variant'],
  { border: string; iconColor: string; Icon: typeof CheckCircle2 }
> = {
  success: {
    border: 'border-[#14B8A6]/40',
    iconColor: 'text-[#14B8A6]',
    Icon: CheckCircle2,
  },
  info: {
    border: 'border-sky-400/40',
    iconColor: 'text-sky-400',
    Icon: Info,
  },
  warning: {
    border: 'border-[#FF7A1A]/40',
    iconColor: 'text-[#FF7A1A]',
    Icon: AlertTriangle,
  },
  error: {
    border: 'border-rose-400/40',
    iconColor: 'text-rose-400',
    Icon: XCircle,
  },
};

export function ToastContainer({ toasts, onDismiss }: ToastContainerProps) {
  if (toasts.length === 0) return null;

  return (
    <div
      aria-live="polite"
      className="pointer-events-none fixed bottom-4 right-4 z-50 flex w-[calc(100vw-2rem)] max-w-sm flex-col gap-2.5"
    >
      {toasts.map((toast) => {
        const { border, iconColor, Icon } = VARIANT_STYLES[toast.variant];
        return (
          <div
            key={toast.id}
            className={`pointer-events-auto animate-slide-in-right flex items-start gap-3 rounded-2xl border ${border} bg-[#0F182B]/95 p-3.5 shadow-2xl shadow-black/60 backdrop-blur-xl`}
          >
            <Icon className={`mt-0.5 h-5 w-5 shrink-0 ${iconColor}`} />
            <div className="min-w-0 flex-1">
              <p className="text-sm font-semibold text-white">{toast.title}</p>
              {toast.description && (
                <p className="mt-0.5 text-xs leading-relaxed text-slate-300">
                  {toast.description}
                </p>
              )}
            </div>
            <button
              onClick={() => onDismiss(toast.id)}
              aria-label="Dismiss notification"
              className="rounded-lg p-1 text-slate-400 transition hover:bg-white/10 hover:text-white"
            >
              <X className="h-4 w-4" />
            </button>
          </div>
        );
      })}
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/WhatsAppMockup.tsx
import { CheckCheck, ShieldCheck, Phone, MoreVertical } from 'lucide-react';

interface WhatsAppMockupProps {
  message: string;
  businessName?: string;
  timestamp?: string;
  secondaryMessage?: string;
  compact?: boolean;
}

export function WhatsAppMockup({
  message,
  businessName = 'Sparkle Studio',
  timestamp = 'Just now',
  secondaryMessage,
  compact = false,
}: WhatsAppMockupProps) {
  return (
    <div
      className={`mx-auto w-full ${
        compact ? 'max-w-[320px]' : 'max-w-[340px]'
      } overflow-hidden rounded-[2rem] border-[6px] border-slate-800/90 bg-[#0B141A] shadow-2xl shadow-black/70 ring-1 ring-white/10`}
    >
      <div className="flex items-center justify-between bg-[#1F2C34] px-3.5 py-2.5">
        <div className="flex items-center gap-2.5">
          <div className="flex h-8 w-8 items-center justify-center rounded-full bg-gradient-to-br from-[#FF7A1A] to-orange-600 text-xs font-bold text-white">
            SS
          </div>
          <div>
            <div className="flex items-center gap-1">
              <p className="text-xs font-semibold text-white">{businessName}</p>
              <ShieldCheck className="h-3.5 w-3.5 text-[#14B8A6]" />
            </div>
            <p className="text-[10px] text-emerald-300/90">Business Account • Auto</p>
          </div>
        </div>
        <div className="flex items-center gap-2 text-slate-300">
          <Phone className="h-3.5 w-3.5" />
          <MoreVertical className="h-3.5 w-3.5" />
        </div>
      </div>

      <div className="wa-wallpaper flex min-h-[200px] flex-col justify-end gap-2.5 p-3.5">
        <div className="mx-auto mb-1 rounded-lg bg-[#182229]/90 px-2.5 py-1 text-[10px] font-medium text-slate-300">
          Today
        </div>

        <div className="max-w-[92%] self-start rounded-2xl rounded-tl-sm bg-[#202C33] px-3 py-2.5 text-[12.5px] leading-relaxed text-[#E9EDEF] shadow-md">
          <p className="whitespace-pre-line">{message}</p>
          <div className="mt-1.5 flex items-center justify-end gap-1 text-[10px] text-slate-400">
            <span>{timestamp}</span>
            <CheckCheck className="h-3.5 w-3.5 text-sky-400" />
          </div>
        </div>

        {secondaryMessage && (
          <div className="max-w-[88%] self-start rounded-2xl rounded-tl-sm border border-[#14B8A6]/20 bg-[#005C4B]/70 px-3 py-2 text-[11.5px] leading-relaxed text-emerald-50 shadow">
            <p>{secondaryMessage}</p>
            <div className="mt-1 flex items-center justify-end gap-1 text-[10px] text-emerald-200/80">
              <span>Queued</span>
              <CheckCheck className="h-3 w-3" />
            </div>
          </div>
        )}
      </div>

      <div className="flex items-center gap-2 bg-[#1F2C34] px-3 py-2">
        <div className="flex-1 rounded-full bg-[#2A3942] px-3 py-1.5 text-[11px] text-slate-400">
          Type a message
        </div>
        <div className="flex h-7 w-7 items-center justify-center rounded-full bg-[#00A884] text-[10px] font-bold text-white">
          WA
        </div>
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/LandingView.tsx
import { useState } from 'react';
import {
  ArrowRight,
  BellRing,
  CalendarCheck,
  Check,
  ChevronDown,
  LayoutDashboard,
  PhoneMissed,
  Star,
  UserX,
  Wallet,
  ExternalLink,
  MessageSquareMore,
  Sparkles,
} from 'lucide-react';
import type { ViewTab } from '../types';
import { FAQ_ITEMS } from '../data/seed';
import { buildWhatsAppMessage } from '../data/templates';
import { WhatsAppMockup } from './WhatsAppMockup';

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onDemoRequest: () => void;
}

const PROBLEMS = [
  {
    icon: PhoneMissed,
    title: 'Missed calls lose bookings',
    desc: 'While serving a client or teaching a batch, incoming calls go unanswered and customers move to the next shop.',
    stat: 'Lost leads',
  },
  {
    icon: UserX,
    title: 'Sudden no-shows waste slots',
    desc: 'Without timely reminders, clients forget appointments and prime evening slots stay empty.',
    stat: 'Empty chairs',
  },
  {
    icon: Wallet,
    title: 'Forgotten dues pile up',
    desc: 'Chasing partial payments awkwardly on phone calls eats hours every week and hurts cash flow.',
    stat: 'Unpaid balances',
  },
  {
    icon: Star,
    title: 'Zero Google reviews',
    desc: 'Happy clients leave without reviewing simply because nobody sends them the direct link at the right moment.',
    stat: 'Low local trust',
  },
];

const FEATURES = [
  {
    icon: CalendarCheck,
    title: 'Online Booking Page',
    desc: 'Branded 24/7 page with service prices, durations, live slot conflict protection, and mobile-first UX.',
    accent: 'from-[#FF7A1A]/20 to-orange-500/5 border-[#FF7A1A]/25 text-[#FF7A1A]',
  },
  {
    icon: BellRing,
    title: 'WhatsApp Reminders',
    desc: 'Automatic confirmation, 1-day before, and 2-hour before reminders sent in natural Bangla/Banglish.',
    accent: 'from-[#14B8A6]/20 to-teal-500/5 border-[#14B8A6]/25 text-[#14B8A6]',
  },
  {
    icon: Wallet,
    title: 'Due Collection',
    desc: 'Track overdue amounts and fire polite bKash payment reminders with one tap from the owner dashboard.',
    accent: 'from-amber-400/20 to-amber-500/5 border-amber-400/25 text-amber-300',
  },
  {
    icon: Star,
    title: 'Review Requests',
    desc: 'Mark a service as Done and automatically send your direct Google review link while satisfaction is highest.',
    accent: 'from-sky-400/20 to-sky-500/5 border-sky-400/25 text-sky-300',
  },
  {
    icon: LayoutDashboard,
    title: 'Owner Dashboard',
    desc: 'See today’s bookings, confirmed count, advance collected (৳), due remaining (৳), and no-shows at a glance.',
    accent: 'from-indigo-400/20 to-indigo-500/5 border-indigo-400/25 text-indigo-300',
  },
];

export function LandingView({ onNavigate, onDemoRequest }: LandingViewProps) {
  const [openFaq, setOpenFaq] = useState<number | null>(0);

  const sampleConfirm = buildWhatsAppMessage('confirmation', {
    name: 'Nusrat',
    service: 'Bridal Makeover',
    date: 'Tomorrow',
    time: '04:00 PM',
  });

  const sampleReminder = buildWhatsAppMessage('reminder_2h', {
    name: 'Nusrat',
    time: '04:00 PM',
  });

  return (
    <div className="relative overflow-hidden">
      <div className="pointer-events-none absolute -top-24 left-1/2 h-[420px] w-[760px] -translate-x-1/2 rounded-full bg-[#FF7A1A]/15 blur-[120px] animate-pulse-soft" />
      <div className="pointer-events-none absolute right-0 top-[360px] h-[340px] w-[420px] rounded-full bg-[#14B8A6]/12 blur-[120px]" />

      <section className="relative mx-auto max-w-7xl px-4 pb-16 pt-12 sm:px-6 lg:pb-24 lg:pt-16">
        <div className="grid items-center gap-12 lg:grid-cols-12">
          <div className="animate-fade-in-up lg:col-span-7">
            <div className="inline-flex items-center gap-2 rounded-full border border-[#14B8A6]/30 bg-[#14B8A6]/10 px-3.5 py-1.5 text-xs font-semibold text-[#14B8A6]">
              <Sparkles className="h-3.5 w-3.5" />
              Built for Bangladesh • Salons, Clinics & Coaching Centers
            </div>

            <h1 className="mt-5 text-4xl font-extrabold leading-[1.1] tracking-tight text-white sm:text-5xl lg:text-6xl">
              Booking, reminder, due —{' '}
              <span className="bg-gradient-to-r from-[#FF7A1A] via-orange-400 to-[#14B8A6] bg-clip-text text-transparent">
                sob WhatsApp e automatic.
              </span>
            </h1>

            <p className="mt-5 max-w-2xl text-base leading-relaxed text-slate-300 sm:text-lg">
              Stop losing appointments to missed calls, forgotten dues, and silent no-shows.
              Customers book online in 30 seconds — and WhatsApp automatically sends confirmations,
              reminders, bKash due alerts, and Google review requests.
            </p>

            <div className="mt-8 flex flex-wrap items-center gap-3.5">
              <button
                onClick={() => onNavigate('booking')}
                className="group inline-flex items-center gap-2 rounded-2xl bg-[#FF7A1A] px-6 py-3.5 text-sm font-bold text-white shadow-xl shadow-[#FF7A1A]/30 transition hover:bg-orange-500"
              >
                Try Live Booking Demo
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-0.5" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="inline-flex items-center gap-2 rounded-2xl border border-white/15 bg-white/[0.05] px-6 py-3.5 text-sm font-semibold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/10"
              >
                Open Owner Dashboard
              </button>
            </div>

            <div className="mt-8 flex flex-wrap items-center gap-x-6 gap-y-2 text-xs font-medium text-slate-400">
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Bangla / Banglish templates
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> bKash due reminders
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Slot conflict prevention
              </span>
            </div>
          </div>

          <div className="lg:col-span-5">
            <div className="relative">
              <div className="pointer-events-none absolute -inset-4 rounded-[2.5rem] bg-gradient-to-tr from-[#FF7A1A]/20 via-transparent to-[#14B8A6]/20 blur-2xl" />
              <div className="relative">
                <WhatsAppMockup
                  message={sampleConfirm}
                  secondaryMessage={sampleReminder}
                  timestamp="03:12 PM"
                />
                <div className="mt-3 flex items-center justify-center gap-2 text-xs text-slate-400">
                  <span className="h-2 w-2 rounded-full bg-[#14B8A6]" />
                  Live preview: Sparkle Studio, Dhanmondi
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              The Problem
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Every missed follow-up quietly leaks revenue
            </h2>
            <p className="mt-2 text-sm text-slate-400 sm:text-base">
              Manual notebooks and Messenger chats cannot keep up during peak hours.
            </p>
          </div>

          <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {PROBLEMS.map((p) => {
              const Icon = p.icon;
              return (
                <div key={p.title} className="glass-card rounded-2xl p-5">
                  <div className="flex items-center justify-between">
                    <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-rose-500/15 text-rose-300">
                      <Icon className="h-5 w-5" />
                    </div>
                    <span className="rounded-full bg-white/[0.06] px-2.5 py-1 text-[10px] font-semibold uppercase tracking-wide text-slate-300">
                      {p.stat}
                    </span>
                  </div>
                  <h3 className="mt-4 text-base font-bold text-white">{p.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed text-slate-400">{p.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
        <div className="flex flex-col items-start justify-between gap-4 sm:flex-row sm:items-end">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
              Everything Automated
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              One lightweight engine for bookings, reminders & dues
            </h2>
          </div>
          <button
            onClick={() => onNavigate('queue')}
            className="inline-flex items-center gap-1.5 text-sm font-semibold text-[#14B8A6] transition hover:text-teal-300"
          >
            Inspect WhatsApp Queue <ArrowRight className="h-4 w-4" />
          </button>
        </div>

        <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {FEATURES.map((f) => {
            const Icon = f.icon;
            return (
              <div
                key={f.title}
                className="glass-card glass-card-hover flex flex-col rounded-2xl p-6"
              >
                <div
                  className={`flex h-11 w-11 items-center justify-center rounded-xl border bg-gradient-to-br ${f.accent}`}
                >
                  <Icon className="h-5 w-5" />
                </div>
                <h3 className="mt-4 text-lg font-bold text-white">{f.title}</h3>
                <p className="mt-2 text-sm leading-relaxed text-slate-400">{f.desc}</p>
              </div>
            );
          })}

          <button
            onClick={() => onNavigate('booking')}
            className="group flex flex-col items-start justify-between rounded-2xl border border-dashed border-[#FF7A1A]/40 bg-[#FF7A1A]/[0.06] p-6 text-left transition hover:bg-[#FF7A1A]/[0.11]"
          >
            <div>
              <span className="inline-flex items-center gap-1.5 rounded-full bg-[#FF7A1A]/20 px-2.5 py-1 text-[11px] font-semibold text-orange-200">
                <MessageSquareMore className="h-3.5 w-3.5" /> Interactive Walkthrough
              </span>
              <h3 className="mt-4 text-lg font-bold text-white">
                Test the full client flow now
              </h3>
              <p className="mt-1.5 text-sm text-slate-300">
                Book a service on Sparkle Studio, watch the slot lock, check your dashboard stats,
                and send queued WhatsApp messages.
              </p>
            </div>
            <span className="mt-5 inline-flex items-center gap-1.5 text-sm font-bold text-[#FF7A1A]">
              Start Walkthrough
              <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" />
            </span>
          </button>
        </div>
      </section>

      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              Transparent Pricing
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Simple plans. No hidden contracts.
            </h2>
            <p className="mt-2 text-sm text-slate-400">
              See your own business running inside a live demo before you pay anything.
            </p>
          </div>

          <div className="mx-auto mt-10 grid max-w-4xl gap-6 md:grid-cols-2">
            <div className="glass-card relative flex flex-col rounded-2xl border-[#FF7A1A]/45 p-7 ring-1 ring-[#FF7A1A]/25">
              <div className="inline-flex w-fit items-center rounded-full bg-[#FF7A1A] px-3 py-1 text-[11px] font-bold uppercase tracking-wide text-white">
                Bangladesh Plan
              </div>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">৳9,999</span>
                  <span className="text-sm font-medium text-slate-400">one-time setup</span>
                </div>
                <p className="mt-1.5 text-lg font-bold text-[#14B8A6]">
                  + ৳1,499 <span className="text-sm font-medium text-slate-300">/ month</span>
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-3 text-sm text-slate-300">
                {[
                  'Custom online booking page for your brand',
                  'Bangla / Banglish WhatsApp templates',
                  'Confirmation, 1-day & 2-hour reminders',
                  'bKash due reminder workflow',
                  'Google review automation + Owner Dashboard',
                  'Setup & onboarding support by Opareex',
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{item}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onDemoRequest}
                className="mt-7 w-full rounded-xl bg-[#FF7A1A] py-3.5 text-sm font-bold text-white shadow-lg shadow-[#FF7A1A]/25 transition hover:bg-orange-500"
              >
                Free Demo First
              </button>
            </div>

            <div className="glass-card flex flex-col rounded-2xl p-7">
              <div className="inline-flex w-fit items-center rounded-full border border-[#14B8A6]/40 bg-[#14B8A6]/15 px-3 py-1 text-[11px] font-bold uppercase tracking-wide text-[#14B8A6]">
                International
              </div>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">$29</span>
                  <span className="text-sm font-medium text-slate-400">/ month</span>
                </div>
                <p className="mt-1.5 text-sm text-slate-400">
                  For global salons, clinics & service studios
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-3 text-sm text-slate-300">
                {[
                  'Everything in the Bangladesh plan',
                  'English & multilingual WhatsApp templates',
                  'Local currency formatting & timezone support',
                  'Priority webhook & API integration option',
                  'Self-serve dashboard & review tracking',
                ].map((item) => (
                  <li key={item} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{item}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onDemoRequest}
                className="mt-7 w-full rounded-xl border border-white/15 bg-white/[0.06] py-3.5 text-sm font-bold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/15"
              >
                Free Demo First
              </button>
            </div>
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-4xl px-4 py-16 sm:px-6">
        <div className="text-center">
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">FAQ</p>
          <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
            Common questions from owners
          </h2>
        </div>

        <div className="mt-8 space-y-3">
          {FAQ_ITEMS.map((item, idx) => {
            const isOpen = openFaq === idx;
            return (
              <div key={item.q} className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(isOpen ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-5 py-4 text-left"
                >
                  <span className="text-sm font-semibold text-white sm:text-base">{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 text-slate-400 transition-transform ${
                      isOpen ? 'rotate-180 text-[#FF7A1A]' : ''
                    }`}
                  />
                </button>
                {isOpen && (
                  <div className="border-t border-white/5 px-5 pb-4 pt-3 text-sm leading-relaxed text-slate-300">
                    {item.a}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      <footer className="border-t border-white/10 bg-[#080E1A]">
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-4 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div>
            <p className="text-sm font-bold text-white">
              WhatsApp Utility Engine{' '}
              <span className="font-medium text-slate-400">by Opareex</span>
            </p>
            <p className="mt-0.5 text-xs text-slate-500">
              Booking, reminder, due — automated for service businesses in Bangladesh.
            </p>
          </div>
          <div className="flex flex-wrap items-center justify-center gap-4 text-xs text-slate-400">
            <a
              href="https://opareex.vercel.app"
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 font-semibold text-[#14B8A6] transition hover:text-teal-300"
            >
              opareex.vercel.app <ExternalLink className="h-3.5 w-3.5" />
            </a>
            <span className="text-slate-600">•</span>
            <span>© {new Date().getFullYear()} Opareex</span>
          </div>
        </div>
      </footer>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/BookingView.tsx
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
OPX_EOF

cat << 'OPX_EOF' > src/components/DashboardView.tsx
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
OPX_EOF

cat << 'OPX_EOF' > src/components/QueueView.tsx
import { useMemo, useState } from 'react';
import {
  CheckCheck,
  Clock,
  Send,
  MessageSquareMore,
  SendHorizontal,
  ShieldCheck,
} from 'lucide-react';
import type { MessageStatus, MessageType, QueuedMessage } from '../types';
import { MESSAGE_TYPE_META } from '../data/templates';

interface QueueViewProps {
  messages: QueuedMessage[];
  onSendMessage: (id: string) => void;
  onSendAllQueued: () => void;
}

export function QueueView({ messages, onSendMessage, onSendAllQueued }: QueueViewProps) {
  const [statusFilter, setStatusFilter] = useState<'All' | MessageStatus>('All');
  const [typeFilter, setTypeFilter] = useState<'All' | MessageType>('All');

  const queuedCount = useMemo(
    () => messages.filter((m) => m.status === 'Queued').length,
    [messages]
  );
  const sentCount = messages.length - queuedCount;

  const filtered = useMemo(() => {
    return messages
      .filter((m) => statusFilter === 'All' || m.status === statusFilter)
      .filter((m) => typeFilter === 'All' || m.type === typeFilter);
  }, [messages, statusFilter, typeFilter]);

  return (
    <div className="mx-auto max-w-6xl px-4 py-8 sm:px-6">
      <div className="flex flex-col justify-between gap-4 sm:flex-row sm:items-end">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
            WhatsApp Automation Queue
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">
            Reminder & Message Queue
          </h1>
          <p className="mt-1 text-sm text-slate-400">
            Preview every automated Banglish message before dispatch. Mock sending marks messages
            as Sent instantly.
          </p>
        </div>

        <button
          onClick={onSendAllQueued}
          disabled={queuedCount === 0}
          className="inline-flex shrink-0 items-center justify-center gap-2 rounded-xl bg-[#14B8A6] px-4 py-2.5 text-sm font-bold text-[#0B1220] shadow-lg shadow-[#14B8A6]/20 transition hover:bg-teal-400 disabled:cursor-not-allowed disabled:opacity-40"
        >
          <SendHorizontal className="h-4 w-4" />
          Send All Queued ({queuedCount})
        </button>
      </div>

      <div className="glass-card mt-6 flex flex-col gap-3 rounded-2xl p-4 sm:flex-row sm:items-center sm:justify-between">
        <div className="flex flex-wrap items-center gap-2">
          {(['All', 'Queued', 'Sent'] as const).map((status) => {
            const count =
              status === 'All'
                ? messages.length
                : status === 'Queued'
                  ? queuedCount
                  : sentCount;
            return (
              <button
                key={status}
                onClick={() => setStatusFilter(status)}
                className={`rounded-full border px-3.5 py-1.5 text-xs font-semibold transition ${
                  statusFilter === status
                    ? 'border-[#FF7A1A] bg-[#FF7A1A] text-white'
                    : 'border-white/10 bg-white/[0.03] text-slate-300 hover:bg-white/[0.08]'
                }`}
              >
                {status} ({count})
              </button>
            );
          })}
        </div>

        <select
          value={typeFilter}
          onChange={(e) => setTypeFilter(e.target.value as 'All' | MessageType)}
          aria-label="Filter by message type"
          className="rounded-xl border border-white/15 bg-[#0B1220] px-3 py-2 text-xs font-medium text-slate-200 outline-none focus:border-[#14B8A6]"
        >
          <option value="All">All Message Types</option>
          {(Object.keys(MESSAGE_TYPE_META) as MessageType[]).map((type) => (
            <option key={type} value={type}>
              {MESSAGE_TYPE_META[type].label}
            </option>
          ))}
        </select>
      </div>

      <div className="mt-6 space-y-4">
        {filtered.length === 0 ? (
          <div className="glass-card rounded-2xl py-14 text-center">
            <MessageSquareMore className="mx-auto h-10 w-10 text-slate-500" />
            <p className="mt-3 text-sm font-semibold text-slate-300">No messages in this filter.</p>
          </div>
        ) : (
          filtered.map((msg) => {
            const meta = MESSAGE_TYPE_META[msg.type];
            const isSent = msg.status === 'Sent';

            return (
              <div
                key={msg.id}
                className="glass-card animate-fade-in-up overflow-hidden rounded-2xl p-5"
              >
                <div className="grid gap-5 lg:grid-cols-12 lg:items-center">
                  <div className="lg:col-span-5">
                    <div className="flex flex-wrap items-center gap-2">
                      <span
                        className={`inline-flex items-center rounded-full border px-2.5 py-0.5 text-[11px] font-bold ${meta.badgeClass}`}
                      >
                        {meta.label}
                      </span>
                      <span
                        className={`inline-flex items-center gap-1 rounded-full px-2.5 py-0.5 text-[11px] font-bold ${
                          isSent
                            ? 'bg-emerald-500/15 text-emerald-300'
                            : 'bg-[#FF7A1A]/15 text-orange-200'
                        }`}
                      >
                        {isSent ? (
                          <>
                            <CheckCheck className="h-3.5 w-3.5" /> Sent
                          </>
                        ) : (
                          <>
                            <Clock className="h-3 w-3" /> Queued
                          </>
                        )}
                      </span>
                    </div>

                    <div className="mt-3">
                      <p className="text-base font-bold text-white">{msg.customerName}</p>
                      <p className="text-xs text-slate-400">WhatsApp: {msg.phone}</p>
                    </div>

                    <div className="mt-3 space-y-1 text-xs text-slate-400">
                      <p>
                        Scheduled:{' '}
                        <span className="font-medium text-slate-200">{msg.scheduledFor}</span>
                      </p>
                      <p className="text-[11px] text-slate-500">{meta.triggerNote}</p>
                      {isSent && msg.sentAt && (
                        <p className="text-[11px] text-emerald-300/90">Dispatched: {msg.sentAt}</p>
                      )}
                    </div>

                    <div className="mt-4">
                      {isSent ? (
                        <span className="inline-flex items-center gap-1.5 rounded-xl border border-emerald-500/25 bg-emerald-500/10 px-3.5 py-2 text-xs font-semibold text-emerald-300">
                          <CheckCheck className="h-4 w-4" /> Delivered (Mock)
                        </span>
                      ) : (
                        <button
                          onClick={() => onSendMessage(msg.id)}
                          className="inline-flex items-center gap-2 rounded-xl bg-[#FF7A1A] px-4 py-2 text-xs font-bold text-white shadow-md shadow-[#FF7A1A]/25 transition hover:bg-orange-500"
                        >
                          <Send className="h-3.5 w-3.5" />
                          Send Now
                        </button>
                      )}
                    </div>
                  </div>

                  <div className="lg:col-span-7">
                    <div className="wa-wallpaper rounded-2xl border border-white/10 p-4">
                      <div className="mb-2 flex items-center gap-1.5 text-[10px] font-semibold uppercase tracking-wide text-slate-400">
                        <ShieldCheck className="h-3.5 w-3.5 text-[#14B8A6]" />
                        Sparkle Studio • WhatsApp Preview
                      </div>
                      <div
                        className={`max-w-[95%] rounded-2xl rounded-tl-sm px-3.5 py-2.5 text-[13px] leading-relaxed shadow ${
                          isSent
                            ? 'bg-[#005C4B]/90 text-emerald-50'
                            : 'bg-[#202C33] text-[#E9EDEF]'
                        }`}
                      >
                        <p>{msg.body}</p>
                        <div className="mt-1.5 flex items-center justify-end gap-1 text-[10px] opacity-75">
                          <span>{isSent ? msg.sentAt || 'Sent' : msg.scheduledFor}</span>
                          <CheckCheck
                            className={`h-3.5 w-3.5 ${isSent ? 'text-sky-300' : 'text-slate-400'}`}
                          />
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            );
          })
        )}
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/App.tsx
import { useCallback, useEffect, useMemo, useState } from 'react';
import type {
  Booking,
  DueItem,
  QueuedMessage,
  Service,
  ToastItem,
  ViewTab,
} from './types';
import { calculateAdvance, formatBDT } from './data/seed';
import { buildWhatsAppMessage } from './data/templates';
import {
  generateId,
  loadInitialSnapshot,
  nowTimeLabel,
  persistSnapshot,
  resetToSeedSnapshot,
} from './data/repository';
import { Navbar } from './components/Navbar';
import { LandingView } from './components/LandingView';
import { BookingView } from './components/BookingView';
import { DashboardView } from './components/DashboardView';
import { QueueView } from './components/QueueView';
import { ToastContainer } from './components/ToastContainer';

export function App() {
  const initial = useMemo(() => loadInitialSnapshot(), []);

  const [activeTab, setActiveTab] = useState<ViewTab>('landing');
  const [bookings, setBookings] = useState<Booking[]>(initial.bookings);
  const [pastDues, setPastDues] = useState<DueItem[]>(initial.pastDues);
  const [messages, setMessages] = useState<QueuedMessage[]>(initial.messages);
  const [toasts, setToasts] = useState<ToastItem[]>([]);

  useEffect(() => {
    persistSnapshot({ bookings, pastDues, messages });
  }, [bookings, pastDues, messages]);

  const dismissToast = useCallback((id: string) => {
    setToasts((prev) => prev.filter((t) => t.id !== id));
  }, []);

  const pushToast = useCallback(
    (title: string, description?: string, variant: ToastItem['variant'] = 'success') => {
      const id = generateId('toast');
      setToasts((prev) => [...prev.slice(-3), { id, title, description, variant }]);
      window.setTimeout(() => {
        setToasts((prev) => prev.filter((t) => t.id !== id));
      }, 4200);
    },
    []
  );

  const queuedCount = useMemo(
    () => messages.filter((m) => m.status === 'Queued').length,
    [messages]
  );

  const handleSelectTab = (tab: ViewTab) => {
    setActiveTab(tab);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleDemoRequest = () => {
    pushToast(
      'Demo mode ready!',
      'Try booking a slot on Sparkle Studio or managing bookings in the Owner Dashboard.',
      'info'
    );
    handleSelectTab('booking');
  };

  const handleResetDemo = () => {
    const fresh = resetToSeedSnapshot();
    setBookings(fresh.bookings);
    setPastDues(fresh.pastDues);
    setMessages(fresh.messages);
    pushToast('Demo data reset', 'Restored fresh Sparkle Studio sample bookings and queue.', 'info');
  };

  const handleConfirmBooking = (input: {
    service: Service;
    dateKey: string;
    dateLabel: string;
    time: string;
    customerName: string;
    phone: string;
  }) => {
    const bookingId = generateId('bk');
    const createdAt = nowTimeLabel();
    const newBooking: Booking = {
      id: bookingId,
      customerName: input.customerName,
      phone: input.phone,
      serviceId: input.service.id,
      serviceName: input.service.name,
      price: input.service.price,
      durationMin: input.service.durationMin,
      advanceAmount: calculateAdvance(input.service.price),
      advancePaid: false,
      dateKey: input.dateKey,
      dateLabel: input.dateLabel,
      time: input.time,
      status: 'Pending',
      createdAt,
    };

    const confirmationText = buildWhatsAppMessage('confirmation', {
      name: input.customerName,
      service: input.service.name,
      date: input.dateLabel,
      time: input.time,
    });

    const reminder1dText = buildWhatsAppMessage('reminder_1d', {
      name: input.customerName,
      service: input.service.name,
      time: input.time,
    });

    const reminder2hText = buildWhatsAppMessage('reminder_2h', {
      name: input.customerName,
      time: input.time,
    });

    const newMessages: QueuedMessage[] = [
      {
        id: generateId('msg'),
        bookingId,
        type: 'confirmation',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: 'Immediate',
        status: 'Queued',
        body: confirmationText,
        createdAt,
      },
      {
        id: generateId('msg'),
        bookingId,
        type: 'reminder_1d',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `1 day before ${input.time}`,
        status: 'Queued',
        body: reminder1dText,
        createdAt,
      },
      {
        id: generateId('msg'),
        bookingId,
        type: 'reminder_2h',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `2 hrs before ${input.time} (${input.dateLabel})`,
        status: 'Queued',
        body: reminder2hText,
        createdAt,
      },
    ];

    setBookings((prev) => [newBooking, ...prev]);
    setMessages((prev) => [...newMessages, ...prev]);

    pushToast(
      `Booking confirmed for ${input.customerName}`,
      `${input.service.name} on ${input.dateLabel} at ${input.time}. 3 WhatsApp messages queued.`,
      'success'
    );

    return { booking: newBooking, confirmationText, queuedCount: newMessages.length };
  };

  const handleConfirmStatus = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;
    setBookings((prev) => prev.map((b) => (b.id === id ? { ...b, status: 'Confirmed' } : b)));
    pushToast('Booking confirmed', `${target.customerName}'s slot is now confirmed.`, 'success');
  };

  const handleMarkAdvancePaid = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;
    setBookings((prev) =>
      prev.map((b) =>
        b.id === id
          ? {
              ...b,
              advancePaid: true,
              status: b.status === 'Pending' ? 'Confirmed' : b.status,
            }
          : b
      )
    );
    pushToast(
      'Advance payment recorded',
      `${formatBDT(target.advanceAmount)} marked paid for ${target.customerName}.`,
      'success'
    );
  };

  const handleMarkDone = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;

    setBookings((prev) => prev.map((b) => (b.id === id ? { ...b, status: 'Done' } : b)));

    const alreadyQueued = messages.some(
      (m) => m.bookingId === id && m.type === 'review_request'
    );

    if (!alreadyQueued) {
      const reviewMsg: QueuedMessage = {
        id: generateId('msg'),
        bookingId: id,
        type: 'review_request',
        customerName: target.customerName,
        phone: target.phone,
        scheduledFor: 'Send now (post-service)',
        status: 'Queued',
        body: buildWhatsAppMessage('review_request', { name: target.customerName }),
        createdAt: nowTimeLabel(),
      };
      setMessages((prev) => [reviewMsg, ...prev]);
      pushToast(
        'Marked Done + Review queued ⭐',
        `Google review request for ${target.customerName} added to Reminder Queue.`,
        'info'
      );
    } else {
      pushToast('Booking marked Done', `${target.customerName}'s service is complete.`, 'success');
    }
  };

  const handleMarkNoShow = (id: string) => {
    const target = bookings.find((b) => b.id === id);
    if (!target) return;
    setBookings((prev) => prev.map((b) => (b.id === id ? { ...b, status: 'No-show' } : b)));
    pushToast(
      'Marked as No-show',
      `${target.time} slot on ${target.dateLabel} is now reopened for booking.`,
      'warning'
    );
  };

  const handleSendDueReminder = (due: DueItem) => {
    const createdAt = nowTimeLabel();
    const dueMsg: QueuedMessage = {
      id: generateId('msg'),
      dueId: due.id,
      bookingId: due.bookingId,
      type: 'due_reminder',
      customerName: due.customerName,
      phone: due.phone,
      scheduledFor: 'Ready to send',
      status: 'Queued',
      body: buildWhatsAppMessage('due_reminder', {
        name: due.customerName,
        amount: due.amount,
      }),
      createdAt,
    };

    setMessages((prev) => [dueMsg, ...prev]);
    setPastDues((prev) =>
      prev.map((d) => (d.id === due.id ? { ...d, lastRemindedAt: createdAt } : d))
    );

    pushToast(
      'Due reminder queued',
      `bKash payment reminder for ${formatBDT(due.amount)} queued for ${due.customerName}.`,
      'warning'
    );
  };

  const handleSendMessage = (id: string) => {
    const target = messages.find((m) => m.id === id);
    if (!target || target.status === 'Sent') return;
    const sentAt = nowTimeLabel();
    setMessages((prev) =>
      prev.map((m) => (m.id === id ? { ...m, status: 'Sent', sentAt } : m))
    );
    pushToast(
      'WhatsApp message sent (mock)',
      `Delivered to ${target.customerName} (${target.phone}).`,
      'success'
    );
  };

  const handleSendAllQueued = () => {
    const count = messages.filter((m) => m.status === 'Queued').length;
    if (count === 0) return;
    const sentAt = nowTimeLabel();
    setMessages((prev) =>
      prev.map((m) => (m.status === 'Queued' ? { ...m, status: 'Sent', sentAt } : m))
    );
    pushToast(
      `${count} message${count > 1 ? 's' : ''} sent (mock)`,
      'All queued WhatsApp messages are now marked as Sent.',
      'success'
    );
  };

  return (
    <div className="min-h-screen bg-[#0B1220] text-white">
      <Navbar
        activeTab={activeTab}
        onSelectTab={handleSelectTab}
        queuedCount={queuedCount}
        onResetDemo={handleResetDemo}
      />

      <main className="pb-14">
        {activeTab === 'landing' && (
          <LandingView onNavigate={handleSelectTab} onDemoRequest={handleDemoRequest} />
        )}
        {activeTab === 'booking' && (
          <BookingView
            bookings={bookings}
            onConfirmBooking={handleConfirmBooking}
            onGoToQueue={() => handleSelectTab('queue')}
            onGoToDashboard={() => handleSelectTab('dashboard')}
          />
        )}
        {activeTab === 'dashboard' && (
          <DashboardView
            bookings={bookings}
            pastDues={pastDues}
            onConfirm={handleConfirmStatus}
            onMarkAdvancePaid={handleMarkAdvancePaid}
            onMarkDone={handleMarkDone}
            onMarkNoShow={handleMarkNoShow}
            onSendDueReminder={handleSendDueReminder}
          />
        )}
        {activeTab === 'queue' && (
          <QueueView
            messages={messages}
            onSendMessage={handleSendMessage}
            onSendAllQueued={handleSendAllQueued}
          />
        )}
      </main>

      <ToastContainer toasts={toasts} onDismiss={dismissToast} />
    </div>
  );
}

export default App;
OPX_EOF

cat << 'OPX_EOF' > src/main.tsx
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import App from './App';
import './index.css';

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>
);
OPX_EOF

echo "Installing dependencies..."
npm install

echo "All files created successfully! Starting dev server on port 5173..."
npm run dev
