set -e

mkdir -p opareex-wa-ai-agent/src/data opareex-wa-ai-agent/src/components
cd opareex-wa-ai-agent

echo "1/4 Creating project config..."

cat << 'OPX_EOF' > package.json
{
  "name": "opareex-whatsapp-ai-agent",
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
        sans: ['"Plus Jakarta Sans"', 'Inter', '"Hind Siliguri"', 'system-ui', 'sans-serif'],
        bn: ['"Hind Siliguri"', '"Plus Jakarta Sans"', 'sans-serif'],
      },
      colors: {
        navy: '#0B1220',
        brand: {
          orange: '#FF7A1A',
          teal: '#14B8A6',
        },
      },
      animation: {
        'fade-in-up': 'fadeInUp 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'slide-in-right': 'slideInRight 0.3s cubic-bezier(0.16, 1, 0.3, 1) forwards',
        'pulse-soft': 'pulseSoft 3.5s ease-in-out infinite',
      },
      keyframes: {
        fadeInUp: {
          '0%': { opacity: '0', transform: 'translateY(12px)' },
          '100%': { opacity: '1', transform: 'translateY(0)' },
        },
        slideInRight: {
          '0%': { opacity: '0', transform: 'translateX(20px)' },
          '100%': { opacity: '1', transform: 'translateX(0)' },
        },
        pulseSoft: {
          '0%, 100%': { opacity: '0.45' },
          '50%': { opacity: '0.85' },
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
    <title>Opareex WhatsApp AI Agent — 24/7 AI Employee</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Hind+Siliguri:wght@400;500;600;700&family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap"
      rel="stylesheet"
    />
  </head>
  <body class="bg-[#0B1220] text-white antialiased selection:bg-[#FF7A1A]/30 selection:text-white">
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
OPX_EOF

echo "2/4 Creating types, data layer, templates & AI engine..."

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
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', system-ui, sans-serif;
    overflow-x: hidden;
  }
}

.glass-card {
  background: linear-gradient(
    145deg,
    rgba(255, 255, 255, 0.055) 0%,
    rgba(255, 255, 255, 0.018) 100%
  );
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border: 1px solid rgba(255, 255, 255, 0.09);
  box-shadow: 0 20px 50px -22px rgba(0, 0, 0, 0.65);
}

.glass-card-hover {
  transition: transform 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;
}
.glass-card-hover:hover {
  transform: translateY(-2px);
  border-color: rgba(255, 122, 26, 0.35);
  box-shadow: 0 22px 52px -22px rgba(255, 122, 26, 0.22);
}

.wa-wallpaper {
  background-color: #0b141a;
  background-image:
    radial-gradient(rgba(255, 255, 255, 0.038) 1px, transparent 1px),
    radial-gradient(rgba(20, 184, 166, 0.032) 1px, transparent 1px);
  background-size: 24px 24px;
  background-position: 0 0, 12px 12px;
}

.no-scrollbar::-webkit-scrollbar {
  display: none;
}
.no-scrollbar {
  -ms-overflow-style: none;
  scrollbar-width: none;
}

::-webkit-scrollbar {
  width: 6px;
  height: 6px;
}
::-webkit-scrollbar-track {
  background: #0b1220;
}
::-webkit-scrollbar-thumb {
  background: rgba(255, 255, 255, 0.14);
  border-radius: 999px;
}
::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 122, 26, 0.5);
}
OPX_EOF

cat << 'OPX_EOF' > src/types.ts
export type ViewTab =
  | 'landing'
  | 'dashboard'
  | 'inbox'
  | 'booking'
  | 'orders'
  | 'agent'
  | 'website'
  | 'reports';

export type ChannelType = 'WhatsApp' | 'Instagram' | 'Website';
export type DetectedLanguage = 'bn' | 'banglish' | 'en';
export type ChatMode = 'ai' | 'human';

export type BookingStatus = 'Pending' | 'Confirmed' | 'Done' | 'Cancelled' | 'No-show';
export type OrderStatus = 'New' | 'Confirmed' | 'Preparing' | 'Delivered';
export type PaidStatus = 'Unpaid' | 'Advance Paid' | 'Paid';

export type MessageType =
  | 'confirmation'
  | 'reminder_1d'
  | 'reminder_2h'
  | 'due_reminder'
  | 'review_request'
  | 'order_confirm';

export interface ServiceItem {
  id: string;
  name: string;
  price: number;
  durationMin: number;
  category: string;
  description: string;
  staffIds: string[];
}

export interface StaffMember {
  id: string;
  name: string;
  role: string;
  availableDays: string;
}

export interface BusinessConfig {
  name: string;
  tagline: string;
  industry: string;
  area: string;
  address: string;
  hours: string;
  bkashNumber: string;
  nagadNumber: string;
  paymentLinkBase: string;
  reviewLink: string;
  advancePercent: number;
  aiMonthlyLimit: number;
  welcomeMessage: string;
  welcomeButtons: string[];
}

export interface EscalationRules {
  complaintToHuman: boolean;
  medicalToHuman: boolean;
  paymentDisputeToHuman: boolean;
  unsureMediaToHuman: boolean;
}

export interface Booking {
  id: string;
  customerName: string;
  phone: string;
  serviceId: string;
  serviceName: string;
  staffName: string;
  price: number;
  durationMin: number;
  advanceAmount: number;
  advancePaid: boolean;
  dateKey: string;
  dateLabel: string;
  time: string;
  status: BookingStatus;
  createdAt: string;
}

export interface OrderItem {
  id: string;
  orderNumber: string;
  customerName: string;
  phone: string;
  itemName: string;
  variant: string;
  qty: number;
  totalAmount: number;
  advanceAmount: number;
  address: string;
  paidStatus: PaidStatus;
  orderStatus: OrderStatus;
  paymentMethod: 'bKash' | 'Nagad';
  paymentLink: string;
  createdAt: string;
  source: 'WhatsApp AI' | 'QR Menu' | 'Manual';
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
}

export interface QueuedMessage {
  id: string;
  bookingId?: string;
  orderId?: string;
  type: MessageType;
  customerName: string;
  phone: string;
  scheduledFor: string;
  status: 'Queued' | 'Sent';
  body: string;
  createdAt: string;
  sentAt?: string;
}

export interface ChatActionButton {
  label: string;
  kind: 'slot' | 'confirm_order' | 'menu' | 'handoff';
  payload: {
    serviceId?: string;
    dateKey?: string;
    dateLabel?: string;
    time?: string;
    itemName?: string;
    variant?: string;
    price?: number;
    address?: string;
    text?: string;
  };
}

export interface ChatMessage {
  id: string;
  sender: 'customer' | 'ai' | 'human';
  text: string;
  time: string;
  attachmentType?: 'voice' | 'photo';
  attachmentLabel?: string;
  language?: DetectedLanguage;
  buttons?: ChatActionButton[];
}

export interface Conversation {
  id: string;
  customerName: string;
  phone: string;
  channel: ChannelType;
  mode: ChatMode;
  language: DetectedLanguage;
  tags: string[];
  notes: string;
  unreadCount: number;
  needsAttention: boolean;
  handoffSummary?: string;
  lastMessageTime: string;
  messages: ChatMessage[];
}

export interface MenuItem {
  id: string;
  name: string;
  category: 'Skincare' | 'Hair Care' | 'Cafe Combo';
  variant: string;
  price: number;
  desc: string;
}

export interface ToastItem {
  id: string;
  title: string;
  description?: string;
  variant: 'success' | 'info' | 'warning' | 'error';
}

export interface AppDataSnapshot {
  business: BusinessConfig;
  rules: EscalationRules;
  services: ServiceItem[];
  staff: StaffMember[];
  bookings: Booking[];
  orders: OrderItem[];
  pastDues: DueItem[];
  queuedMessages: QueuedMessage[];
  conversations: Conversation[];
  aiRepliesUsed: number;
  followUpsSent: number;
}
OPX_EOF

cat << 'OPX_EOF' > src/data/templates.ts
import type { BusinessConfig, MessageType } from '../types';

export function buildWhatsAppTemplate(
  type: MessageType,
  business: BusinessConfig,
  params: {
    name: string;
    service?: string;
    date?: string;
    time?: string;
    amount?: number;
    orderNumber?: string;
    itemName?: string;
    variant?: string;
    paymentLink?: string;
  }
): string {
  const {
    name,
    service = 'appointment',
    date = '',
    time = '',
    amount = 0,
    orderNumber = '#0000',
    itemName = 'order',
    variant = '',
    paymentLink = `${business.paymentLinkBase}/pay`,
  } = params;

  switch (type) {
    case 'confirmation':
      return `Assalamu Alaikum ${name}! Apnar booking confirm hoyeche ✅ ${service}, ${date} ${time} te, ${business.name}, ${business.area}. Advance pathiye slot lock rakhun — bKash: ${business.bkashNumber} / Nagad: ${business.nagadNumber}. Dhonnobad!`;

    case 'reminder_1d':
      return `Reminder: Agamikal ${time} te apnar ${service} booking ache ${business.name} te. Somoy moto ashle amra ready thakbo In Sha Allah.`;

    case 'reminder_2h':
      return `Apnar booking ar 2 ghonta pore (${time}). Location: ${business.area}. Kono problem hole ei number e janaben.`;

    case 'due_reminder':
      return `Assalamu Alaikum ${name}, apnar ৳${amount.toLocaleString('en-US')} due baki ache. bKash (Personal): ${business.bkashNumber} e pathiye screenshot din, please. Dhonnobad!`;

    case 'review_request':
      return `Dhonnobad ${name}! Service valo lagle Google e ekta choto review dile khub upokar hobe ⭐ ${business.reviewLink}`;

    case 'order_confirm':
      return `Assalamu Alaikum ${name}! Order ${orderNumber} confirm hoyeche ✅ Item: ${itemName}${variant ? ` (${variant})` : ''}. Total: ৳${amount.toLocaleString('en-US')}. Payment link (bKash/Nagad): ${paymentLink} — Dhonnobad, ${business.name}!`;
  }
}

export const MESSAGE_TYPE_META: Record<
  MessageType,
  { label: string; badgeClass: string }
> = {
  confirmation: {
    label: 'Booking Confirmation',
    badgeClass: 'bg-teal-500/15 text-teal-300 border-teal-500/30',
  },
  reminder_1d: {
    label: '1-Day Reminder',
    badgeClass: 'bg-sky-500/15 text-sky-300 border-sky-500/30',
  },
  reminder_2h: {
    label: '2-Hour Reminder',
    badgeClass: 'bg-indigo-500/15 text-indigo-300 border-indigo-500/30',
  },
  due_reminder: {
    label: 'Due Reminder (bKash)',
    badgeClass: 'bg-[#FF7A1A]/15 text-orange-300 border-[#FF7A1A]/35',
  },
  review_request: {
    label: 'Review Request',
    badgeClass: 'bg-amber-400/15 text-amber-200 border-amber-400/35',
  },
  order_confirm: {
    label: 'Order Confirmation',
    badgeClass: 'bg-emerald-500/15 text-emerald-300 border-emerald-500/30',
  },
};
OPX_EOF

cat << 'OPX_EOF' > src/data/seed.ts
import type { AppDataSnapshot, MenuItem } from '../types';
import { buildWhatsAppTemplate } from './templates';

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

export const TIME_SLOTS = [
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

export function formatBDT(amount: number): string {
  return `৳${Math.round(amount).toLocaleString('en-US')}`;
}

export function calcAdvance(price: number, percent = 30): number {
  return Math.max(200, Math.round(((price * percent) / 100) / 100) * 100);
}

export const STORE_MENU_ITEMS: MenuItem[] = [
  {
    id: 'mn-1',
    name: 'Glow Vitamin C Serum',
    category: 'Skincare',
    variant: '30 ml Dropper',
    price: 1250,
    desc: 'Brightening daily serum suited for humid Dhaka weather.',
  },
  {
    id: 'mn-2',
    name: 'Keratin Repair Hair Mask',
    category: 'Hair Care',
    variant: '250 g Jar',
    price: 950,
    desc: 'Salon-grade smoothing mask for dry & heat-styled hair.',
  },
  {
    id: 'mn-3',
    name: 'Hydra Rice Facial Cleanser',
    category: 'Skincare',
    variant: '120 ml Tube',
    price: 680,
    desc: 'Gentle foaming cleanser for sensitive & combination skin.',
  },
  {
    id: 'mn-4',
    name: 'Bridal Prep Glow Kit',
    category: 'Skincare',
    variant: '3-Piece Box',
    price: 2600,
    desc: 'Cleanser, serum & sheet masks packed for event week.',
  },
  {
    id: 'mn-5',
    name: 'Iced Matcha Latte',
    category: 'Cafe Combo',
    variant: 'Regular (350 ml)',
    price: 320,
    desc: 'Freshly whisked studio bar drink for waiting guests.',
  },
  {
    id: 'mn-6',
    name: 'Chicken Club Sandwich',
    category: 'Cafe Combo',
    variant: 'Full Plate + Fries',
    price: 420,
    desc: 'Popular QR table snack order while getting hair spa.',
  },
];

export const FAQ_ITEMS = [
  {
    q: 'Does the AI invent prices or services that I do not offer?',
    a: 'No. The agent strictly reads from your saved business profile, service list, and hours inside Agent Setup. If something is missing, it politely asks your team to jump in.',
  },
  {
    q: 'How does human handoff work for medical questions or complaints?',
    a: 'When a customer mentions pain, allergy, pregnancy, complaint, refund, or payment dispute, the AI pauses automatically, switches the chat to Human mode, and attaches a short summary for your staff.',
  },
  {
    q: 'Does it support Bangla, Banglish, and English in the same chat?',
    a: 'Yes. It auto-detects Bengali script, Banglish (like "bridal makeover er price koto?"), and English — and replies naturally in the same language.',
  },
  {
    q: 'Are Meta WhatsApp API charges included in ৳1,499/month?',
    a: 'Our platform fee covers the AI agent, booking engine, CRM, orders, reminders, and templates with no hidden per-message markup. Official Meta conversation charges (when connected) are billed directly by Meta.',
  },
  {
    q: 'How do I start with the ৳9,999 setup?',
    a: 'You test a free live demo first using your own services. If you like it, we take a 50% advance to complete your done-for-you setup and collect the remaining 50% after go-live.',
  },
];

export function createSeedSnapshot(): AppDataSnapshot {
  const today = getOffsetDate(0);
  const tomorrow = getOffsetDate(1);
  const todayKey = toDateKey(today);
  const tomorrowKey = toDateKey(tomorrow);
  const todayLabel = formatShortDate(today);
  const tomorrowLabel = formatShortDate(tomorrow);

  const business = {
    name: 'Sparkle Studio & Glow',
    tagline: 'Beauty Salon, Skincare Bar & Studio Cafe',
    industry: 'Salon & Beauty',
    area: 'Dhanmondi',
    address: 'House 42, Road 27 (Old), Dhanmondi, Dhaka 1209',
    hours: '10:00 AM – 8:00 PM (Open 7 Days)',
    bkashNumber: '01XXXXXXXXX',
    nagadNumber: '01XXXXXXXXX',
    paymentLinkBase: 'https://opareex.pay/sparkle',
    reviewLink: 'https://g.page/r/sparkle-studio-dhaka/review',
    advancePercent: 30,
    aiMonthlyLimit: 5000,
    welcomeMessage:
      'Assalamu Alaikum! Welcome to Sparkle Studio & Glow, Dhanmondi. Ami apnar 24/7 AI assistant — ki help korte pari?',
    welcomeButtons: [
      'Price List',
      'Book Appointment',
      'Order Products',
      'Location & Hours',
      'Talk to Human',
    ],
  };

  const rules = {
    complaintToHuman: true,
    medicalToHuman: true,
    paymentDisputeToHuman: true,
    unsureMediaToHuman: true,
  };

  const staff = [
    { id: 'st-1', name: 'Naila Ferdous', role: 'Lead Bridal Artist', availableDays: 'Sat–Thu' },
    { id: 'st-2', name: 'Rima Akter', role: 'Hair & Spa Specialist', availableDays: 'Daily' },
    { id: 'st-3', name: 'Dr. Tania Karim', role: 'Skin Aesthetician', availableDays: 'Sun–Thu' },
  ];

  const services = [
    {
      id: 'bridal-makeover',
      name: 'Bridal Makeover',
      price: 8500,
      durationMin: 120,
      category: 'Bridal',
      description: 'HD bridal makeup, hair styling, draping & lashes.',
      staffIds: ['st-1'],
    },
    {
      id: 'party-makeup',
      name: 'Party Makeup',
      price: 3500,
      durationMin: 60,
      category: 'Makeup',
      description: 'Soft-glam evening makeup with blow-dry finish.',
      staffIds: ['st-1'],
    },
    {
      id: 'hair-spa',
      name: 'Hair Spa',
      price: 1800,
      durationMin: 45,
      category: 'Hair',
      description: 'Keratin steam therapy & scalp relaxation massage.',
      staffIds: ['st-2'],
    },
    {
      id: 'hydrating-facial',
      name: 'Hydrating Facial',
      price: 2200,
      durationMin: 60,
      category: 'Skin',
      description: 'Deep cleanse glow facial with soothing hydration mask.',
      staffIds: ['st-3'],
    },
    {
      id: 'haircut',
      name: 'Haircut',
      price: 600,
      durationMin: 30,
      category: 'Hair',
      description: 'Consultation, precision trim/layer cut & styling.',
      staffIds: ['st-2'],
    },
  ];

  const bookings = [
    {
      id: 'bk-1',
      customerName: 'Nusrat Jahan',
      phone: '01712-458921',
      serviceId: 'bridal-makeover',
      serviceName: 'Bridal Makeover',
      staffName: 'Naila Ferdous',
      price: 8500,
      durationMin: 120,
      advanceAmount: 2500,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '10:00 AM',
      status: 'Done' as const,
      createdAt: 'Yesterday, 06:15 PM',
    },
    {
      id: 'bk-2',
      customerName: 'Farhana Akter',
      phone: '01819-773402',
      serviceId: 'party-makeup',
      serviceName: 'Party Makeup',
      staffName: 'Naila Ferdous',
      price: 3500,
      durationMin: 60,
      advanceAmount: 1000,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '12:00 PM',
      status: 'Confirmed' as const,
      createdAt: 'Yesterday, 09:40 PM',
    },
    {
      id: 'bk-3',
      customerName: 'Tasnim Chowdhury',
      phone: '01674-229183',
      serviceId: 'hair-spa',
      serviceName: 'Hair Spa',
      staffName: 'Rima Akter',
      price: 1800,
      durationMin: 45,
      advanceAmount: 500,
      advancePaid: false,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '02:00 PM',
      status: 'Pending' as const,
      createdAt: 'Today, 08:30 AM',
    },
    {
      id: 'bk-4',
      customerName: 'Samia Rahman',
      phone: '01911-664512',
      serviceId: 'hydrating-facial',
      serviceName: 'Hydrating Facial',
      staffName: 'Dr. Tania Karim',
      price: 2200,
      durationMin: 60,
      advanceAmount: 700,
      advancePaid: true,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '04:00 PM',
      status: 'Confirmed' as const,
      createdAt: 'Yesterday, 04:10 PM',
    },
    {
      id: 'bk-5',
      customerName: 'Maliha Islam',
      phone: '01755-882314',
      serviceId: 'haircut',
      serviceName: 'Haircut',
      staffName: 'Rima Akter',
      price: 600,
      durationMin: 30,
      advanceAmount: 200,
      advancePaid: false,
      dateKey: todayKey,
      dateLabel: todayLabel,
      time: '06:00 PM',
      status: 'No-show' as const,
      createdAt: '2 days ago',
    },
    {
      id: 'bk-6',
      customerName: 'Raisa Karim',
      phone: '01842-331908',
      serviceId: 'bridal-makeover',
      serviceName: 'Bridal Makeover',
      staffName: 'Naila Ferdous',
      price: 8500,
      durationMin: 120,
      advanceAmount: 2500,
      advancePaid: true,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '11:00 AM',
      status: 'Confirmed' as const,
      createdAt: '2 days ago',
    },
    {
      id: 'bk-7',
      customerName: 'Sabrina Haque',
      phone: '01798-203415',
      serviceId: 'hair-spa',
      serviceName: 'Hair Spa',
      staffName: 'Rima Akter',
      price: 1800,
      durationMin: 45,
      advanceAmount: 500,
      advancePaid: true,
      dateKey: tomorrowKey,
      dateLabel: tomorrowLabel,
      time: '05:00 PM',
      status: 'Confirmed' as const,
      createdAt: 'Yesterday, 07:45 PM',
    },
  ];

  const orders = [
    {
      id: 'ord-1',
      orderNumber: '#1041',
      customerName: 'Anika Hossain',
      phone: '01721-334910',
      itemName: 'Glow Vitamin C Serum',
      variant: '30 ml Dropper',
      qty: 1,
      totalAmount: 1250,
      advanceAmount: 400,
      address: 'House 18, Road 11, Banani, Dhaka',
      paidStatus: 'Advance Paid' as const,
      orderStatus: 'Confirmed' as const,
      paymentMethod: 'bKash' as const,
      paymentLink: 'https://opareex.pay/sparkle/1041',
      createdAt: 'Today, 09:12 AM',
      source: 'WhatsApp AI' as const,
    },
    {
      id: 'ord-2',
      orderNumber: '#1042',
      customerName: 'Tahmidul Islam',
      phone: '01844-119204',
      itemName: 'Chicken Club Sandwich',
      variant: 'Table 04 • Dine-in',
      qty: 2,
      totalAmount: 840,
      advanceAmount: 0,
      address: 'QR Menu • Table 04, Dhanmondi Lounge',
      paidStatus: 'Paid' as const,
      orderStatus: 'Preparing' as const,
      paymentMethod: 'Nagad' as const,
      paymentLink: 'https://opareex.pay/sparkle/1042',
      createdAt: 'Today, 11:05 AM',
      source: 'QR Menu' as const,
    },
    {
      id: 'ord-3',
      orderNumber: '#1043',
      customerName: 'Fariha Mim',
      phone: '01688-902311',
      itemName: 'Bridal Prep Glow Kit',
      variant: '3-Piece Box',
      qty: 1,
      totalAmount: 2600,
      advanceAmount: 800,
      address: 'Sector 7, Uttara, Dhaka',
      paidStatus: 'Unpaid' as const,
      orderStatus: 'New' as const,
      paymentMethod: 'bKash' as const,
      paymentLink: 'https://opareex.pay/sparkle/1043',
      createdAt: 'Today, 12:20 PM',
      source: 'WhatsApp AI' as const,
    },
  ];

  const pastDues = [
    {
      id: 'due-1',
      customerName: 'Mehzabin Alam',
      phone: '01714-882109',
      serviceName: 'Bridal Makeover (Balance)',
      amount: 3500,
      daysOverdue: 6,
      lastRemindedAt: '3 days ago',
    },
    {
      id: 'due-2',
      customerName: 'Tanjila Noor',
      phone: '01822-391044',
      serviceName: 'Party Makeup + Hair',
      amount: 1800,
      daysOverdue: 3,
    },
  ];

  const queuedMessages = [
    {
      id: 'q-1',
      bookingId: 'bk-2',
      type: 'reminder_2h' as const,
      customerName: 'Farhana Akter',
      phone: '01819-773402',
      scheduledFor: 'Today, 10:00 AM',
      status: 'Queued' as const,
      body: buildWhatsAppTemplate('reminder_2h', business, {
        name: 'Farhana Akter',
        time: '12:00 PM',
      }),
      createdAt: 'Yesterday, 09:40 PM',
    },
    {
      id: 'q-2',
      bookingId: 'bk-6',
      type: 'reminder_1d' as const,
      customerName: 'Raisa Karim',
      phone: '01842-331908',
      scheduledFor: 'Today, 11:00 AM',
      status: 'Queued' as const,
      body: buildWhatsAppTemplate('reminder_1d', business, {
        name: 'Raisa Karim',
        service: 'Bridal Makeover',
        time: '11:00 AM',
      }),
      createdAt: '2 days ago',
    },
    {
      id: 'q-3',
      type: 'due_reminder' as const,
      customerName: 'Tanjila Noor',
      phone: '01822-391044',
      scheduledFor: 'Ready to send',
      status: 'Queued' as const,
      body: buildWhatsAppTemplate('due_reminder', business, {
        name: 'Tanjila Noor',
        amount: 1800,
      }),
      createdAt: 'Today, 09:00 AM',
    },
    {
      id: 'q-4',
      orderId: 'ord-1',
      type: 'order_confirm' as const,
      customerName: 'Anika Hossain',
      phone: '01721-334910',
      scheduledFor: 'Today, 09:13 AM',
      status: 'Sent' as const,
      body: buildWhatsAppTemplate('order_confirm', business, {
        name: 'Anika Hossain',
        orderNumber: '#1041',
        itemName: 'Glow Vitamin C Serum',
        variant: '30 ml Dropper',
        amount: 1250,
        paymentLink: 'https://opareex.pay/sparkle/1041',
      }),
      createdAt: 'Today, 09:12 AM',
      sentAt: 'Today, 09:13 AM',
    },
    {
      id: 'q-5',
      bookingId: 'bk-1',
      type: 'review_request' as const,
      customerName: 'Nusrat Jahan',
      phone: '01712-458921',
      scheduledFor: 'Today, 12:15 PM',
      status: 'Sent' as const,
      body: buildWhatsAppTemplate('review_request', business, {
        name: 'Nusrat Jahan',
      }),
      createdAt: 'Today, 12:10 PM',
      sentAt: 'Today, 12:15 PM',
    },
  ];

  const conversations = [
    {
      id: 'conv-1',
      customerName: 'Tasnim Chowdhury',
      phone: '01674-229183',
      channel: 'WhatsApp' as const,
      mode: 'ai' as const,
      language: 'banglish' as const,
      tags: ['Hot Lead', 'Hair Spa'],
      notes: 'Asked for afternoon slot. Needs bKash advance confirmation.',
      unreadCount: 1,
      needsAttention: false,
      lastMessageTime: '2m ago',
      messages: [
        {
          id: 'cm-1',
          sender: 'customer' as const,
          text: 'Apu hair spa er price koto ar ajke slot ache?',
          time: '12:18 PM',
          language: 'banglish' as const,
        },
        {
          id: 'cm-2',
          sender: 'ai' as const,
          text: 'Assalamu Alaikum Tasnim! Hair Spa er price ৳1,800 (45 min). Ajker free slot gulo niche dilam — ek click e book korun:',
          time: '12:18 PM',
          language: 'banglish' as const,
          buttons: [
            {
              label: 'Today • 03:00 PM',
              kind: 'slot' as const,
              payload: { serviceId: 'hair-spa', dateKey: todayKey, dateLabel: todayLabel, time: '03:00 PM' },
            },
            {
              label: 'Today • 05:00 PM',
              kind: 'slot' as const,
              payload: { serviceId: 'hair-spa', dateKey: todayKey, dateLabel: todayLabel, time: '05:00 PM' },
            },
          ],
        },
      ],
    },
    {
      id: 'conv-2',
      customerName: 'Sadia Afrin',
      phone: '01733-552198',
      channel: 'Instagram' as const,
      mode: 'human' as const,
      language: 'bn' as const,
      tags: ['Handoff', 'Medical Check'],
      notes: 'Sensitive skin / allergy concern before Hydrating Facial.',
      unreadCount: 2,
      needsAttention: true,
      handoffSummary:
        'Customer reports mild skin allergy & asks if Hydrating Facial is safe during pregnancy. AI paused per Medical Rule -> escalated to Dr. Tania Karim.',
      lastMessageTime: '9m ago',
      messages: [
        {
          id: 'cm-3',
          sender: 'customer' as const,
          text: 'আমার স্কিনে একটু অ্যালার্জি আছে, প্রেগন্যান্সিতে হাইড্রেটিং ফেসিয়াল করা যাবে?',
          time: '12:10 PM',
          language: 'bn' as const,
        },
        {
          id: 'cm-4',
          sender: 'ai' as const,
          text: 'ধন্যবাদ আপনার প্রশ্নের জন্য। স্কিন অ্যালার্জি বা প্রেগন্যান্সি সম্পর্কিত বিষয়ে আমাদের এক্সপার্ট টিম আপনাকে সরাসরি উত্তর দেবেন। আমি চ্যাটটি হিউম্যান স্পেশালিস্টের কাছে পাঠিয়েছি।',
          time: '12:10 PM',
          language: 'bn' as const,
        },
      ],
    },
    {
      id: 'conv-3',
      customerName: 'Fariha Mim',
      phone: '01688-902311',
      channel: 'WhatsApp' as const,
      mode: 'ai' as const,
      language: 'en' as const,
      tags: ['Order', 'bKash Pending'],
      notes: 'Ordered Bridal Prep Glow Kit (#1043), waiting for ৳800 advance.',
      unreadCount: 0,
      needsAttention: false,
      lastMessageTime: '28m ago',
      messages: [
        {
          id: 'cm-5',
          sender: 'customer' as const,
          text: 'Voice note (0:14): Want to order the Bridal Prep Glow Kit to Uttara Sector 7.',
          time: '11:51 AM',
          attachmentType: 'voice' as const,
          attachmentLabel: 'Voice note • 0:14',
          language: 'en' as const,
        },
        {
          id: 'cm-6',
          sender: 'ai' as const,
          text: 'Got your voice note! Order #1043 read-back: 1× Bridal Prep Glow Kit (3-Piece Box) — ৳2,600, Delivery: Sector 7, Uttara. Please send ৳800 advance via bKash (01XXXXXXXXX) to dispatch.',
          time: '11:52 AM',
          language: 'en' as const,
        },
      ],
    },
    {
      id: 'conv-4',
      customerName: 'Rashedul Karim',
      phone: '01915-774021',
      channel: 'Website' as const,
      mode: 'ai' as const,
      language: 'banglish' as const,
      tags: ['Inquiry'],
      notes: 'Checking hours & gift voucher for wife.',
      unreadCount: 0,
      needsAttention: false,
      lastMessageTime: '1h ago',
      messages: [
        {
          id: 'cm-7',
          sender: 'customer' as const,
          text: 'Bhai location kothay ar kokhon open thake?',
          time: '11:10 AM',
          language: 'banglish' as const,
        },
        {
          id: 'cm-8',
          sender: 'ai' as const,
          text: 'Amader address: House 42, Road 27 (Old), Dhanmondi, Dhaka 1209. Hours: 10:00 AM – 8:00 PM (Open 7 Days). Kono booking lagle ekhanei janan!',
          time: '11:10 AM',
          language: 'banglish' as const,
        },
      ],
    },
  ];

  return {
    business,
    rules,
    services,
    staff,
    bookings,
    orders,
    pastDues,
    queuedMessages,
    conversations,
    aiRepliesUsed: 1248,
    followUpsSent: 312,
  };
}
OPX_EOF

cat << 'OPX_EOF' > src/data/repository.ts
import type { AppDataSnapshot } from '../types';
import { createSeedSnapshot } from './seed';

/**
 * Local storage persistence layer for demo mode.
 * Replace loadSnapshot / saveSnapshot / dispatchWhatsAppMessage with
 * Supabase + Meta WhatsApp Cloud API webhook calls when moving to production.
 */
const STORAGE_KEY = 'opareex_wa_ai_agent_v1';

export interface WhatsAppDispatchPayload {
  to: string;
  body: string;
  templateType?: string;
}

export async function dispatchWhatsAppMessageMock(
  payload: WhatsAppDispatchPayload
): Promise<{ status: 'mock_sent'; providerId: string; to: string }> {
  // Future Meta Cloud API call: POST https://graph.facebook.com/v21.0/{PHONE_NUMBER_ID}/messages
  return {
    status: 'mock_sent',
    providerId: `meta_mock_${Date.now().toString(36)}`,
    to: payload.to,
  };
}

export function loadSnapshot(): AppDataSnapshot {
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as AppDataSnapshot;
      if (parsed && parsed.business && Array.isArray(parsed.bookings) && Array.isArray(parsed.conversations)) {
        return parsed;
      }
    }
  } catch {
    // Ignore invalid storage cache.
  }
  return createSeedSnapshot();
}

export function saveSnapshot(snapshot: AppDataSnapshot): void {
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(snapshot));
  } catch {
    // Ignore storage quota errors.
  }
}

export function resetSnapshot(): AppDataSnapshot {
  const seed = createSeedSnapshot();
  saveSnapshot(seed);
  return seed;
}

export function genId(prefix: string): string {
  return `${prefix}-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 6)}`;
}

export function nowLabel(): string {
  return new Date().toLocaleTimeString('en-US', {
    hour: '2-digit',
    minute: '2-digit',
  });
}
OPX_EOF

cat << 'OPX_EOF' > src/data/aiEngine.ts
import type {
  Booking,
  BusinessConfig,
  ChatActionButton,
  DetectedLanguage,
  EscalationRules,
  ServiceItem,
} from '../types';
import { TIME_SLOTS, formatBDT, getNextSevenDays, calcAdvance, STORE_MENU_ITEMS } from './seed';

export interface AIResponseResult {
  reply: string;
  language: DetectedLanguage;
  buttons?: ChatActionButton[];
  escalate?: boolean;
  handoffSummary?: string;
}

export function detectLanguage(text: string): DetectedLanguage {
  if (/[\u0980-\u09FF]/.test(text)) return 'bn';
  const banglishTokens = [
    'koto',
    'dam',
    'ache',
    'ase',
    'lagbe',
    'korbo',
    'korte',
    'chai',
    'hobe',
    'kobe',
    'kokhon',
    'kothay',
    'thikana',
    'ajke',
    'kalke',
    'agamikal',
    'bhai',
    'apu',
    'taka',
    'baki',
    'dhonnobad',
    'assalamu',
    'salaam',
    'plz',
    'ekta',
    'pathao',
    'kinbo',
    'dorkar',
    'somossa',
    'valo',
  ];
  const lower = text.toLowerCase();
  const hits = banglishTokens.filter((w) => lower.includes(w)).length;
  return hits >= 1 ? 'banglish' : 'en';
}

function findAvailableSlots(bookings: Booking[], dateKey: string, limit = 3): string[] {
  const taken = new Set(
    bookings
      .filter((b) => b.dateKey === dateKey && b.status !== 'No-show' && b.status !== 'Cancelled')
      .map((b) => b.time)
  );
  return TIME_SLOTS.filter((slot) => !taken.has(slot)).slice(0, limit);
}

/**
 * Deterministic demo AI engine:
 * - Grounded strictly in business config & services (never invents prices)
 * - Detects Bangla / Banglish / English mixed input
 * - Escalates complaints, medical queries, payment disputes & uncertain media
 */
export function runAIAgent(input: {
  text: string;
  attachmentType?: 'voice' | 'photo';
  business: BusinessConfig;
  rules: EscalationRules;
  services: ServiceItem[];
  bookings: Booking[];
}): AIResponseResult {
  const { text, attachmentType, business, rules, services, bookings } = input;
  const lower = text.toLowerCase();
  const language = detectLanguage(text);
  const days = getNextSevenDays();

  // 1) Escalation: medical / allergy / pain / pregnancy
  const medicalWords = [
    'allergy',
    'rash',
    'pain',
    'burn',
    'infection',
    'pregnant',
    'pregnancy',
    'medicine',
    'doctor',
    'bleeding',
    'swelling',
    'অ্যালার্জি',
    'ব্যথা',
    'প্রেগন্যান্সি',
    'ডাক্তার',
    'ওষুধ',
    'সংক্রমণ',
  ];
  if (rules.medicalToHuman && medicalWords.some((w) => lower.includes(w))) {
    const reply =
      language === 'bn'
        ? 'আপনার স্বাস্থ্য ও নিরাপত্তার কথা ভেবে বিষয়টি আমাদের এক্সপার্ট টিমের কাছে পাঠাচ্ছি। একজন স্পেশালিস্ট খুব শীঘ্রই উত্তর দেবেন।'
        : language === 'banglish'
          ? 'Health/allergy related bishoy tai ami safe side e amader specialist team er kache chat ta pathacchi. Khub shighroi human reply paben.'
          : 'For your safety, I am escalating this health/skin question to our specialist team right away. A human will reply shortly.';
    return {
      reply,
      language,
      escalate: true,
      handoffSummary: `Medical/allergy concern detected: "${text.slice(0, 120)}". Paused AI per escalation rule.`,
    };
  }

  // 2) Escalation: complaint / refund / dispute
  const complaintWords = [
    'complaint',
    'worst',
    'terrible',
    'scam',
    'rude',
    'bad service',
    'disappointed',
    'refund',
    'wrong charge',
    'double charge',
    'payment issue',
    'dispute',
    'money back',
    'অভিযোগ',
    'খারাপ',
    'রিফান্ড',
    'ভুল চার্জ',
    'সমস্যা',
    'ফিরিয়ে',
  ];
  if (
    (rules.complaintToHuman || rules.paymentDisputeToHuman) &&
    complaintWords.some((w) => lower.includes(w))
  ) {
    const reply =
      language === 'bn'
        ? 'অসুবিধার জন্য আমরা আন্তরিকভাবে দুঃখিত। আমি আপনার চ্যাটটি সরাসরি আমাদের ম্যানেজারের কাছে পাঠিয়ে দিয়েছি — উনি দ্রুত সমাধান দেবেন।'
        : language === 'banglish'
          ? 'Ei problem tar jonno khub dukkhito! Ami chat ta direct amader manager er kache forward korchi — khub taratari human team solve korbe.'
          : 'I am really sorry for the trouble. I have paused automation and handed this directly to our manager with a summary so they can resolve it quickly.';
    return {
      reply,
      language,
      escalate: true,
      handoffSummary: `Complaint / payment dispute detected: "${text.slice(0, 120)}". Requires manager follow-up.`,
    };
  }

  // 3) Manual talk-to-human trigger
  if (lower.includes('human') || lower.includes('agent') || lower.includes('manush') || lower.includes('manager')) {
    return {
      reply:
        language === 'bn'
          ? 'অবশ্যই! আমি আপনার চ্যাটটি আমাদের টিমের কাছে পাঠাচ্ছি। একটু অপেক্ষা করুন।'
          : language === 'banglish'
            ? 'Ji sure! Ami chat ta amader team member er kache diye dicchi. Ektu wait korun.'
            : 'Of course! Handing this chat over to our team now. Someone will be right with you.',
      language,
      escalate: true,
      handoffSummary: 'Customer explicitly requested a human team member.',
    };
  }

  // 4) Voice note / photo handling
  if (attachmentType === 'voice') {
    const escalate = rules.unsureMediaToHuman;
    return {
      reply:
        language === 'bn'
          ? 'আপনার ভয়েস নোটটি পেয়েছি। সঠিকভাবে বুঝতে আমাদের টিমকেও চেক করতে দিয়েছি — চাইলে লিখেও জানাতে পারেন।'
          : language === 'banglish'
            ? 'Apnar voice note ta peyechi! Accurate reply er jonno amader team ke check korte diyeci. Chaile text eo likhe dite paren.'
            : 'Received your voice note! I have flagged it for our team to double-check so nothing is missed — feel free to type a quick summary too.',
      language,
      escalate,
      handoffSummary: escalate
        ? 'Voice note received — flagged for human confirmation.'
        : undefined,
    };
  }

  if (attachmentType === 'photo') {
    const escalate = rules.unsureMediaToHuman;
    return {
      reply:
        language === 'bn'
          ? 'ছবিটি পেয়েছি (পেমেন্ট স্ক্রিনশট বা রেফারেন্স লুক)। আমাদের টিম ভেরিফাই করে দ্রুত কনফার্ম করবে।'
          : language === 'banglish'
            ? 'Chobi ta peyechi (payment screenshot/reference look)! Amader team verify kore shighroi confirm korbe.'
            : 'Got your photo! Our team will review/verify it (screenshot or reference style) and confirm shortly.',
      language,
      escalate,
      handoffSummary: escalate
        ? 'Customer shared a photo/screenshot — verify payment or reference.'
        : undefined,
    };
  }

  // 5) Location & Hours
  if (
    lower.includes('hour') ||
    lower.includes('open') ||
    lower.includes('location') ||
    lower.includes('address') ||
    lower.includes('kothay') ||
    lower.includes('thikana') ||
    lower.includes('kokhon') ||
    lower.includes('খোলা') ||
    lower.includes('ঠিকানা')
  ) {
    const reply =
      language === 'bn'
        ? `আমাদের ঠিকানা: ${business.address}। সময়: ${business.hours}। বুকিং করতে চাইলে সার্ভিসের নাম লিখুন।`
        : language === 'banglish'
          ? `Amader location: ${business.address}. Open: ${business.hours}. Booking korte chaile service er nam likhun!`
          : `We are located at ${business.address}. Working hours: ${business.hours}. Let me know if you want to book a slot!`;
    return { reply, language };
  }

  // 6) Order intent (read-back strictly from STORE_MENU_ITEMS)
  if (
    lower.includes('order') ||
    lower.includes('serum') ||
    lower.includes('mask') ||
    lower.includes('kit') ||
    lower.includes('cleanser') ||
    lower.includes('matcha') ||
    lower.includes('sandwich') ||
    lower.includes('kinbo') ||
    lower.includes('অর্ডার')
  ) {
    const matchedItem =
      STORE_MENU_ITEMS.find((m) =>
        m.name
          .toLowerCase()
          .split(' ')
          .some((tok) => tok.length > 3 && lower.includes(tok))
      ) ?? STORE_MENU_ITEMS[0];
    const adv = calcAdvance(matchedItem.price, business.advancePercent);
    const reply =
      language === 'bn'
        ? `অর্ডার রিড-ব্যাক: ১× ${matchedItem.name} (${matchedItem.variant}) — ${formatBDT(matchedItem.price)}। কনফার্ম করতে নিচের বাটনে চাপুন, সাথে bKash/Nagad অ্যাডভান্স (${formatBDT(adv)}) লিংক পাবেন।`
        : language === 'banglish'
          ? `Order read-back: 1× ${matchedItem.name} (${matchedItem.variant}) — ${formatBDT(matchedItem.price)}. Confirm korte niche click korun; bKash/Nagad advance (${formatBDT(adv)}) link chole jabe!`
          : `Order read-back: 1× ${matchedItem.name} (${matchedItem.variant}) — ${formatBDT(matchedItem.price)}. Tap below to confirm and get your bKash/Nagad (${formatBDT(adv)} advance) payment link.`;
    return {
      reply,
      language,
      buttons: [
        {
          label: `Confirm Order • ${formatBDT(matchedItem.price)}`,
          kind: 'confirm_order',
          payload: {
            itemName: matchedItem.name,
            variant: matchedItem.variant,
            price: matchedItem.price,
            address: 'Dhaka (confirm address in chat)',
          },
        },
      ],
    };
  }

  // 7) Service-specific price/booking lookup (strictly from business services)
  const matchedService = services.find((s) => {
    const nameLower = s.name.toLowerCase();
    return (
      lower.includes(nameLower) ||
      nameLower.split(' ').some((tok) => tok.length > 3 && lower.includes(tok))
    );
  });

  if (matchedService) {
    const targetDay = lower.includes('tomorrow') || lower.includes('kalke') || lower.includes('agamikal') || lower.includes('আগামীকাল')
      ? days[1]
      : days[0];
    const freeSlots = findAvailableSlots(bookings, targetDay.key, 3);
    const adv = calcAdvance(matchedService.price, business.advancePercent);
    const slotButtons: ChatActionButton[] = freeSlots.map((slot) => ({
      label: `${targetDay.weekday} • ${slot}`,
      kind: 'slot',
      payload: {
        serviceId: matchedService.id,
        dateKey: targetDay.key,
        dateLabel: targetDay.label,
        time: slot,
      },
    }));

    const reply =
      language === 'bn'
        ? `${matchedService.name} এর চার্জ ${formatBDT(matchedService.price)} (${matchedService.durationMin} মিনিট)। অ্যাডভান্স: ${formatBDT(adv)} (bKash/Nagad)। ${targetDay.weekday} এর ফ্রি স্লট নিচে দিলাম:`
        : language === 'banglish'
          ? `${matchedService.name} er price ${formatBDT(matchedService.price)} (${matchedService.durationMin} min). Advance ${formatBDT(adv)} (bKash/Nagad). ${targetDay.weekday} er free slot gulo:`
          : `${matchedService.name} is ${formatBDT(matchedService.price)} (${matchedService.durationMin} min). Suggested advance: ${formatBDT(adv)} via bKash/Nagad. Free slots for ${targetDay.weekday}:`;

    return {
      reply,
      language,
      buttons: slotButtons.length > 0 ? slotButtons : undefined,
    };
  }

  // 8) General price list or booking request
  if (
    lower.includes('price') ||
    lower.includes('list') ||
    lower.includes('koto') ||
    lower.includes('dam') ||
    lower.includes('book') ||
    lower.includes('slot') ||
    lower.includes('appointment') ||
    lower.includes('দাম') ||
    lower.includes('বুক')
  ) {
    const listText = services
      .map((s) => `• ${s.name}: ${formatBDT(s.price)} (${s.durationMin} min)`)
      .join('\n');
    const first = services[0];
    const todaySlots = findAvailableSlots(bookings, days[0].key, 2);

    const reply =
      language === 'bn'
        ? `আমাদের সার্ভিস লিস্ট (${business.name}):\n${listText}\nকোনটি বুক করতে চান?`
        : language === 'banglish'
          ? `Amader service & price list (${business.name}):\n${listText}\nKonta book korte chan? Direct slot choose korte paren:`
          : `Here are our verified services at ${business.name}:\n${listText}\nPick a service or tap an open slot below:`;

    return {
      reply,
      language,
      buttons:
        first && todaySlots.length > 0
          ? todaySlots.map((slot) => ({
              label: `Book ${first.name} • ${slot}`,
              kind: 'slot' as const,
              payload: {
                serviceId: first.id,
                dateKey: days[0].key,
                dateLabel: days[0].label,
                time: slot,
              },
            }))
          : undefined,
    };
  }

  // 9) Grounded fallback (never invents services/prices)
  const fallback =
    language === 'bn'
      ? `আমি শুধু ${business.name}-এর ভেরিফায়েড ডাটা থেকেই উত্তর দিই। নিচের বাটন থেকে সার্ভিস, বুকিং বা অর্ডার বেছে নিন — অথবা হিউম্যান টিমের সাথে কথা বলুন।`
      : language === 'banglish'
        ? `Ami sudhu ${business.name}-er verified data thekei reply dei, kono guess kori na. Price, slot booking, order ba location jante niche tap korun!`
        : `I only answer from ${business.name}'s verified business data so I never guess prices. Try asking about services, free slots, hours, or ordering — or tap Talk to Human.`;

  return {
    reply: fallback,
    language,
    buttons: [
      { label: 'Price List', kind: 'menu', payload: { text: 'Price list please' } },
      { label: 'Location & Hours', kind: 'menu', payload: { text: 'Location & hours' } },
      { label: 'Talk to Human', kind: 'handoff', payload: { text: 'Talk to human' } },
    ],
  };
}
OPX_EOF

echo "3/4 Creating UI components & 7 app screens..."

cat << 'OPX_EOF' > src/components/Navbar.tsx
import {
  Bot,
  CalendarCheck,
  Globe,
  Inbox,
  LayoutDashboard,
  PieChart,
  RotateCcw,
  ShoppingBag,
  Sparkles,
} from 'lucide-react';
import type { ViewTab } from '../types';

interface NavbarProps {
  activeTab: ViewTab;
  onSelect: (tab: ViewTab) => void;
  attentionCount: number;
  queuedCount: number;
  onReset: () => void;
}

const NAV_ITEMS: { id: ViewTab; label: string; icon: typeof Sparkles }[] = [
  { id: 'landing', label: 'Overview', icon: Sparkles },
  { id: 'dashboard', label: 'Dashboard', icon: LayoutDashboard },
  { id: 'inbox', label: 'Inbox/CRM', icon: Inbox },
  { id: 'booking', label: 'Booking', icon: CalendarCheck },
  { id: 'orders', label: 'Orders', icon: ShoppingBag },
  { id: 'agent', label: 'Agent Setup', icon: Bot },
  { id: 'website', label: 'Website/QR', icon: Globe },
  { id: 'reports', label: 'Reports', icon: PieChart },
];

export function Navbar({
  activeTab,
  onSelect,
  attentionCount,
  queuedCount,
  onReset,
}: NavbarProps) {
  return (
    <header className="sticky top-0 z-40 border-b border-white/10 bg-[#0B1220]/85 backdrop-blur-xl">
      <div className="mx-auto flex max-w-[1440px] items-center justify-between gap-3 px-3 py-2.5 sm:px-5">
        <button
          onClick={() => onSelect('landing')}
          className="flex shrink-0 items-center gap-2.5 text-left"
        >
          <div className="relative flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-[#FF7A1A] to-orange-600 shadow-lg shadow-[#FF7A1A]/25">
            <Bot className="h-5 w-5 text-white" />
            <span className="absolute -right-0.5 -top-0.5 h-2.5 w-2.5 rounded-full border-2 border-[#0B1220] bg-[#14B8A6]" />
          </div>
          <div className="hidden xl:block">
            <p className="text-sm font-bold leading-none text-white">Opareex WhatsApp AI</p>
            <p className="mt-1 text-[11px] font-medium leading-none text-slate-400">
              24/7 AI Employee • <span className="text-[#14B8A6]">Demo Mode</span>
            </p>
          </div>
        </button>

        <nav className="no-scrollbar flex items-center gap-1 overflow-x-auto rounded-2xl border border-white/10 bg-white/[0.04] p-1">
          {NAV_ITEMS.map((item) => {
            const Icon = item.icon;
            const active = activeTab === item.id;
            const badge =
              item.id === 'inbox'
                ? attentionCount
                : item.id === 'booking'
                  ? queuedCount
                  : 0;
            return (
              <button
                key={item.id}
                onClick={() => onSelect(item.id)}
                className={`relative flex shrink-0 items-center gap-1.5 rounded-xl px-2.5 py-1.5 text-xs font-semibold transition sm:px-3 sm:py-2 ${
                  active
                    ? 'bg-[#FF7A1A] text-white shadow-md shadow-[#FF7A1A]/25'
                    : 'text-slate-300 hover:bg-white/[0.06] hover:text-white'
                }`}
              >
                <Icon className="h-3.5 w-3.5 shrink-0" />
                <span>{item.label}</span>
                {badge > 0 && (
                  <span
                    className={`inline-flex min-w-[18px] items-center justify-center rounded-full px-1 py-0.5 text-[10px] font-bold leading-none ${
                      active
                        ? 'bg-[#0B1220] text-[#14B8A6]'
                        : item.id === 'inbox'
                          ? 'bg-rose-500 text-white'
                          : 'bg-[#14B8A6] text-[#0B1220]'
                    }`}
                  >
                    {badge}
                  </span>
                )}
              </button>
            );
          })}
        </nav>

        <button
          onClick={onReset}
          title="Reset demo data"
          className="hidden shrink-0 items-center gap-1.5 rounded-xl border border-white/10 bg-white/[0.04] px-3 py-2 text-xs font-medium text-slate-300 transition hover:border-white/25 hover:text-white lg:flex"
        >
          <RotateCcw className="h-3.5 w-3.5" />
          Reset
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

const STYLES = {
  success: { border: 'border-[#14B8A6]/40', color: 'text-[#14B8A6]', Icon: CheckCircle2 },
  info: { border: 'border-sky-400/40', color: 'text-sky-400', Icon: Info },
  warning: { border: 'border-[#FF7A1A]/40', color: 'text-[#FF7A1A]', Icon: AlertTriangle },
  error: { border: 'border-rose-400/40', color: 'text-rose-400', Icon: XCircle },
};

export function ToastContainer({ toasts, onDismiss }: ToastContainerProps) {
  if (!toasts.length) return null;
  return (
    <div className="pointer-events-none fixed bottom-4 right-4 z-50 flex w-[calc(100vw-2rem)] max-w-sm flex-col gap-2">
      {toasts.map((t) => {
        const { border, color, Icon } = STYLES[t.variant];
        return (
          <div
            key={t.id}
            className={`pointer-events-auto animate-slide-in-right flex items-start gap-3 rounded-2xl border ${border} bg-[#0F182B]/95 p-3.5 shadow-2xl backdrop-blur-xl`}
          >
            <Icon className={`mt-0.5 h-5 w-5 shrink-0 ${color}`} />
            <div className="min-w-0 flex-1">
              <p className="text-sm font-semibold text-white">{t.title}</p>
              {t.description && (
                <p className="mt-0.5 text-xs leading-relaxed text-slate-300">{t.description}</p>
              )}
            </div>
            <button
              onClick={() => onDismiss(t.id)}
              className="rounded-lg p-1 text-slate-400 hover:bg-white/10 hover:text-white"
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

cat << 'OPX_EOF' > src/components/LandingView.tsx
import { useState } from 'react';
import {
  ArrowRight,
  Bot,
  CalendarCheck,
  Check,
  CheckCheck,
  ChevronDown,
  CreditCard,
  Dumbbell,
  ExternalLink,
  GraduationCap,
  Inbox,
  MessageCircle,
  RefreshCcw,
  Scissors,
  ShieldCheck,
  ShoppingBag,
  Sparkles,
  Stethoscope,
  UserCheck,
  Utensils,
} from 'lucide-react';
import type { ViewTab } from '../types';
import { FAQ_ITEMS } from '../data/seed';

interface LandingViewProps {
  onNavigate: (tab: ViewTab) => void;
  onFreeDemo: () => void;
}

const FEATURES = [
  {
    icon: Bot,
    title: '24/7 AI Replies',
    desc: 'Replies automatically on WhatsApp, Instagram DM & Website chat in Bangla, Banglish, or English.',
  },
  {
    icon: CalendarCheck,
    title: 'Zero Double Booking',
    desc: 'Offers free slot buttons tied to services, staff & hours. Locks slots in one tap.',
  },
  {
    icon: ShoppingBag,
    title: 'Order Taking & Read-back',
    desc: 'Collects item, variant & address, reads the order back before confirming, and logs it cleanly.',
  },
  {
    icon: CreditCard,
    title: 'bKash / Nagad Advance Links',
    desc: 'Sends instant advance payment instructions to cut fake bookings and no-shows.',
  },
  {
    icon: RefreshCcw,
    title: 'Smart Reminders & Follow-up',
    desc: 'Confirm, 1-day before, 2-hour before, due alerts, and post-service Google review requests.',
  },
  {
    icon: Inbox,
    title: 'Unified CRM Inbox',
    desc: 'Every chat, booking, order, tag & customer note inside one calm owner screen.',
  },
  {
    icon: UserCheck,
    title: 'Safe Human Handoff',
    desc: 'Complaints, medical questions, or payment disputes pause AI and notify your team with a summary.',
  },
  {
    icon: Sparkles,
    title: 'Voice Note & Photo Ready',
    desc: 'Handles voice/screenshot messages politely and flags human verification whenever unsure.',
  },
];

const INDUSTRIES = [
  { icon: Scissors, name: 'Salon & Parlour', note: 'Bridal slots, staff & bKash advance' },
  { icon: Stethoscope, name: 'Dental & Clinic', note: 'Serials, reminders & doctor handoff' },
  { icon: GraduationCap, name: 'Coaching Center', note: 'Batch inquiry, fee dues & notices' },
  { icon: Utensils, name: 'Restaurant & Cafe', note: 'QR table menu & WhatsApp orders' },
  { icon: ShoppingBag, name: 'Online Shop', note: 'Size/variant orders & payment links' },
  { icon: Dumbbell, name: 'Gym & Fitness', note: 'Trial bookings & renewal reminders' },
];

export function LandingView({ onNavigate, onFreeDemo }: LandingViewProps) {
  const [openFaq, setOpenFaq] = useState<number | null>(0);
  const [demoStep, setDemoStep] = useState<number>(3);

  return (
    <div className="relative overflow-hidden">
      <div className="pointer-events-none absolute -top-24 left-1/2 h-[420px] w-[780px] -translate-x-1/2 rounded-full bg-[#FF7A1A]/15 blur-[130px] animate-pulse-soft" />
      <div className="pointer-events-none absolute right-0 top-[360px] h-[340px] w-[420px] rounded-full bg-[#14B8A6]/12 blur-[120px]" />

      {/* HERO */}
      <section className="relative mx-auto max-w-7xl px-4 pb-16 pt-10 sm:px-6 lg:pb-24 lg:pt-14">
        <div className="grid items-center gap-12 lg:grid-cols-12">
          <div className="animate-fade-in-up lg:col-span-7">
            <div className="inline-flex items-center gap-2 rounded-full border border-[#14B8A6]/30 bg-[#14B8A6]/10 px-3.5 py-1.5 text-xs font-semibold text-[#14B8A6]">
              <Bot className="h-3.5 w-3.5" />
              Opareex • Bangladesh-First WhatsApp AI Platform
            </div>

            <h1 className="mt-5 text-4xl font-extrabold leading-[1.08] tracking-tight text-white sm:text-5xl lg:text-6xl">
              Your AI employee on WhatsApp.{' '}
              <span className="bg-gradient-to-r from-[#FF7A1A] via-orange-400 to-[#14B8A6] bg-clip-text text-transparent">
                Booking, order, reminder — automatic, 24/7.
              </span>
            </h1>

            <p className="mt-5 max-w-2xl text-base leading-relaxed text-slate-300 sm:text-lg">
              Built for salons, clinics, coaching centers, restaurants & online shops. Understands
              Bangla, Banglish & English, collects bKash/Nagad advances, never invents prices, and
              hands sensitive chats straight to your team.
            </p>

            <div className="mt-8 flex flex-wrap items-center gap-3">
              <button
                onClick={onFreeDemo}
                className="group inline-flex items-center gap-2 rounded-2xl bg-[#FF7A1A] px-6 py-3.5 text-sm font-bold text-white shadow-xl shadow-[#FF7A1A]/30 transition hover:bg-orange-500"
              >
                Free Demo First
                <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-0.5" />
              </button>
              <button
                onClick={() => onNavigate('dashboard')}
                className="inline-flex items-center gap-2 rounded-2xl border border-white/15 bg-white/[0.05] px-6 py-3.5 text-sm font-semibold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/10"
              >
                Explore App Dashboard
              </button>
              <button
                onClick={() => onNavigate('agent')}
                className="inline-flex items-center gap-1.5 px-3 py-2 text-sm font-semibold text-[#14B8A6] hover:text-teal-300"
              >
                Test AI Chat Live →
              </button>
            </div>

            <div className="mt-7 flex flex-wrap gap-x-5 gap-y-2 text-xs font-medium text-slate-400">
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Bangla/Banglish + English auto-detect
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Done-for-you setup
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Check className="h-4 w-4 text-[#14B8A6]" /> Meta WhatsApp API ready
              </span>
            </div>
          </div>

          {/* Interactive Live Chat Demo Mockup */}
          <div className="lg:col-span-5">
            <div className="mx-auto max-w-[360px] overflow-hidden rounded-[2rem] border-[6px] border-slate-800 bg-[#0B141A] shadow-2xl ring-1 ring-white/10">
              <div className="flex items-center justify-between bg-[#1F2C34] px-4 py-3">
                <div className="flex items-center gap-2.5">
                  <div className="flex h-8 w-8 items-center justify-center rounded-full bg-gradient-to-br from-[#FF7A1A] to-orange-600 text-xs font-bold">
                    SS
                  </div>
                  <div>
                    <div className="flex items-center gap-1">
                      <p className="text-xs font-bold text-white">Sparkle Studio AI</p>
                      <ShieldCheck className="h-3.5 w-3.5 text-[#14B8A6]" />
                    </div>
                    <p className="text-[10px] text-emerald-300">24/7 • Replies in 2 sec</p>
                  </div>
                </div>
                <MessageCircle className="h-4 w-4 text-slate-400" />
              </div>

              <div className="wa-wallpaper flex min-h-[300px] flex-col justify-end gap-2.5 p-3.5 text-[12px]">
                {/* Step 1: Customer Banglish inquiry */}
                <div className="max-w-[85%] self-end rounded-2xl rounded-tr-sm bg-[#005C4B] px-3 py-2 text-white shadow">
                  <p>Apu party makeup er price koto? Ajke slot ache?</p>
                  <div className="mt-1 flex justify-end gap-1 text-[9px] text-emerald-200/80">
                    <span>02:14 PM</span>
                    <CheckCheck className="h-3 w-3 text-sky-300" />
                  </div>
                </div>

                {/* Step 2: AI quotes strictly & offers slot buttons */}
                {demoStep >= 1 && (
                  <div className="max-w-[92%] self-start rounded-2xl rounded-tl-sm bg-[#202C33] px-3 py-2 text-[#E9EDEF] shadow">
                    <p>
                      Party Makeup <strong>৳3,500</strong> (60 min). Ajker free slot gulo:
                    </p>
                    <div className="mt-2 flex flex-wrap gap-1.5">
                      <button
                        onClick={() => setDemoStep(2)}
                        className="rounded-lg border border-[#14B8A6]/40 bg-[#14B8A6]/15 px-2.5 py-1 text-[11px] font-semibold text-teal-200 transition hover:bg-[#14B8A6]/30"
                      >
                        Today • 04:00 PM
                      </button>
                      <button
                        onClick={() => setDemoStep(2)}
                        className="rounded-lg border border-white/15 bg-white/5 px-2.5 py-1 text-[11px] font-semibold text-slate-200 hover:border-[#14B8A6]/40"
                      >
                        Today • 06:00 PM
                      </button>
                    </div>
                  </div>
                )}

                {/* Step 3: User taps slot */}
                {demoStep >= 2 && (
                  <div className="max-w-[75%] self-end rounded-2xl rounded-tr-sm bg-[#005C4B] px-3 py-1.5 text-white shadow">
                    Today • 04:00 PM book korun
                  </div>
                )}

                {/* Step 4: Confirmed + bKash link */}
                {demoStep >= 3 && (
                  <div className="max-w-[94%] self-start rounded-2xl rounded-tl-sm border border-[#14B8A6]/25 bg-[#202C33] px-3 py-2.5 text-[#E9EDEF] shadow">
                    <p>
                      Booking confirm hoyeche ✅ Party Makeup, Today 04:00 PM, Dhanmondi. Advance{' '}
                      <strong className="text-[#FF7A1A]">৳1,000</strong> pathate bKash link:
                    </p>
                    <p className="mt-1 font-semibold text-[#14B8A6] underline">
                      opareex.pay/sparkle/bk-408
                    </p>
                    <p className="mt-1 text-[10px] text-slate-400">
                      1-day & 2-hour reminders auto-queued!
                    </p>
                  </div>
                )}
              </div>

              <div className="flex items-center justify-between bg-[#1F2C34] px-3 py-2 text-[11px] text-slate-300">
                <span>Interactive demo</span>
                <button
                  onClick={() => setDemoStep((s) => (s >= 3 ? 1 : s + 1))}
                  className="rounded-lg bg-[#FF7A1A] px-2.5 py-1 text-[10px] font-bold text-white hover:bg-orange-500"
                >
                  {demoStep >= 3 ? 'Replay Steps' : 'Next Reply →'}
                </button>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* FEATURES */}
      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="max-w-2xl">
            <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
              Platform Capabilities
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Everything a modern front-desk employee handles — without missing a message
            </h2>
          </div>

          <div className="mt-10 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {FEATURES.map((f) => {
              const Icon = f.icon;
              return (
                <div key={f.title} className="glass-card glass-card-hover rounded-2xl p-5">
                  <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-gradient-to-br from-[#FF7A1A]/20 to-[#14B8A6]/15 text-[#FF7A1A]">
                    <Icon className="h-5 w-5" />
                  </div>
                  <h3 className="mt-4 text-base font-bold text-white">{f.title}</h3>
                  <p className="mt-1.5 text-sm leading-relaxed text-slate-400">{f.desc}</p>
                </div>
              );
            })}
          </div>
        </div>
      </section>

      {/* INDUSTRIES */}
      <section className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
        <div className="flex flex-col justify-between gap-3 sm:flex-row sm:items-end">
          <div>
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">
              Built For Local Businesses
            </p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Ready modules for 6 high-volume industries
            </h2>
          </div>
          <button
            onClick={() => onNavigate('website')}
            className="text-sm font-semibold text-[#14B8A6] hover:text-teal-300"
          >
            Preview Booking Page & QR Menu →
          </button>
        </div>

        <div className="mt-8 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {INDUSTRIES.map((ind) => {
            const Icon = ind.icon;
            return (
              <div key={ind.name} className="glass-card flex items-center gap-4 rounded-2xl p-5">
                <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl bg-[#14B8A6]/15 text-[#14B8A6]">
                  <Icon className="h-6 w-6" />
                </div>
                <div>
                  <h3 className="font-bold text-white">{ind.name}</h3>
                  <p className="text-xs text-slate-400">{ind.note}</p>
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* PRICING */}
      <section className="border-y border-white/10 bg-white/[0.015]">
        <div className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="mx-auto max-w-2xl text-center">
            <p className="text-xs font-bold uppercase tracking-widest text-[#FF7A1A]">Pricing</p>
            <h2 className="mt-2 text-2xl font-bold text-white sm:text-3xl">
              Done-for-you setup. Per business, no hidden per-message fee.
            </h2>
            <p className="mt-2 text-sm text-slate-400">
              Start with a free live demo. Official Meta WhatsApp charges (if applicable) are
              billed directly by Meta.
            </p>
          </div>

          <div className="mx-auto mt-10 grid max-w-4xl gap-6 md:grid-cols-2">
            <div className="glass-card flex flex-col rounded-2xl border-[#FF7A1A]/50 p-7 ring-1 ring-[#FF7A1A]/25">
              <div className="flex items-center justify-between gap-2">
                <span className="rounded-full bg-[#FF7A1A] px-3 py-1 text-[11px] font-bold uppercase text-white">
                  Bangladesh Plan
                </span>
                <span className="text-[11px] font-semibold text-[#14B8A6]">50% advance to start</span>
              </div>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">৳9,999</span>
                  <span className="text-sm text-slate-400">one-time setup</span>
                </div>
                <p className="mt-1.5 text-lg font-bold text-[#14B8A6]">
                  + ৳1,499 <span className="text-sm font-medium text-slate-300">/ month</span>
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-2.5 text-sm text-slate-300">
                {[
                  'Done-for-you setup with your services, staff & hours',
                  'Bangla, Banglish & English auto-detect AI',
                  'Booking, Order taking & QR menu store preview',
                  'bKash / Nagad advance payment links & due alerts',
                  'Confirm, 1-day, 2-hour & review templates',
                  'Unified CRM Inbox + Human handoff rules',
                ].map((x) => (
                  <li key={x} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{x}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onFreeDemo}
                className="mt-7 w-full rounded-xl bg-[#FF7A1A] py-3.5 text-sm font-bold text-white shadow-lg shadow-[#FF7A1A]/25 transition hover:bg-orange-500"
              >
                Free Demo First
              </button>
            </div>

            <div className="glass-card flex flex-col rounded-2xl p-7">
              <span className="w-fit rounded-full border border-[#14B8A6]/40 bg-[#14B8A6]/15 px-3 py-1 text-[11px] font-bold uppercase text-[#14B8A6]">
                Global Plan
              </span>
              <div className="mt-5">
                <div className="flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-white">$29</span>
                  <span className="text-sm text-slate-400">/ month</span>
                </div>
                <p className="mt-1.5 text-sm text-slate-400">
                  For international salons, clinics & e-commerce stores
                </p>
              </div>
              <ul className="mt-6 flex-1 space-y-2.5 text-sm text-slate-300">
                {[
                  'WhatsApp, Instagram DM & Website AI replies',
                  'Appointment scheduling with conflict protection',
                  'Order read-back & payment link workflow',
                  'CRM, tags, notes & escalation rules',
                  '5,000 AI replies/month per business',
                ].map((x) => (
                  <li key={x} className="flex items-start gap-2.5">
                    <Check className="mt-0.5 h-4 w-4 shrink-0 text-[#14B8A6]" />
                    <span>{x}</span>
                  </li>
                ))}
              </ul>
              <button
                onClick={onFreeDemo}
                className="mt-7 w-full rounded-xl border border-white/15 bg-white/[0.06] py-3.5 text-sm font-bold text-white transition hover:border-[#14B8A6]/50 hover:bg-[#14B8A6]/15"
              >
                Free Demo First
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* FAQ */}
      <section className="mx-auto max-w-4xl px-4 py-16 sm:px-6">
        <h2 className="text-center text-2xl font-bold text-white sm:text-3xl">
          Frequently asked questions
        </h2>
        <div className="mt-8 space-y-3">
          {FAQ_ITEMS.map((item, idx) => {
            const open = openFaq === idx;
            return (
              <div key={item.q} className="glass-card overflow-hidden rounded-2xl">
                <button
                  onClick={() => setOpenFaq(open ? null : idx)}
                  className="flex w-full items-center justify-between gap-4 px-5 py-4 text-left"
                >
                  <span className="text-sm font-semibold text-white sm:text-base">{item.q}</span>
                  <ChevronDown
                    className={`h-5 w-5 shrink-0 text-slate-400 transition-transform ${
                      open ? 'rotate-180 text-[#FF7A1A]' : ''
                    }`}
                  />
                </button>
                {open && (
                  <div className="border-t border-white/5 px-5 pb-4 pt-3 text-sm leading-relaxed text-slate-300">
                    {item.a}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      {/* FOOTER */}
      <footer className="border-t border-white/10 bg-[#080E1A]">
        <div className="mx-auto flex max-w-7xl flex-col items-center justify-between gap-3 px-4 py-8 text-center sm:flex-row sm:px-6 sm:text-left">
          <div>
            <p className="text-sm font-bold text-white">Opareex WhatsApp AI Agent</p>
            <p className="text-xs text-slate-500">
              Mock sending mode • Ready for Meta WhatsApp Business API connection
            </p>
          </div>
          <div className="flex items-center gap-4 text-xs text-slate-400">
            <a
              href="https://opareex.vercel.app"
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1 font-semibold text-[#14B8A6] hover:text-teal-300"
            >
              opareex.vercel.app <ExternalLink className="h-3.5 w-3.5" />
            </a>
            <span>•</span>
            <span>© {new Date().getFullYear()} Opareex</span>
          </div>
        </div>
      </footer>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/DashboardView.tsx
import { useMemo } from 'react';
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
      label: "Today's Bookings",
      value: String(metrics.todayBookings),
      sub: `${bookings.length} total active`,
      icon: CalendarCheck2,
      tone: 'bg-sky-500/15 text-sky-300',
    },
    {
      label: 'Orders',
      value: String(metrics.ordersCount),
      sub: `${orders.filter((o) => o.orderStatus !== 'Delivered').length} in progress`,
      icon: ShoppingBag,
      tone: 'bg-indigo-500/15 text-indigo-300',
    },
    {
      label: 'Advance Collected',
      value: formatBDT(metrics.advanceCollected),
      sub: 'bKash / Nagad verified',
      icon: Banknote,
      tone: 'bg-emerald-500/15 text-emerald-300',
    },
    {
      label: 'Due Remaining',
      value: formatBDT(metrics.dueRemaining),
      sub: 'Active + overdue ledger',
      icon: Wallet,
      tone: 'bg-[#FF7A1A]/15 text-[#FF7A1A]',
    },
    {
      label: 'AI Replies Used',
      value: aiRepliesUsed.toLocaleString('en-US'),
      sub: `${usagePct}% of ${business.aiMonthlyLimit.toLocaleString('en-US')}`,
      icon: Bot,
      tone: 'bg-[#14B8A6]/15 text-[#14B8A6]',
    },
    {
      label: 'No-shows',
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
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
            {business.name} • Live Overview
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">Owner Dashboard</h1>
        </div>
        <div className="flex flex-wrap gap-2">
          <button
            onClick={() => onNavigate('inbox')}
            className="rounded-xl bg-[#FF7A1A] px-4 py-2 text-xs font-bold text-white hover:bg-orange-500"
          >
            Open Inbox / CRM
          </button>
          <button
            onClick={() => onNavigate('agent')}
            className="rounded-xl border border-white/15 bg-white/[0.05] px-4 py-2 text-xs font-semibold text-white hover:bg-white/10"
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
                <span className="text-[11px] font-semibold text-slate-400">{c.label}</span>
                <div className={`flex h-8 w-8 items-center justify-center rounded-xl ${c.tone}`}>
                  <Icon className="h-4 w-4" />
                </div>
              </div>
              <p className="mt-3 text-2xl font-extrabold text-white">{c.value}</p>
              <p className="mt-1 text-[11px] text-slate-400">{c.sub}</p>
            </div>
          );
        })}
      </div>

      {/* AI Usage bar */}
      <div className="glass-card mt-5 rounded-2xl p-4">
        <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
          <span className="font-semibold text-slate-200">
            Monthly AI Reply Quota (WhatsApp + Instagram + Web)
          </span>
          <span className="font-bold text-[#14B8A6]">
            {aiRepliesUsed.toLocaleString('en-US')} / {business.aiMonthlyLimit.toLocaleString('en-US')} ({usagePct}%)
          </span>
        </div>
        <div className="mt-2 h-2.5 overflow-hidden rounded-full bg-white/10">
          <div
            className="h-full rounded-full bg-gradient-to-r from-[#14B8A6] to-[#FF7A1A] transition-all"
            style={{ width: `${usagePct}%` }}
          />
        </div>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-12">
        {/* Human Handoff Alerts */}
        <div className="glass-card rounded-2xl p-5 lg:col-span-5">
          <div className="flex items-center justify-between">
            <h2 className="flex items-center gap-2 text-base font-bold text-white">
              <AlertTriangle className="h-4 w-4 text-[#FF7A1A]" />
              Human Handoff Queue
            </h2>
            <span className="rounded-full bg-rose-500/15 px-2.5 py-0.5 text-[11px] font-bold text-rose-300">
              {metrics.handoffs.length} active
            </span>
          </div>
          <div className="mt-4 space-y-3">
            {metrics.handoffs.length === 0 ? (
              <p className="rounded-xl border border-dashed border-white/15 py-6 text-center text-xs text-slate-400">
                All chats are smoothly handled by AI.
              </p>
            ) : (
              metrics.handoffs.map((conv) => (
                <div
                  key={conv.id}
                  className="rounded-2xl border border-rose-500/25 bg-rose-500/[0.06] p-3.5"
                >
                  <div className="flex items-center justify-between">
                    <p className="text-sm font-bold text-white">{conv.customerName}</p>
                    <span className="text-[11px] text-slate-400">{conv.channel}</span>
                  </div>
                  <p className="mt-1 text-xs leading-relaxed text-slate-300">
                    {conv.handoffSummary || 'Switched to human reply mode.'}
                  </p>
                  <button
                    onClick={() => onNavigate('inbox')}
                    className="mt-2.5 inline-flex items-center gap-1 text-xs font-bold text-[#FF7A1A] hover:text-orange-300"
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
            <h2 className="text-base font-bold text-white">Today&apos;s Activity</h2>
            <button
              onClick={() => onNavigate('booking')}
              className="text-xs font-semibold text-[#14B8A6] hover:text-teal-300"
            >
              Manage all bookings →
            </button>
          </div>
          <div className="mt-4 space-y-2.5">
            {bookings.slice(0, 5).map((b) => (
              <div
                key={b.id}
                className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-white/10 bg-white/[0.025] px-3.5 py-2.5 text-xs"
              >
                <div>
                  <span className="font-bold text-white">{b.customerName}</span>
                  <span className="mx-1.5 text-slate-500">•</span>
                  <span className="text-[#FF7A1A]">{b.serviceName}</span>
                  <p className="text-[11px] text-slate-400">
                    {b.dateLabel} at {b.time} • Staff: {b.staffName}
                  </p>
                </div>
                <span className="rounded-full border border-white/10 bg-white/5 px-2.5 py-1 text-[10px] font-bold text-slate-200">
                  {b.status}
                </span>
              </div>
            ))}
          </div>

          <div className="mt-5 flex items-center justify-between border-t border-white/10 pt-4">
            <h3 className="text-sm font-bold text-white">Recent Orders</h3>
            <button
              onClick={() => onNavigate('orders')}
              className="text-xs font-semibold text-[#14B8A6] hover:text-teal-300"
            >
              Open orders →
            </button>
          </div>
          <div className="mt-3 space-y-2">
            {orders.slice(0, 3).map((o) => (
              <div
                key={o.id}
                className="flex items-center justify-between rounded-xl border border-white/10 bg-white/[0.02] px-3.5 py-2 text-xs"
              >
                <div>
                  <span className="font-bold text-[#14B8A6]">{o.orderNumber}</span>{' '}
                  <span className="font-semibold text-white">{o.customerName}</span>
                  <span className="text-slate-400"> — {o.itemName}</span>
                </div>
                <span className="font-bold text-white">{formatBDT(o.totalAmount)}</span>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/InboxCrmView.tsx
import { useState, type FormEvent } from 'react';
import {
  AlertTriangle,
  Bot,
  Camera,
  Mic,
  Plus,
  Send,
  Tag,
  User,
  X,
} from 'lucide-react';
import type { ChatActionButton, Conversation } from '../types';

interface InboxCrmViewProps {
  conversations: Conversation[];
  onToggleMode: (convId: string) => void;
  onSendMessage: (convId: string, text: string, asSender: 'customer' | 'human', attachmentType?: 'voice' | 'photo') => void;
  onClickActionButton: (convId: string, btn: ChatActionButton) => void;
  onUpdateNotes: (convId: string, notes: string) => void;
  onAddTag: (convId: string, tag: string) => void;
  onRemoveTag: (convId: string, tag: string) => void;
}

const CHANNEL_STYLE = {
  WhatsApp: 'bg-emerald-500/15 text-emerald-300',
  Instagram: 'bg-pink-500/15 text-pink-300',
  Website: 'bg-sky-500/15 text-sky-300',
};

const LANG_LABEL = {
  bn: 'বাংলা',
  banglish: 'Banglish',
  en: 'English',
};

export function InboxCrmView({
  conversations,
  onToggleMode,
  onSendMessage,
  onClickActionButton,
  onUpdateNotes,
  onAddTag,
  onRemoveTag,
}: InboxCrmViewProps) {
  const [selectedId, setSelectedId] = useState<string>(conversations[0]?.id ?? '');
  const [filter, setFilter] = useState<'all' | 'ai' | 'human'>('all');
  const [draft, setDraft] = useState('');
  const [sendAs, setSendAs] = useState<'human' | 'customer'>('human');
  const [newTag, setNewTag] = useState('');

  const filtered = conversations.filter((c) => filter === 'all' || c.mode === filter);
  const active =
    conversations.find((c) => c.id === selectedId) ?? filtered[0] ?? conversations[0];

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    if (!active || !draft.trim()) return;
    onSendMessage(active.id, draft.trim(), sendAs);
    setDraft('');
  };

  const handleTagAdd = () => {
    if (!active || !newTag.trim()) return;
    onAddTag(active.id, newTag.trim());
    setNewTag('');
  };

  if (!active) return null;

  return (
    <div className="mx-auto max-w-[1440px] px-4 py-6 sm:px-6">
      <div className="mb-4 flex flex-wrap items-end justify-between gap-2">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
            Unified Inbox & CRM
          </p>
          <h1 className="text-2xl font-extrabold text-white">WhatsApp, Instagram & Web Chats</h1>
        </div>
        <p className="text-xs text-slate-400">
          Switch composer to <strong className="text-[#FF7A1A]">Simulate Customer</strong> to test
          Banglish AI replies, complaints, voice notes or photo handling.
        </p>
      </div>

      <div className="grid gap-4 lg:grid-cols-12">
        {/* Customer List */}
        <div className="glass-card flex flex-col rounded-2xl p-3.5 lg:col-span-3">
          <div className="flex gap-1 rounded-xl bg-white/[0.04] p-1 text-xs">
            {(['all', 'ai', 'human'] as const).map((f) => (
              <button
                key={f}
                onClick={() => setFilter(f)}
                className={`flex-1 rounded-lg py-1.5 font-semibold capitalize transition ${
                  filter === f ? 'bg-[#FF7A1A] text-white' : 'text-slate-400 hover:text-white'
                }`}
              >
                {f}
              </button>
            ))}
          </div>

          <div className="mt-3 space-y-2 overflow-y-auto lg:max-h-[580px]">
            {filtered.map((c) => {
              const selected = c.id === active.id;
              return (
                <button
                  key={c.id}
                  onClick={() => setSelectedId(c.id)}
                  className={`w-full rounded-xl border p-3 text-left transition ${
                    selected
                      ? 'border-[#FF7A1A]/70 bg-[#FF7A1A]/12'
                      : 'border-white/10 bg-white/[0.025] hover:bg-white/[0.06]'
                  }`}
                >
                  <div className="flex items-start justify-between gap-2">
                    <p className="truncate text-sm font-bold text-white">{c.customerName}</p>
                    <span className="text-[10px] text-slate-400">{c.lastMessageTime}</span>
                  </div>
                  <div className="mt-1 flex flex-wrap items-center gap-1.5">
                    <span
                      className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${CHANNEL_STYLE[c.channel]}`}
                    >
                      {c.channel}
                    </span>
                    <span
                      className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                        c.mode === 'ai'
                          ? 'bg-[#14B8A6]/15 text-[#14B8A6]'
                          : 'bg-rose-500/20 text-rose-300'
                      }`}
                    >
                      {c.mode === 'ai' ? 'AI On' : 'Human'}
                    </span>
                    <span className="rounded-full bg-white/10 px-1.5 py-0.5 text-[10px] text-slate-300">
                      {LANG_LABEL[c.language]}
                    </span>
                  </div>
                  <p className="mt-1.5 truncate text-xs text-slate-400">
                    {c.messages[c.messages.length - 1]?.text}
                  </p>
                </button>
              );
            })}
          </div>
        </div>

        {/* Chat Thread */}
        <div className="glass-card flex flex-col overflow-hidden rounded-2xl lg:col-span-6">
          <div className="flex flex-wrap items-center justify-between gap-3 border-b border-white/10 px-4 py-3">
            <div>
              <p className="text-sm font-bold text-white">{active.customerName}</p>
              <p className="text-xs text-slate-400">
                {active.phone} • {active.channel}
              </p>
            </div>
            <button
              onClick={() => onToggleMode(active.id)}
              className={`inline-flex items-center gap-2 rounded-xl border px-3 py-1.5 text-xs font-bold transition ${
                active.mode === 'ai'
                  ? 'border-[#14B8A6]/40 bg-[#14B8A6]/15 text-[#14B8A6] hover:bg-[#14B8A6]/25'
                  : 'border-rose-400/40 bg-rose-500/15 text-rose-200 hover:bg-rose-500/25'
              }`}
            >
              {active.mode === 'ai' ? (
                <>
                  <Bot className="h-3.5 w-3.5" /> AI Active (Switch to Human)
                </>
              ) : (
                <>
                  <User className="h-3.5 w-3.5" /> Human Mode (Resume AI)
                </>
              )}
            </button>
          </div>

          {active.handoffSummary && (
            <div className="flex items-start gap-2.5 border-b border-rose-500/25 bg-rose-500/10 px-4 py-2.5 text-xs text-rose-100">
              <AlertTriangle className="mt-0.5 h-4 w-4 shrink-0 text-rose-300" />
              <div>
                <p className="font-bold text-rose-200">Handoff Summary</p>
                <p className="leading-relaxed text-rose-100/90">{active.handoffSummary}</p>
              </div>
            </div>
          )}

          <div className="wa-wallpaper flex max-h-[420px] min-h-[340px] flex-1 flex-col gap-3 overflow-y-auto p-4">
            {active.messages.map((m) => {
              const isCustomer = m.sender === 'customer';
              return (
                <div
                  key={m.id}
                  className={`max-w-[88%] rounded-2xl px-3.5 py-2.5 text-[13px] leading-relaxed shadow ${
                    isCustomer
                      ? 'self-end rounded-tr-sm bg-[#005C4B] text-white'
                      : m.sender === 'human'
                        ? 'self-start rounded-tl-sm border border-[#FF7A1A]/35 bg-[#2A2230] text-orange-50'
                        : 'self-start rounded-tl-sm bg-[#202C33] text-[#E9EDEF]'
                  }`}
                >
                  <p className="mb-1 text-[10px] font-bold uppercase tracking-wide opacity-70">
                    {m.sender === 'customer'
                      ? active.customerName
                      : m.sender === 'human'
                        ? 'Team Member'
                        : 'Opareex AI'}
                    {m.attachmentType ? ` • ${m.attachmentLabel || m.attachmentType}` : ''}
                  </p>
                  <p className="whitespace-pre-line font-bn">{m.text}</p>
                  {m.buttons && m.buttons.length > 0 && (
                    <div className="mt-2.5 flex flex-wrap gap-1.5">
                      {m.buttons.map((btn) => (
                        <button
                          key={btn.label}
                          onClick={() => onClickActionButton(active.id, btn)}
                          className="rounded-lg border border-[#14B8A6]/45 bg-[#14B8A6]/15 px-2.5 py-1 text-[11px] font-semibold text-teal-200 transition hover:bg-[#14B8A6]/30"
                        >
                          {btn.label}
                        </button>
                      ))}
                    </div>
                  )}
                  <p className="mt-1 text-right text-[10px] opacity-60">{m.time}</p>
                </div>
              );
            })}
          </div>

          <form onSubmit={handleSubmit} className="border-t border-white/10 bg-[#0F182B] p-3">
            <div className="mb-2 flex flex-wrap items-center justify-between gap-2 text-[11px]">
              <div className="flex gap-1 rounded-lg bg-white/[0.05] p-0.5">
                <button
                  type="button"
                  onClick={() => setSendAs('human')}
                  className={`rounded-md px-2.5 py-1 font-semibold ${
                    sendAs === 'human' ? 'bg-[#FF7A1A] text-white' : 'text-slate-400'
                  }`}
                >
                  Reply as Team
                </button>
                <button
                  type="button"
                  onClick={() => setSendAs('customer')}
                  className={`rounded-md px-2.5 py-1 font-semibold ${
                    sendAs === 'customer' ? 'bg-[#14B8A6] text-[#0B1220]' : 'text-slate-400'
                  }`}
                >
                  Simulate Customer
                </button>
              </div>
              <div className="flex gap-1.5">
                <button
                  type="button"
                  onClick={() =>
                    onSendMessage(
                      active.id,
                      'Voice note (0:11): Ajke facial er kono slot ache?',
                      'customer',
                      'voice'
                    )
                  }
                  className="inline-flex items-center gap-1 rounded-lg border border-white/10 bg-white/[0.04] px-2 py-1 text-slate-300 hover:text-white"
                >
                  <Mic className="h-3 w-3 text-[#14B8A6]" /> Voice Test
                </button>
                <button
                  type="button"
                  onClick={() =>
                    onSendMessage(
                      active.id,
                      'Photo attached: bKash advance screenshot',
                      'customer',
                      'photo'
                    )
                  }
                  className="inline-flex items-center gap-1 rounded-lg border border-white/10 bg-white/[0.04] px-2 py-1 text-slate-300 hover:text-white"
                >
                  <Camera className="h-3 w-3 text-[#FF7A1A]" /> Photo Test
                </button>
              </div>
            </div>

            <div className="flex gap-2">
              <input
                type="text"
                value={draft}
                onChange={(e) => setDraft(e.target.value)}
                placeholder={
                  sendAs === 'human'
                    ? 'Type manual team reply...'
                    : 'Type as customer (Bangla / Banglish / English)...'
                }
                className="flex-1 rounded-xl border border-white/15 bg-white/[0.05] px-3.5 py-2.5 text-sm text-white placeholder-slate-500 outline-none focus:border-[#14B8A6]"
              />
              <button
                type="submit"
                className="inline-flex items-center gap-1.5 rounded-xl bg-[#FF7A1A] px-4 py-2.5 text-sm font-bold text-white hover:bg-orange-500"
              >
                <Send className="h-4 w-4" />
              </button>
            </div>
          </form>
        </div>

        {/* CRM Tags & Notes */}
        <div className="glass-card space-y-5 rounded-2xl p-4 lg:col-span-3">
          <div>
            <p className="text-xs font-bold uppercase tracking-wider text-slate-400">
              Customer Profile
            </p>
            <p className="mt-2 text-lg font-bold text-white">{active.customerName}</p>
            <p className="text-xs text-slate-400">{active.phone}</p>
            <p className="mt-1 text-xs text-[#14B8A6]">
              Auto-detected language: {LANG_LABEL[active.language]}
            </p>
          </div>

          <div>
            <label className="flex items-center gap-1.5 text-xs font-bold uppercase tracking-wider text-slate-400">
              <Tag className="h-3.5 w-3.5" /> Tags
            </label>
            <div className="mt-2 flex flex-wrap gap-1.5">
              {active.tags.map((tag) => (
                <span
                  key={tag}
                  className="inline-flex items-center gap-1 rounded-full border border-[#14B8A6]/35 bg-[#14B8A6]/15 px-2.5 py-0.5 text-xs font-semibold text-teal-200"
                >
                  {tag}
                  <button
                    onClick={() => onRemoveTag(active.id, tag)}
                    className="hover:text-white"
                  >
                    <X className="h-3 w-3" />
                  </button>
                </span>
              ))}
            </div>
            <div className="mt-2.5 flex gap-1.5">
              <input
                type="text"
                value={newTag}
                onChange={(e) => setNewTag(e.target.value)}
                onKeyDown={(e) => e.key === 'Enter' && (e.preventDefault(), handleTagAdd())}
                placeholder="Add tag..."
                className="flex-1 rounded-lg border border-white/15 bg-white/[0.04] px-2.5 py-1.5 text-xs text-white outline-none focus:border-[#14B8A6]"
              />
              <button
                onClick={handleTagAdd}
                className="rounded-lg bg-white/10 px-2.5 py-1.5 text-xs font-semibold text-white hover:bg-white/20"
              >
                <Plus className="h-3.5 w-3.5" />
              </button>
            </div>
          </div>

          <div>
            <label className="block text-xs font-bold uppercase tracking-wider text-slate-400">
              CRM Notes
            </label>
            <textarea
              rows={5}
              value={active.notes}
              onChange={(e) => onUpdateNotes(active.id, e.target.value)}
              placeholder="Write preferences, follow-up notes, payment details..."
              className="mt-2 w-full rounded-xl border border-white/15 bg-white/[0.04] p-3 text-xs leading-relaxed text-white placeholder-slate-500 outline-none focus:border-[#14B8A6]"
            />
          </div>
        </div>
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/BookingView.tsx
import { useMemo, useState } from 'react';
import {
  CheckCheck,
  Clock,
  Lock,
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
  onSendQueued: (id: string) => void;
  onSendAllQueued: () => void;
}

const BADGE: Record<BookingStatus, string> = {
  Pending: 'border-amber-400/35 bg-amber-400/15 text-amber-200',
  Confirmed: 'border-[#14B8A6]/35 bg-[#14B8A6]/15 text-teal-200',
  Done: 'border-sky-400/35 bg-sky-400/15 text-sky-200',
  Cancelled: 'border-slate-400/30 bg-slate-500/15 text-slate-300',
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
  onSendQueued,
  onSendAllQueued,
}: BookingViewProps) {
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
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
            Appointments • Hours: {business.hours}
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">
            Bookings, Slots & Reminder Queue
          </h1>
        </div>
        <div className="flex gap-1.5 rounded-2xl border border-white/10 bg-white/[0.04] p-1">
          <button
            onClick={() => setSubTab('calendar')}
            className={`rounded-xl px-3.5 py-2 text-xs font-bold transition ${
              subTab === 'calendar' ? 'bg-[#FF7A1A] text-white' : 'text-slate-300 hover:text-white'
            }`}
          >
            Calendar & Slots
          </button>
          <button
            onClick={() => setSubTab('queue')}
            className={`inline-flex items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-bold transition ${
              subTab === 'queue' ? 'bg-[#14B8A6] text-[#0B1220]' : 'text-slate-300 hover:text-white'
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
                <p className="text-xs font-bold uppercase tracking-wider text-slate-400">
                  Services ({services.length})
                </p>
                <div className="mt-3 space-y-2">
                  {services.map((s) => (
                    <div key={s.id} className="flex items-center justify-between text-xs">
                      <span className="font-semibold text-white">
                        {s.name} <span className="font-normal text-slate-400">({s.durationMin}m)</span>
                      </span>
                      <span className="font-bold text-[#FF7A1A]">{formatBDT(s.price)}</span>
                    </div>
                  ))}
                </div>
              </div>
              <div className="glass-card rounded-2xl p-4">
                <p className="flex items-center gap-1.5 text-xs font-bold uppercase tracking-wider text-slate-400">
                  <Users className="h-3.5 w-3.5" /> Staff Roster
                </p>
                <div className="mt-3 space-y-2.5">
                  {staff.map((st) => (
                    <div key={st.id} className="flex items-center justify-between text-xs">
                      <div>
                        <p className="font-semibold text-white">{st.name}</p>
                        <p className="text-[11px] text-slate-400">{st.role}</p>
                      </div>
                      <span className="rounded-full bg-[#14B8A6]/15 px-2 py-0.5 text-[10px] font-bold text-[#14B8A6]">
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
                        ? 'border-[#14B8A6] bg-[#14B8A6]/20 text-white'
                        : 'border-white/10 bg-white/[0.03] text-slate-300 hover:border-white/25'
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
                          ? 'cursor-not-allowed border-rose-500/20 bg-rose-500/[0.06] text-slate-500 line-through'
                          : active
                            ? 'border-[#FF7A1A] bg-[#FF7A1A] text-white'
                            : 'border-white/10 bg-white/[0.03] text-slate-200 hover:border-[#14B8A6]/50'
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
              <div className="mt-4 grid gap-2 border-t border-white/10 pt-4 sm:grid-cols-4">
                <select
                  value={quickService}
                  onChange={(e) => setQuickService(e.target.value)}
                  className="rounded-xl border border-white/15 bg-[#0B1220] px-2.5 py-2 text-xs text-white outline-none"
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
                  className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white placeholder-slate-500 outline-none focus:border-[#14B8A6]"
                />
                <input
                  value={quickPhone}
                  onChange={(e) => setQuickPhone(e.target.value)}
                  placeholder="017XX-XXXXXX"
                  className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white placeholder-slate-500 outline-none focus:border-[#14B8A6]"
                />
                <button
                  onClick={handleQuickBook}
                  disabled={!quickTime || !quickName.trim() || !quickPhone.trim()}
                  className="rounded-xl bg-[#FF7A1A] px-3 py-2 text-xs font-bold text-white transition hover:bg-orange-500 disabled:cursor-not-allowed disabled:opacity-40"
                >
                  {quickTime ? `Book ${quickTime}` : 'Pick Slot First'}
                </button>
              </div>
            </div>

            {/* Bookings Management List */}
            <div className="glass-card rounded-2xl p-5">
              <h2 className="text-base font-bold text-white">All Bookings ({bookings.length})</h2>
              <div className="mt-3 space-y-3">
                {bookings.map((b) => (
                  <div
                    key={b.id}
                    className="rounded-xl border border-white/10 bg-white/[0.025] p-3.5"
                  >
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <div>
                        <span className="text-sm font-bold text-white">{b.customerName}</span>
                        <span
                          className={`ml-2 rounded-full border px-2 py-0.5 text-[10px] font-bold ${BADGE[b.status]}`}
                        >
                          {b.status}
                        </span>
                        {b.advancePaid && (
                          <span className="ml-1.5 rounded-full bg-emerald-500/15 px-2 py-0.5 text-[10px] font-bold text-emerald-300">
                            Adv Paid ({formatBDT(b.advanceAmount)})
                          </span>
                        )}
                        <p className="mt-1 text-xs text-slate-400">
                          <span className="font-semibold text-[#FF7A1A]">{b.serviceName}</span> •{' '}
                          {b.dateLabel} {b.time} • Staff: {b.staffName} • {b.phone}
                        </p>
                      </div>
                    </div>
                    <div className="mt-2.5 flex flex-wrap gap-1.5 border-t border-white/10 pt-2.5">
                      <button
                        onClick={() => onUpdateStatus(b.id, 'Confirmed')}
                        disabled={b.status === 'Confirmed' || b.status === 'Done'}
                        className="rounded-lg border border-[#14B8A6]/35 bg-[#14B8A6]/12 px-2.5 py-1 text-[11px] font-semibold text-teal-200 disabled:opacity-35"
                      >
                        Confirm
                      </button>
                      <button
                        onClick={() => onMarkAdvancePaid(b.id)}
                        disabled={b.advancePaid || b.status === 'Cancelled'}
                        className="rounded-lg border border-emerald-400/35 bg-emerald-500/12 px-2.5 py-1 text-[11px] font-semibold text-emerald-200 disabled:opacity-35"
                      >
                        Mark Adv Paid
                      </button>
                      <button
                        onClick={() => onUpdateStatus(b.id, 'Done')}
                        disabled={b.status === 'Done' || b.status === 'Cancelled'}
                        className="inline-flex items-center gap-1 rounded-lg border border-sky-400/35 bg-sky-500/12 px-2.5 py-1 text-[11px] font-semibold text-sky-200 disabled:opacity-35"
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
                        onClick={() => onUpdateStatus(b.id, 'Cancelled')}
                        disabled={b.status === 'Cancelled' || b.status === 'Done'}
                        className="rounded-lg border border-white/15 bg-white/5 px-2.5 py-1 text-[11px] font-semibold text-slate-300 disabled:opacity-35"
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
              <h2 className="text-base font-bold text-white">Overdue Dues (bKash Reminder)</h2>
              <p className="mt-1 text-xs text-slate-400">
                One tap queues the Bangla due reminder template with bKash number.
              </p>
              <div className="mt-4 space-y-3">
                {pastDues.map((due) => (
                  <div
                    key={due.id}
                    className="rounded-xl border border-white/10 bg-white/[0.03] p-3.5"
                  >
                    <div className="flex items-start justify-between">
                      <div>
                        <p className="text-sm font-bold text-white">{due.customerName}</p>
                        <p className="text-xs text-slate-400">{due.serviceName}</p>
                      </div>
                      <span className="text-base font-extrabold text-[#FF7A1A]">
                        {formatBDT(due.amount)}
                      </span>
                    </div>
                    <p className="mt-1 text-[11px] text-amber-200">
                      {due.daysOverdue} days overdue{' '}
                      {due.lastRemindedAt ? `• Last reminded: ${due.lastRemindedAt}` : ''}
                    </p>
                    <button
                      onClick={() => onSendDueReminder(due)}
                      className="mt-2.5 flex w-full items-center justify-center gap-1.5 rounded-lg bg-[#FF7A1A] py-2 text-xs font-bold text-white hover:bg-orange-500"
                    >
                      <Send className="h-3.5 w-3.5" /> Queue Due Reminder
                    </button>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </div>
      ) : (
        <div className="mt-6 space-y-4">
          <div className="glass-card flex flex-wrap items-center justify-between gap-3 rounded-2xl p-4">
            <p className="text-sm text-slate-300">
              <strong className="text-white">{queuedPending}</strong> messages queued (Bangla/Banglish templates). Meta API mock mode.
            </p>
            <button
              onClick={onSendAllQueued}
              disabled={queuedPending === 0}
              className="inline-flex items-center gap-1.5 rounded-xl bg-[#14B8A6] px-4 py-2 text-xs font-bold text-[#0B1220] hover:bg-teal-400 disabled:opacity-40"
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
                          sent ? 'bg-emerald-500/15 text-emerald-300' : 'bg-[#FF7A1A]/15 text-orange-200'
                        }`}
                      >
                        {m.status}
                      </span>
                    </div>
                    <p className="mt-2 text-sm font-bold text-white">
                      {m.customerName} <span className="font-normal text-slate-400">({m.phone})</span>
                    </p>
                    <p className="mt-0.5 text-xs text-slate-400">
                      <Clock className="mr-1 inline h-3 w-3" /> {m.scheduledFor}
                    </p>
                    {!sent && (
                      <button
                        onClick={() => onSendQueued(m.id)}
                        className="mt-3 inline-flex items-center gap-1.5 rounded-xl bg-[#FF7A1A] px-3.5 py-1.5 text-xs font-bold text-white hover:bg-orange-500"
                      >
                        <Send className="h-3.5 w-3.5" /> Send Now (Mock)
                      </button>
                    )}
                  </div>
                  <div className="lg:col-span-7">
                    <div className="wa-wallpaper rounded-xl border border-white/10 p-3">
                      <div
                        className={`rounded-2xl rounded-tl-sm px-3.5 py-2.5 text-[12.5px] leading-relaxed font-bn ${
                          sent ? 'bg-[#005C4B]/90 text-emerald-50' : 'bg-[#202C33] text-[#E9EDEF]'
                        }`}
                      >
                        {m.body}
                        <div className="mt-1 flex justify-end gap-1 text-[10px] opacity-70">
                          <span>{sent ? m.sentAt : m.scheduledFor}</span>
                          <CheckCheck className={`h-3.5 w-3.5 ${sent ? 'text-sky-300' : ''}`} />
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
OPX_EOF

cat << 'OPX_EOF' > src/components/OrdersView.tsx
import { useState, type FormEvent } from 'react';
import { CreditCard, Plus, Send, ShoppingBag } from 'lucide-react';
import type { OrderItem, OrderStatus, PaidStatus } from '../types';
import { formatBDT } from '../data/seed';

interface OrdersViewProps {
  orders: OrderItem[];
  onCreateOrder: (input: {
    customerName: string;
    phone: string;
    itemName: string;
    variant: string;
    qty: number;
    unitPrice: number;
    address: string;
    paymentMethod: 'bKash' | 'Nagad';
  }) => void;
  onUpdatePaidStatus: (id: string, status: PaidStatus) => void;
  onUpdateOrderStatus: (id: string, status: OrderStatus) => void;
  onSendPaymentLink: (order: OrderItem) => void;
}

const PAID_STYLE: Record<PaidStatus, string> = {
  Unpaid: 'border-rose-400/35 bg-rose-500/15 text-rose-200',
  'Advance Paid': 'border-amber-400/35 bg-amber-400/15 text-amber-200',
  Paid: 'border-emerald-400/35 bg-emerald-500/15 text-emerald-200',
};

export function OrdersView({
  orders,
  onCreateOrder,
  onUpdatePaidStatus,
  onUpdateOrderStatus,
  onSendPaymentLink,
}: OrdersViewProps) {
  const [showForm, setShowForm] = useState(false);
  const [name, setName] = useState('');
  const [phone, setPhone] = useState('');
  const [item, setItem] = useState('');
  const [variant, setVariant] = useState('');
  const [qty, setQty] = useState(1);
  const [price, setPrice] = useState(950);
  const [address, setAddress] = useState('');
  const [method, setMethod] = useState<'bKash' | 'Nagad'>('bKash');

  const submit = (e: FormEvent) => {
    e.preventDefault();
    if (!name.trim() || !phone.trim() || !item.trim() || !address.trim()) return;
    onCreateOrder({
      customerName: name.trim(),
      phone: phone.trim(),
      itemName: item.trim(),
      variant: variant.trim() || 'Standard',
      qty: Math.max(1, Number(qty) || 1),
      unitPrice: Math.max(50, Number(price) || 50),
      address: address.trim(),
      paymentMethod: method,
    });
    setName('');
    setPhone('');
    setItem('');
    setVariant('');
    setQty(1);
    setAddress('');
    setShowForm(false);
  };

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
            Order Management & Payment Links
          </p>
          <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">
            Numbered Orders ({orders.length})
          </h1>
        </div>
        <button
          onClick={() => setShowForm((v) => !v)}
          className="inline-flex items-center gap-1.5 rounded-xl bg-[#FF7A1A] px-4 py-2.5 text-xs font-bold text-white hover:bg-orange-500"
        >
          <Plus className="h-4 w-4" />
          {showForm ? 'Close Form' : 'New Order'}
        </button>
      </div>

      {showForm && (
        <form
          onSubmit={submit}
          className="glass-card mt-5 grid gap-3 rounded-2xl p-5 sm:grid-cols-2 lg:grid-cols-4"
        >
          <input
            required
            value={name}
            onChange={(e) => setName(e.target.value)}
            placeholder="Customer name"
            className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6]"
          />
          <input
            required
            value={phone}
            onChange={(e) => setPhone(e.target.value)}
            placeholder="Phone (017XX-XXXXXX)"
            className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6]"
          />
          <input
            required
            value={item}
            onChange={(e) => setItem(e.target.value)}
            placeholder="Item name"
            className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6]"
          />
          <input
            value={variant}
            onChange={(e) => setVariant(e.target.value)}
            placeholder="Size / Variant (e.g., 250g Jar)"
            className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6]"
          />
          <input
            type="number"
            min={1}
            value={qty}
            onChange={(e) => setQty(Number(e.target.value))}
            placeholder="Qty"
            className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none"
          />
          <input
            type="number"
            min={50}
            value={price}
            onChange={(e) => setPrice(Number(e.target.value))}
            placeholder="Unit price (৳)"
            className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none"
          />
          <select
            value={method}
            onChange={(e) => setMethod(e.target.value as 'bKash' | 'Nagad')}
            className="rounded-xl border border-white/15 bg-[#0B1220] px-3 py-2 text-xs text-white outline-none"
          >
            <option value="bKash">bKash</option>
            <option value="Nagad">Nagad</option>
          </select>
          <input
            required
            value={address}
            onChange={(e) => setAddress(e.target.value)}
            placeholder="Delivery address"
            className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6] sm:col-span-2 lg:col-span-3"
          />
          <button
            type="submit"
            className="rounded-xl bg-[#14B8A6] py-2 text-xs font-bold text-[#0B1220] hover:bg-teal-400"
          >
            Create Order
          </button>
        </form>
      )}

      <div className="mt-6 grid gap-4 md:grid-cols-2">
        {orders.map((o) => (
          <div key={o.id} className="glass-card rounded-2xl p-5">
            <div className="flex flex-wrap items-start justify-between gap-2">
              <div>
                <div className="flex items-center gap-2">
                  <span className="inline-flex items-center gap-1 rounded-lg bg-[#14B8A6]/15 px-2 py-0.5 text-xs font-bold text-[#14B8A6]">
                    <ShoppingBag className="h-3 w-3" /> {o.orderNumber}
                  </span>
                  <span className="rounded-full bg-white/10 px-2 py-0.5 text-[10px] font-semibold text-slate-300">
                    {o.source}
                  </span>
                  <span
                    className={`rounded-full border px-2 py-0.5 text-[10px] font-bold ${PAID_STYLE[o.paidStatus]}`}
                  >
                    {o.paidStatus}
                  </span>
                </div>
                <h3 className="mt-2 text-base font-bold text-white">{o.customerName}</h3>
                <p className="text-xs text-slate-400">{o.phone}</p>
              </div>
              <div className="text-right">
                <p className="text-xl font-extrabold text-[#FF7A1A]">{formatBDT(o.totalAmount)}</p>
                <p className="text-[11px] text-slate-400">{o.paymentMethod}</p>
              </div>
            </div>

            <div className="mt-3 rounded-xl border border-white/10 bg-[#0B1220]/60 p-3 text-xs text-slate-300">
              <p>
                <strong className="text-white">
                  {o.qty}× {o.itemName}
                </strong>{' '}
                — Variant: {o.variant}
              </p>
              <p className="mt-1 text-slate-400">Address: {o.address}</p>
              <p className="mt-1 flex items-center gap-1 text-[#14B8A6]">
                <CreditCard className="h-3.5 w-3.5" /> {o.paymentLink}
              </p>
            </div>

            <div className="mt-3 flex flex-wrap items-center gap-2">
              <select
                value={o.orderStatus}
                onChange={(e) => onUpdateOrderStatus(o.id, e.target.value as OrderStatus)}
                aria-label="Order status"
                className="rounded-lg border border-white/15 bg-[#0B1220] px-2.5 py-1.5 text-xs font-semibold text-white outline-none"
              >
                {(['New', 'Confirmed', 'Preparing', 'Delivered'] as OrderStatus[]).map((st) => (
                  <option key={st} value={st}>
                    {st}
                  </option>
                ))}
              </select>

              <button
                onClick={() => onSendPaymentLink(o)}
                className="inline-flex items-center gap-1 rounded-lg bg-[#FF7A1A] px-3 py-1.5 text-xs font-bold text-white hover:bg-orange-500"
              >
                <Send className="h-3 w-3" /> Send Payment Link
              </button>

              {o.paidStatus !== 'Advance Paid' && o.paidStatus !== 'Paid' && (
                <button
                  onClick={() => onUpdatePaidStatus(o.id, 'Advance Paid')}
                  className="rounded-lg border border-amber-400/35 bg-amber-400/15 px-2.5 py-1.5 text-xs font-semibold text-amber-200"
                >
                  Mark Adv Paid
                </button>
              )}
              {o.paidStatus !== 'Paid' && (
                <button
                  onClick={() => onUpdatePaidStatus(o.id, 'Paid')}
                  className="rounded-lg border border-emerald-400/35 bg-emerald-500/15 px-2.5 py-1.5 text-xs font-semibold text-emerald-200"
                >
                  Mark Paid
                </button>
              )}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/AgentSetupView.tsx
import { useState, type FormEvent } from 'react';
import { Bot, Camera, Mic, Plus, Send, ShieldAlert, Trash2 } from 'lucide-react';
import type {
  Booking,
  BusinessConfig,
  ChatActionButton,
  ChatMessage,
  EscalationRules,
  ServiceItem,
} from '../types';
import { formatBDT } from '../data/seed';
import { runAIAgent } from '../data/aiEngine';
import { genId, nowLabel } from '../data/repository';

interface AgentSetupViewProps {
  business: BusinessConfig;
  rules: EscalationRules;
  services: ServiceItem[];
  bookings: Booking[];
  onUpdateBusiness: (next: BusinessConfig) => void;
  onUpdateRules: (next: EscalationRules) => void;
  onAddService: (service: Omit<ServiceItem, 'id' | 'staffIds'>) => void;
  onDeleteService: (id: string) => void;
  onTestBookSlot: (btn: ChatActionButton) => string;
  onTestConfirmOrder: (btn: ChatActionButton) => string;
  onAiReplyUsed: () => void;
}

export function AgentSetupView({
  business,
  rules,
  services,
  bookings,
  onUpdateBusiness,
  onUpdateRules,
  onAddService,
  onDeleteService,
  onTestBookSlot,
  onTestConfirmOrder,
  onAiReplyUsed,
}: AgentSetupViewProps) {
  const [svcName, setSvcName] = useState('');
  const [svcPrice, setSvcPrice] = useState(1200);
  const [svcDur, setSvcDur] = useState(45);

  const [chatInput, setChatInput] = useState('');
  const [testMessages, setTestMessages] = useState<ChatMessage[]>([
    {
      id: 'tc-welcome',
      sender: 'ai',
      text: business.welcomeMessage,
      time: nowLabel(),
      buttons: business.welcomeButtons.slice(0, 4).map((b) => ({
        label: b,
        kind: 'menu' as const,
        payload: { text: b },
      })),
    },
  ]);

  const sendTestPrompt = (text: string, attachmentType?: 'voice' | 'photo') => {
    const clean = text.trim();
    if (!clean) return;
    const customerMsg: ChatMessage = {
      id: genId('tc'),
      sender: 'customer',
      text: clean,
      time: nowLabel(),
      attachmentType,
    };

    const result = runAIAgent({
      text: clean,
      attachmentType,
      business,
      rules,
      services,
      bookings,
    });
    onAiReplyUsed();

    const aiMsg: ChatMessage = {
      id: genId('tc-ai'),
      sender: 'ai',
      text: result.escalate
        ? `${result.reply}\n\n[Escalated to Human • Summary: ${result.handoffSummary}]`
        : result.reply,
      time: nowLabel(),
      language: result.language,
      buttons: result.buttons,
    };

    setTestMessages((prev) => [...prev, customerMsg, aiMsg]);
    setChatInput('');
  };

  const handleTestButton = (btn: ChatActionButton) => {
    if (btn.kind === 'slot') {
      const confirmation = onTestBookSlot(btn);
      setTestMessages((prev) => [
        ...prev,
        { id: genId('tc'), sender: 'customer', text: btn.label, time: nowLabel() },
        { id: genId('tc-ai'), sender: 'ai', text: confirmation, time: nowLabel() },
      ]);
      return;
    }
    if (btn.kind === 'confirm_order') {
      const confirmation = onTestConfirmOrder(btn);
      setTestMessages((prev) => [
        ...prev,
        { id: genId('tc'), sender: 'customer', text: btn.label, time: nowLabel() },
        { id: genId('tc-ai'), sender: 'ai', text: confirmation, time: nowLabel() },
      ]);
      return;
    }
    sendTestPrompt(btn.payload.text || btn.label);
  };

  const handleAddSvc = (e: FormEvent) => {
    e.preventDefault();
    if (!svcName.trim()) return;
    onAddService({
      name: svcName.trim(),
      price: Math.max(100, Number(svcPrice) || 100),
      durationMin: Math.max(15, Number(svcDur) || 30),
      category: 'Custom',
      description: 'Added from Agent Setup.',
    });
    setSvcName('');
  };

  return (
    <div className="mx-auto max-w-7xl px-4 py-7 sm:px-6">
      <div>
        <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
          AI Knowledge Base & Guardrails
        </p>
        <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">
          Agent Setup & Live Test Chat
        </h1>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-12">
        {/* Left Config */}
        <div className="space-y-6 lg:col-span-7">
          {/* Business Info */}
          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-white">Business Profile</h2>
            <div className="mt-4 grid gap-3 sm:grid-cols-2">
              <label className="text-xs text-slate-400">
                Business Name
                <input
                  value={business.name}
                  onChange={(e) => onUpdateBusiness({ ...business, name: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-sm text-white outline-none focus:border-[#14B8A6]"
                />
              </label>
              <label className="text-xs text-slate-400">
                Working Hours
                <input
                  value={business.hours}
                  onChange={(e) => onUpdateBusiness({ ...business, hours: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-sm text-white outline-none focus:border-[#14B8A6]"
                />
              </label>
              <label className="text-xs text-slate-400">
                bKash Number
                <input
                  value={business.bkashNumber}
                  onChange={(e) => onUpdateBusiness({ ...business, bkashNumber: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-sm text-white outline-none focus:border-[#14B8A6]"
                />
              </label>
              <label className="text-xs text-slate-400">
                Nagad Number
                <input
                  value={business.nagadNumber}
                  onChange={(e) => onUpdateBusiness({ ...business, nagadNumber: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-sm text-white outline-none focus:border-[#14B8A6]"
                />
              </label>
              <label className="text-xs text-slate-400 sm:col-span-2">
                Full Address
                <input
                  value={business.address}
                  onChange={(e) => onUpdateBusiness({ ...business, address: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-sm text-white outline-none focus:border-[#14B8A6]"
                />
              </label>
            </div>
          </div>

          {/* Services (Live Knowledge) */}
          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-white">
              Services & Prices (AI answers strictly from this list)
            </h2>
            <div className="mt-3 space-y-2">
              {services.map((s) => (
                <div
                  key={s.id}
                  className="flex items-center justify-between rounded-xl border border-white/10 bg-white/[0.025] px-3.5 py-2 text-xs"
                >
                  <div>
                    <span className="font-bold text-white">{s.name}</span>
                    <span className="ml-2 text-slate-400">{s.durationMin} min</span>
                  </div>
                  <div className="flex items-center gap-3">
                    <span className="font-bold text-[#FF7A1A]">{formatBDT(s.price)}</span>
                    {services.length > 1 && (
                      <button
                        onClick={() => onDeleteService(s.id)}
                        className="text-slate-500 hover:text-rose-400"
                      >
                        <Trash2 className="h-3.5 w-3.5" />
                      </button>
                    )}
                  </div>
                </div>
              ))}
            </div>

            <form onSubmit={handleAddSvc} className="mt-3 grid gap-2 sm:grid-cols-4">
              <input
                value={svcName}
                onChange={(e) => setSvcName(e.target.value)}
                placeholder="New service..."
                className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6] sm:col-span-2"
              />
              <input
                type="number"
                value={svcPrice}
                onChange={(e) => setSvcPrice(Number(e.target.value))}
                className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none"
              />
              <button
                type="submit"
                className="inline-flex items-center justify-center gap-1 rounded-xl bg-[#14B8A6] px-3 py-2 text-xs font-bold text-[#0B1220] hover:bg-teal-400"
              >
                <Plus className="h-3.5 w-3.5" /> Add
              </button>
              <input
                type="hidden"
                value={svcDur}
                onChange={(e) => setSvcDur(Number(e.target.value))}
              />
            </form>
          </div>

          {/* Escalation Rules */}
          <div className="glass-card rounded-2xl p-5">
            <h2 className="flex items-center gap-2 text-base font-bold text-white">
              <ShieldAlert className="h-4 w-4 text-[#FF7A1A]" />
              Human Handoff Rules
            </h2>
            <div className="mt-3 grid gap-2.5 sm:grid-cols-2">
              {(
                [
                  ['complaintToHuman', 'Complaints -> Escalate to Human'],
                  ['medicalToHuman', 'Medical / Allergy -> Escalate to Human'],
                  ['paymentDisputeToHuman', 'Payment Dispute / Refund -> Human'],
                  ['unsureMediaToHuman', 'Voice Note / Photo -> Human Check'],
                ] as [keyof EscalationRules, string][]
              ).map(([key, label]) => (
                <button
                  key={key}
                  onClick={() => onUpdateRules({ ...rules, [key]: !rules[key] })}
                  className={`flex items-center justify-between rounded-xl border px-3.5 py-2.5 text-xs font-semibold transition ${
                    rules[key]
                      ? 'border-[#14B8A6]/40 bg-[#14B8A6]/12 text-teal-100'
                      : 'border-white/10 bg-white/[0.02] text-slate-400'
                  }`}
                >
                  <span>{label}</span>
                  <span
                    className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                      rules[key] ? 'bg-[#14B8A6] text-[#0B1220]' : 'bg-white/10 text-slate-400'
                    }`}
                  >
                    {rules[key] ? 'ON' : 'OFF'}
                  </span>
                </button>
              ))}
            </div>
          </div>

          {/* Welcome Menu */}
          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-white">Welcome Menu Buttons</h2>
            <div className="mt-3 flex flex-wrap gap-2">
              {business.welcomeButtons.map((btn) => (
                <span
                  key={btn}
                  className="rounded-xl border border-[#FF7A1A]/35 bg-[#FF7A1A]/10 px-3 py-1.5 text-xs font-semibold text-orange-200"
                >
                  {btn}
                </span>
              ))}
            </div>
          </div>
        </div>

        {/* Right Live Test Chat */}
        <div className="lg:col-span-5">
          <div className="glass-card sticky top-20 flex flex-col overflow-hidden rounded-3xl">
            <div className="flex items-center justify-between border-b border-white/10 bg-[#1F2C34] px-4 py-3">
              <div className="flex items-center gap-2">
                <Bot className="h-5 w-5 text-[#14B8A6]" />
                <div>
                  <p className="text-sm font-bold text-white">Live AI Test Chat</p>
                  <p className="text-[10px] text-emerald-300">Auto-detects বাংলা / Banglish / EN</p>
                </div>
              </div>
              <button
                onClick={() => setTestMessages([testMessages[0]])}
                className="rounded-lg bg-white/10 px-2 py-1 text-[10px] font-semibold text-slate-200 hover:bg-white/20"
              >
                Clear
              </button>
            </div>

            <div className="wa-wallpaper flex h-[400px] flex-col gap-2.5 overflow-y-auto p-3.5">
              {testMessages.map((m) => (
                <div
                  key={m.id}
                  className={`max-w-[90%] rounded-2xl px-3 py-2 text-[12.5px] leading-relaxed font-bn ${
                    m.sender === 'customer'
                      ? 'self-end rounded-tr-sm bg-[#005C4B] text-white'
                      : 'self-start rounded-tl-sm bg-[#202C33] text-[#E9EDEF]'
                  }`}
                >
                  <p className="whitespace-pre-line">{m.text}</p>
                  {m.buttons && (
                    <div className="mt-2 flex flex-wrap gap-1.5">
                      {m.buttons.map((b) => (
                        <button
                          key={b.label}
                          onClick={() => handleTestButton(b)}
                          className="rounded-lg border border-[#14B8A6]/45 bg-[#14B8A6]/15 px-2.5 py-1 text-[11px] font-semibold text-teal-200 hover:bg-[#14B8A6]/30"
                        >
                          {b.label}
                        </button>
                      ))}
                    </div>
                  )}
                </div>
              ))}
            </div>

            {/* Quick Test Chips */}
            <div className="flex flex-wrap gap-1.5 border-t border-white/10 bg-[#0F182B] px-3 pt-2.5">
              {[
                'Bridal makeover er price koto?',
                'Order Serum',
                'আমার স্কিনে অ্যালার্জি আছে',
                'Complaint: wrong charge',
              ].map((sample) => (
                <button
                  key={sample}
                  onClick={() => sendTestPrompt(sample)}
                  className="rounded-full border border-white/10 bg-white/[0.04] px-2.5 py-1 text-[10px] font-medium text-slate-300 hover:border-[#FF7A1A]/50 hover:text-white"
                >
                  {sample}
                </button>
              ))}
            </div>

            <div className="flex items-center gap-1.5 bg-[#0F182B] px-3 py-2.5">
              <button
                onClick={() => sendTestPrompt('Voice note: Kalke hair spa slot ache?', 'voice')}
                title="Simulate voice note"
                className="rounded-xl border border-white/10 bg-white/[0.05] p-2 text-[#14B8A6] hover:bg-white/10"
              >
                <Mic className="h-4 w-4" />
              </button>
              <button
                onClick={() => sendTestPrompt('Photo: bKash payment screenshot', 'photo')}
                title="Simulate photo"
                className="rounded-xl border border-white/10 bg-white/[0.05] p-2 text-[#FF7A1A] hover:bg-white/10"
              >
                <Camera className="h-4 w-4" />
              </button>
              <input
                value={chatInput}
                onChange={(e) => setChatInput(e.target.value)}
                onKeyDown={(e) => e.key === 'Enter' && sendTestPrompt(chatInput)}
                placeholder="Ask in Bangla, Banglish or EN..."
                className="flex-1 rounded-xl border border-white/15 bg-white/[0.05] px-3 py-2 text-xs text-white placeholder-slate-500 outline-none focus:border-[#14B8A6]"
              />
              <button
                onClick={() => sendTestPrompt(chatInput)}
                className="rounded-xl bg-[#FF7A1A] p-2 text-white hover:bg-orange-500"
              >
                <Send className="h-4 w-4" />
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
OPX_EOF

cat << 'OPX_EOF' > src/components/WebsiteQrView.tsx
import { useMemo, useState, type FormEvent } from 'react';
import { CalendarCheck, CheckCircle2, Globe, QrCode, ShoppingBag } from 'lucide-react';
import type { Booking, BusinessConfig, MenuItem, ServiceItem } from '../types';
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
    <div className="inline-flex flex-col items-center rounded-2xl bg-white p-3.5 shadow-xl">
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
              fill="#0B1220"
            />
          ) : null
        )}
      </svg>
      <span className="mt-1.5 text-[10px] font-bold tracking-wider text-slate-800">{label}</span>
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
        <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
          Customer-Facing Storefront
        </p>
        <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">
          Public Booking Page & QR Menu Preview
        </h1>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-2">
        {/* Public Booking Page Preview */}
        <div className="glass-card overflow-hidden rounded-3xl">
          <div className="flex items-center justify-between border-b border-white/10 bg-white/[0.04] px-5 py-3">
            <span className="inline-flex items-center gap-2 text-xs font-bold text-[#14B8A6]">
              <Globe className="h-4 w-4" /> opareex.vercel.app/book/sparkle-studio
            </span>
            <span className="rounded-full bg-emerald-500/15 px-2 py-0.5 text-[10px] font-bold text-emerald-300">
              LIVE
            </span>
          </div>

          <form onSubmit={handleBook} className="space-y-4 p-5">
            <div>
              <h2 className="text-xl font-extrabold text-white">{business.name}</h2>
              <p className="text-xs text-slate-400">{business.address}</p>
            </div>

            {bookedDone && (
              <div className="flex items-center gap-2 rounded-xl border border-[#14B8A6]/40 bg-[#14B8A6]/15 px-3 py-2 text-xs font-semibold text-teal-100">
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
                      ? 'border-[#FF7A1A] bg-[#FF7A1A]/15'
                      : 'border-white/10 bg-white/[0.03]'
                  }`}
                >
                  <p className="font-bold text-white">{s.name}</p>
                  <p className="mt-0.5 text-[#FF7A1A]">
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
                      ? 'border-[#14B8A6] bg-[#14B8A6]/20 text-white'
                      : 'border-white/10 bg-white/[0.03] text-slate-300'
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
                        ? 'cursor-not-allowed border-rose-500/20 bg-rose-500/[0.06] text-slate-500 line-through'
                        : time === slot
                          ? 'border-[#14B8A6] bg-[#14B8A6] text-[#0B1220]'
                          : 'border-white/10 bg-white/[0.03] text-slate-200'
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
                className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6]"
              />
              <input
                required
                value={phone}
                onChange={(e) => setPhone(e.target.value)}
                placeholder="WhatsApp number"
                className="rounded-xl border border-white/15 bg-white/[0.04] px-3 py-2 text-xs text-white outline-none focus:border-[#14B8A6]"
              />
            </div>

            <button
              type="submit"
              disabled={!time}
              className="flex w-full items-center justify-center gap-2 rounded-xl bg-[#FF7A1A] py-3 text-sm font-bold text-white hover:bg-orange-500 disabled:opacity-40"
            >
              <CalendarCheck className="h-4 w-4" />
              {time ? `Confirm ${day.weekday} • ${time}` : 'Select an available slot'}
            </button>
          </form>
        </div>

        {/* QR Menu / Mini Store Preview */}
        <div className="glass-card overflow-hidden rounded-3xl">
          <div className="flex items-center justify-between border-b border-white/10 bg-white/[0.04] px-5 py-3">
            <span className="inline-flex items-center gap-2 text-xs font-bold text-[#FF7A1A]">
              <QrCode className="h-4 w-4" /> QR Menu & Express Store
            </span>
            <select
              value={tableNo}
              onChange={(e) => setTableNo(e.target.value)}
              className="rounded-lg border border-white/15 bg-[#0B1220] px-2 py-1 text-[11px] font-semibold text-white"
            >
              {['Table 01', 'Table 04', 'Table 07', 'Home Delivery'].map((t) => (
                <option key={t}>{t}</option>
              ))}
            </select>
          </div>

          <div className="p-5">
            <div className="flex flex-col items-center gap-4 rounded-2xl border border-white/10 bg-[#0B1220]/70 p-4 sm:flex-row">
              <FakeQrCode label={tableNo.toUpperCase()} />
              <div className="text-center sm:text-left">
                <h2 className="text-lg font-extrabold text-white">Scan to Order</h2>
                <p className="mt-1 text-xs leading-relaxed text-slate-400">
                  Customers scan at your salon chair, restaurant table, or counter. Orders land
                  instantly in the <strong className="text-[#14B8A6]">Orders</strong> tab with a
                  bKash/Nagad link.
                </p>
                <div className="mt-3 grid gap-2 sm:grid-cols-2">
                  <input
                    value={guestName}
                    onChange={(e) => setGuestName(e.target.value)}
                    placeholder="Guest name"
                    className="rounded-lg border border-white/15 bg-white/[0.04] px-2.5 py-1.5 text-xs text-white outline-none"
                  />
                  <input
                    value={guestPhone}
                    onChange={(e) => setGuestPhone(e.target.value)}
                    placeholder="WhatsApp number"
                    className="rounded-lg border border-white/15 bg-white/[0.04] px-2.5 py-1.5 text-xs text-white outline-none"
                  />
                </div>
              </div>
            </div>

            <div className="mt-4 grid gap-2.5 sm:grid-cols-2">
              {STORE_MENU_ITEMS.map((item) => (
                <div
                  key={item.id}
                  className="flex flex-col justify-between rounded-xl border border-white/10 bg-white/[0.025] p-3"
                >
                  <div>
                    <div className="flex items-start justify-between gap-2">
                      <p className="text-xs font-bold text-white">{item.name}</p>
                      <span className="text-xs font-extrabold text-[#FF7A1A]">
                        {formatBDT(item.price)}
                      </span>
                    </div>
                    <p className="text-[10px] text-[#14B8A6]">{item.variant}</p>
                    <p className="mt-1 text-[11px] text-slate-400">{item.desc}</p>
                  </div>
                  <button
                    onClick={() => onQrOrder(item, tableNo, guestName || 'QR Guest', guestPhone)}
                    className="mt-2.5 inline-flex w-full items-center justify-center gap-1 rounded-lg bg-[#14B8A6] py-1.5 text-[11px] font-bold text-[#0B1220] hover:bg-teal-400"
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
OPX_EOF

cat << 'OPX_EOF' > src/components/ReportsView.tsx
import { useMemo } from 'react';
import { Banknote, CalendarCheck, RefreshCcw, Star } from 'lucide-react';
import type { Booking, Conversation, OrderItem, QueuedMessage } from '../types';
import { formatBDT } from '../data/seed';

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
  const data = useMemo(() => {
    const bookingRevenue = bookings
      .filter((b) => b.status !== 'Cancelled' && b.status !== 'No-show')
      .reduce((s, b) => s + b.price, 0);
    const orderRevenue = orders.reduce((s, o) => s + o.totalAmount, 0);
    const reviewsSent = queuedMessages.filter(
      (m) => m.type === 'review_request' && m.status === 'Sent'
    ).length;

    const statusCounts = [
      { label: 'Confirmed', count: bookings.filter((b) => b.status === 'Confirmed').length, color: 'bg-[#14B8A6]' },
      { label: 'Done', count: bookings.filter((b) => b.status === 'Done').length, color: 'bg-sky-400' },
      { label: 'Pending', count: bookings.filter((b) => b.status === 'Pending').length, color: 'bg-amber-400' },
      { label: 'No-show', count: bookings.filter((b) => b.status === 'No-show').length, color: 'bg-rose-400' },
      { label: 'Cancelled', count: bookings.filter((b) => b.status === 'Cancelled').length, color: 'bg-slate-400' },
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
        <p className="text-xs font-bold uppercase tracking-widest text-[#14B8A6]">
          Analytics & Automation ROI
        </p>
        <h1 className="mt-1 text-2xl font-extrabold text-white sm:text-3xl">Reports</h1>
      </div>

      <div className="mt-6 grid grid-cols-2 gap-4 lg:grid-cols-4">
        <div className="glass-card rounded-2xl p-5">
          <CalendarCheck className="h-5 w-5 text-sky-300" />
          <p className="mt-3 text-2xl font-extrabold text-white">{bookings.length}</p>
          <p className="text-xs text-slate-400">Total Bookings Tracked</p>
        </div>
        <div className="glass-card rounded-2xl p-5">
          <Banknote className="h-5 w-5 text-[#FF7A1A]" />
          <p className="mt-3 text-2xl font-extrabold text-white">{formatBDT(data.totalRevenue)}</p>
          <p className="text-xs text-slate-400">
            Bookings {formatBDT(data.bookingRevenue)} + Orders {formatBDT(data.orderRevenue)}
          </p>
        </div>
        <div className="glass-card rounded-2xl p-5">
          <Star className="h-5 w-5 text-amber-300" />
          <p className="mt-3 text-2xl font-extrabold text-white">{data.reviewsSent}</p>
          <p className="text-xs text-slate-400">Google Review Requests Sent</p>
        </div>
        <div className="glass-card rounded-2xl p-5">
          <RefreshCcw className="h-5 w-5 text-[#14B8A6]" />
          <p className="mt-3 text-2xl font-extrabold text-white">{followUpsSent}</p>
          <p className="text-xs text-slate-400">Automated Follow-ups Sent</p>
        </div>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-2">
        {/* Booking Status Distribution */}
        <div className="glass-card rounded-2xl p-5">
          <h2 className="text-base font-bold text-white">Bookings by Status</h2>
          <div className="mt-5 space-y-3.5">
            {data.statusCounts.map((s) => (
              <div key={s.label}>
                <div className="mb-1 flex justify-between text-xs">
                  <span className="font-semibold text-slate-300">{s.label}</span>
                  <span className="font-bold text-white">{s.count}</span>
                </div>
                <div className="h-2.5 overflow-hidden rounded-full bg-white/10">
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
            <h2 className="text-base font-bold text-white">AI vs Human Handoff Split</h2>
            <div className="mt-4 flex h-4 overflow-hidden rounded-full bg-white/10">
              <div
                className="bg-[#14B8A6] transition-all"
                style={{ width: `${data.aiPct}%` }}
              />
              <div
                className="bg-[#FF7A1A] transition-all"
                style={{ width: `${data.humanPct}%` }}
              />
            </div>
            <div className="mt-3 flex justify-between text-xs">
              <span className="font-semibold text-[#14B8A6]">AI Automated: {data.aiPct}%</span>
              <span className="font-semibold text-[#FF7A1A]">Human Handoff: {data.humanPct}%</span>
            </div>
          </div>

          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-white">Customer Language Auto-Detection</h2>
            <div className="mt-4 grid grid-cols-3 gap-3 text-center">
              <div className="rounded-xl border border-white/10 bg-white/[0.03] p-3">
                <p className="text-xl font-extrabold text-white">{data.langCounts.banglish}</p>
                <p className="text-xs text-[#FF7A1A]">Banglish</p>
              </div>
              <div className="rounded-xl border border-white/10 bg-white/[0.03] p-3">
                <p className="text-xl font-extrabold text-white">{data.langCounts.bn}</p>
                <p className="font-bn text-xs text-[#14B8A6]">বাংলা</p>
              </div>
              <div className="rounded-xl border border-white/10 bg-white/[0.03] p-3">
                <p className="text-xl font-extrabold text-white">{data.langCounts.en}</p>
                <p className="text-xs text-sky-300">English</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
OPX_EOF

echo "4/4 Wiring App.tsx & main.tsx..."

cat << 'OPX_EOF' > src/App.tsx
import { useCallback, useEffect, useMemo, useState } from 'react';
import type {
  AppDataSnapshot,
  BookingStatus,
  ChatActionButton,
  DueItem,
  MenuItem,
  OrderItem,
  OrderStatus,
  PaidStatus,
  QueuedMessage,
  ServiceItem,
  ToastItem,
  ViewTab,
} from './types';
import { calcAdvance, formatBDT } from './data/seed';
import { buildWhatsAppTemplate } from './data/templates';
import { runAIAgent } from './data/aiEngine';
import {
  dispatchWhatsAppMessageMock,
  genId,
  loadSnapshot,
  nowLabel,
  resetSnapshot,
  saveSnapshot,
} from './data/repository';
import { Navbar } from './components/Navbar';
import { ToastContainer } from './components/ToastContainer';
import { LandingView } from './components/LandingView';
import { DashboardView } from './components/DashboardView';
import { InboxCrmView } from './components/InboxCrmView';
import { BookingView } from './components/BookingView';
import { OrdersView } from './components/OrdersView';
import { AgentSetupView } from './components/AgentSetupView';
import { WebsiteQrView } from './components/WebsiteQrView';
import { ReportsView } from './components/ReportsView';

export function App() {
  const [state, setState] = useState<AppDataSnapshot>(() => loadSnapshot());
  const [activeTab, setActiveTab] = useState<ViewTab>('landing');
  const [toasts, setToasts] = useState<ToastItem[]>([]);

  useEffect(() => {
    saveSnapshot(state);
  }, [state]);

  const dismissToast = useCallback((id: string) => {
    setToasts((prev) => prev.filter((t) => t.id !== id));
  }, []);

  const toast = useCallback(
    (title: string, description?: string, variant: ToastItem['variant'] = 'success') => {
      const id = genId('toast');
      setToasts((prev) => [...prev.slice(-3), { id, title, description, variant }]);
      window.setTimeout(() => {
        setToasts((prev) => prev.filter((t) => t.id !== id));
      }, 4200);
    },
    []
  );

  const navigate = (tab: ViewTab) => {
    setActiveTab(tab);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const attentionCount = useMemo(
    () => state.conversations.filter((c) => c.needsAttention || c.mode === 'human').length,
    [state.conversations]
  );

  const queuedCount = useMemo(
    () => state.queuedMessages.filter((m) => m.status === 'Queued').length,
    [state.queuedMessages]
  );

  const handleReset = () => {
    setState(resetSnapshot());
    toast('Demo data reset', 'Fresh Sparkle Studio seed data restored.', 'info');
  };

  // --- Shared Booking Helper (prevents double booking + queues 3 Bangla reminders) ---
  const createBookingInternal = (input: {
    serviceId: string;
    dateKey: string;
    dateLabel: string;
    time: string;
    customerName: string;
    phone: string;
  }) => {
    const conflict = state.bookings.some(
      (b) =>
        b.dateKey === input.dateKey &&
        b.time === input.time &&
        b.status !== 'No-show' &&
        b.status !== 'Cancelled'
    );
    if (conflict) {
      toast('Slot unavailable', `${input.time} on ${input.dateLabel} is already booked.`, 'error');
      return null;
    }

    const svc = state.services.find((s) => s.id === input.serviceId) ?? state.services[0];
    const staffMember =
      state.staff.find((st) => svc.staffIds.includes(st.id)) ?? state.staff[0];
    const bookingId = genId('bk');
    const advanceAmount = calcAdvance(svc.price, state.business.advancePercent);
    const createdAt = nowLabel();

    const booking = {
      id: bookingId,
      customerName: input.customerName,
      phone: input.phone,
      serviceId: svc.id,
      serviceName: svc.name,
      staffName: staffMember?.name ?? 'Assigned Team',
      price: svc.price,
      durationMin: svc.durationMin,
      advanceAmount,
      advancePaid: false,
      dateKey: input.dateKey,
      dateLabel: input.dateLabel,
      time: input.time,
      status: 'Confirmed' as const,
      createdAt,
    };

    const newReminders: QueuedMessage[] = [
      {
        id: genId('q'),
        bookingId,
        type: 'confirmation',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: 'Immediate',
        status: 'Queued',
        body: buildWhatsAppTemplate('confirmation', state.business, {
          name: input.customerName,
          service: svc.name,
          date: input.dateLabel,
          time: input.time,
        }),
        createdAt,
      },
      {
        id: genId('q'),
        bookingId,
        type: 'reminder_1d',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `1 day before ${input.time}`,
        status: 'Queued',
        body: buildWhatsAppTemplate('reminder_1d', state.business, {
          name: input.customerName,
          service: svc.name,
          time: input.time,
        }),
        createdAt,
      },
      {
        id: genId('q'),
        bookingId,
        type: 'reminder_2h',
        customerName: input.customerName,
        phone: input.phone,
        scheduledFor: `2 hrs before ${input.time} (${input.dateLabel})`,
        status: 'Queued',
        body: buildWhatsAppTemplate('reminder_2h', state.business, {
          name: input.customerName,
          time: input.time,
        }),
        createdAt,
      },
    ];

    setState((prev) => ({
      ...prev,
      bookings: [booking, ...prev.bookings],
      queuedMessages: [...newReminders, ...prev.queuedMessages],
      followUpsSent: prev.followUpsSent + 1,
    }));

    toast(
      `Booked for ${input.customerName}`,
      `${svc.name} • ${input.dateLabel} ${input.time}. 3 WhatsApp reminders queued.`
    );
    return booking;
  };

  // --- Shared Order Helper ---
  const createOrderInternal = (input: {
    customerName: string;
    phone: string;
    itemName: string;
    variant: string;
    qty: number;
    unitPrice: number;
    address: string;
    paymentMethod: 'bKash' | 'Nagad';
    source: OrderItem['source'];
  }) => {
    const nextNum = 1041 + state.orders.length;
    const orderNumber = `#${nextNum}`;
    const totalAmount = input.qty * input.unitPrice;
    const advanceAmount = calcAdvance(totalAmount, state.business.advancePercent);
    const paymentLink = `${state.business.paymentLinkBase}/${nextNum}`;
    const orderId = genId('ord');
    const createdAt = nowLabel();

    const newOrder: OrderItem = {
      id: orderId,
      orderNumber,
      customerName: input.customerName,
      phone: input.phone,
      itemName: input.itemName,
      variant: input.variant,
      qty: input.qty,
      totalAmount,
      advanceAmount,
      address: input.address,
      paidStatus: 'Unpaid',
      orderStatus: 'New',
      paymentMethod: input.paymentMethod,
      paymentLink,
      createdAt,
      source: input.source,
    };

    const confirmMsg: QueuedMessage = {
      id: genId('q'),
      orderId,
      type: 'order_confirm',
      customerName: input.customerName,
      phone: input.phone,
      scheduledFor: 'Immediate',
      status: 'Queued',
      body: buildWhatsAppTemplate('order_confirm', state.business, {
        name: input.customerName,
        orderNumber,
        itemName: input.itemName,
        variant: input.variant,
        amount: totalAmount,
        paymentLink,
      }),
      createdAt,
    };

    setState((prev) => ({
      ...prev,
      orders: [newOrder, ...prev.orders],
      queuedMessages: [confirmMsg, ...prev.queuedMessages],
    }));
    toast(`Order ${orderNumber} created`, `${input.itemName} • ${formatBDT(totalAmount)}`);
    return newOrder;
  };

  // --- Booking status updates ---
  const handleUpdateBookingStatus = (id: string, status: BookingStatus) => {
    const target = state.bookings.find((b) => b.id === id);
    if (!target) return;

    setState((prev) => {
      const nextBookings = prev.bookings.map((b) => (b.id === id ? { ...b, status } : b));
      let nextQueue = prev.queuedMessages;
      if (status === 'Done') {
        const exists = prev.queuedMessages.some(
          (m) => m.bookingId === id && m.type === 'review_request'
        );
        if (!exists) {
          nextQueue = [
            {
              id: genId('q'),
              bookingId: id,
              type: 'review_request',
              customerName: target.customerName,
              phone: target.phone,
              scheduledFor: 'Post-service (Ready)',
              status: 'Queued',
              body: buildWhatsAppTemplate('review_request', prev.business, {
                name: target.customerName,
              }),
              createdAt: nowLabel(),
            },
            ...prev.queuedMessages,
          ];
        }
      }
      return { ...prev, bookings: nextBookings, queuedMessages: nextQueue };
    });

    if (status === 'Done') {
      toast('Marked Done + Review queued ⭐', `Google review link queued for ${target.customerName}.`, 'info');
    } else if (status === 'No-show' || status === 'Cancelled') {
      toast(`Booking ${status}`, `${target.time} on ${target.dateLabel} is open again.`, 'warning');
    } else {
      toast(`Booking ${status}`, `${target.customerName}'s appointment updated.`);
    }
  };

  const handleMarkAdvancePaid = (id: string) => {
    setState((prev) => ({
      ...prev,
      bookings: prev.bookings.map((b) =>
        b.id === id
          ? { ...b, advancePaid: true, status: b.status === 'Pending' ? 'Confirmed' : b.status }
          : b
      ),
    }));
    toast('Advance payment marked paid');
  };

  const handleSendDueReminder = (due: DueItem) => {
    const msg: QueuedMessage = {
      id: genId('q'),
      dueId: due.id,
      type: 'due_reminder',
      customerName: due.customerName,
      phone: due.phone,
      scheduledFor: 'Ready to send',
      status: 'Queued',
      body: buildWhatsAppTemplate('due_reminder', state.business, {
        name: due.customerName,
        amount: due.amount,
      }),
      createdAt: nowLabel(),
    };
    setState((prev) => ({
      ...prev,
      queuedMessages: [msg, ...prev.queuedMessages],
      pastDues: prev.pastDues.map((d) =>
        d.id === due.id ? { ...d, lastRemindedAt: 'Just now' } : d
      ),
      followUpsSent: prev.followUpsSent + 1,
    }));
    toast('Due reminder queued', `${formatBDT(due.amount)} bKash reminder ready.`, 'warning');
  };

  const handleSendQueued = async (id: string) => {
    const target = state.queuedMessages.find((m) => m.id === id);
    if (!target || target.status === 'Sent') return;
    await dispatchWhatsAppMessageMock({
      to: target.phone,
      body: target.body,
      templateType: target.type,
    });
    setState((prev) => ({
      ...prev,
      queuedMessages: prev.queuedMessages.map((m) =>
        m.id === id ? { ...m, status: 'Sent', sentAt: nowLabel() } : m
      ),
    }));
    toast('Sent (Mock Meta API)', `Delivered to ${target.customerName}.`);
  };

  const handleSendAllQueued = () => {
    const count = state.queuedMessages.filter((m) => m.status === 'Queued').length;
    if (!count) return;
    setState((prev) => ({
      ...prev,
      queuedMessages: prev.queuedMessages.map((m) =>
        m.status === 'Queued' ? { ...m, status: 'Sent', sentAt: nowLabel() } : m
      ),
    }));
    toast(`${count} messages sent (Mock)`, 'All queued WhatsApp messages marked Sent.');
  };

  // --- Inbox/CRM Handlers ---
  const handleToggleMode = (convId: string) => {
    setState((prev) => ({
      ...prev,
      conversations: prev.conversations.map((c) =>
        c.id === convId
          ? {
              ...c,
              mode: c.mode === 'ai' ? 'human' : 'ai',
              needsAttention: c.mode === 'ai' ? c.needsAttention : false,
            }
          : c
      ),
    }));
    toast('Chat mode updated', undefined, 'info');
  };

  const handleInboxSend = (
    convId: string,
    text: string,
    asSender: 'customer' | 'human',
    attachmentType?: 'voice' | 'photo'
  ) => {
    const conv = state.conversations.find((c) => c.id === convId);
    if (!conv) return;

    const newMsg = {
      id: genId('cm'),
      sender: asSender,
      text,
      time: nowLabel(),
      attachmentType,
      attachmentLabel:
        attachmentType === 'voice' ? 'Voice note' : attachmentType === 'photo' ? 'Photo' : undefined,
    };

    if (asSender === 'human') {
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? {
                ...c,
                mode: 'human',
                needsAttention: false,
                lastMessageTime: 'Just now',
                messages: [...c.messages, newMsg],
              }
            : c
        ),
      }));
      toast('Team reply sent (Mock)');
      return;
    }

    // Customer simulation: run AI only if in AI mode
    if (conv.mode === 'ai') {
      const res = runAIAgent({
        text,
        attachmentType,
        business: state.business,
        rules: state.rules,
        services: state.services,
        bookings: state.bookings,
      });
      const aiMsg = {
        id: genId('cm-ai'),
        sender: 'ai' as const,
        text: res.reply,
        time: nowLabel(),
        language: res.language,
        buttons: res.buttons,
      };
      setState((prev) => ({
        ...prev,
        aiRepliesUsed: prev.aiRepliesUsed + 1,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? {
                ...c,
                language: res.language,
                mode: res.escalate ? 'human' : c.mode,
                needsAttention: Boolean(res.escalate),
                handoffSummary: res.handoffSummary || c.handoffSummary,
                lastMessageTime: 'Just now',
                messages: [...c.messages, newMsg, aiMsg],
              }
            : c
        ),
      }));
      if (res.escalate) {
        toast('Human handoff triggered!', res.handoffSummary, 'warning');
      }
    } else {
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? { ...c, needsAttention: true, lastMessageTime: 'Just now', messages: [...c.messages, newMsg] }
            : c
        ),
      }));
      toast('New customer message', 'AI is paused (Human Mode active).', 'info');
    }
  };

  const handleInboxActionButton = (convId: string, btn: ChatActionButton) => {
    const conv = state.conversations.find((c) => c.id === convId);
    if (!conv) return;
    if (btn.kind === 'slot' && btn.payload.serviceId && btn.payload.dateKey && btn.payload.time) {
      const bk = createBookingInternal({
        serviceId: btn.payload.serviceId,
        dateKey: btn.payload.dateKey,
        dateLabel: btn.payload.dateLabel || btn.payload.dateKey,
        time: btn.payload.time,
        customerName: conv.customerName,
        phone: conv.phone,
      });
      if (bk) {
        const confirmText = buildWhatsAppTemplate('confirmation', state.business, {
          name: conv.customerName,
          service: bk.serviceName,
          date: bk.dateLabel,
          time: bk.time,
        });
        setState((prev) => ({
          ...prev,
          conversations: prev.conversations.map((c) =>
            c.id === convId
              ? {
                  ...c,
                  messages: [
                    ...c.messages,
                    { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() },
                    { id: genId('cm-ai'), sender: 'ai', text: confirmText, time: nowLabel() },
                  ],
                }
              : c
          ),
        }));
      }
      return;
    }
    if (btn.kind === 'confirm_order' && btn.payload.itemName && btn.payload.price) {
      const ord = createOrderInternal({
        customerName: conv.customerName,
        phone: conv.phone,
        itemName: btn.payload.itemName,
        variant: btn.payload.variant || 'Standard',
        qty: 1,
        unitPrice: btn.payload.price,
        address: btn.payload.address || 'Dhaka',
        paymentMethod: 'bKash',
        source: 'WhatsApp AI',
      });
      const text = buildWhatsAppTemplate('order_confirm', state.business, {
        name: conv.customerName,
        orderNumber: ord.orderNumber,
        itemName: ord.itemName,
        variant: ord.variant,
        amount: ord.totalAmount,
        paymentLink: ord.paymentLink,
      });
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? {
                ...c,
                messages: [
                  ...c.messages,
                  { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() },
                  { id: genId('cm-ai'), sender: 'ai', text, time: nowLabel() },
                ],
              }
            : c
        ),
      }));
      return;
    }
    handleInboxSend(convId, btn.payload.text || btn.label, 'customer');
  };

  // --- Orders Handlers ---
  const handleSendOrderPaymentLink = (order: OrderItem) => {
    const msg: QueuedMessage = {
      id: genId('q'),
      orderId: order.id,
      type: 'order_confirm',
      customerName: order.customerName,
      phone: order.phone,
      scheduledFor: 'Immediate',
      status: 'Queued',
      body: buildWhatsAppTemplate('order_confirm', state.business, {
        name: order.customerName,
        orderNumber: order.orderNumber,
        itemName: order.itemName,
        variant: order.variant,
        amount: order.totalAmount,
        paymentLink: order.paymentLink,
      }),
      createdAt: nowLabel(),
    };
    setState((prev) => ({ ...prev, queuedMessages: [msg, ...prev.queuedMessages] }));
    toast('Payment link queued', `bKash/Nagad link sent to queue for ${order.orderNumber}.`);
  };

  return (
    <div className="min-h-screen bg-[#0B1220] text-white">
      <Navbar
        activeTab={activeTab}
        onSelect={navigate}
        attentionCount={attentionCount}
        queuedCount={queuedCount}
        onReset={handleReset}
      />

      <main className="pb-14">
        {activeTab === 'landing' && (
          <LandingView
            onNavigate={navigate}
            onFreeDemo={() => {
              toast('Live demo ready', 'Try Test Chat in Agent Setup or book on Website/QR.', 'info');
              navigate('agent');
            }}
          />
        )}

        {activeTab === 'dashboard' && (
          <DashboardView
            business={state.business}
            bookings={state.bookings}
            orders={state.orders}
            pastDues={state.pastDues}
            conversations={state.conversations}
            aiRepliesUsed={state.aiRepliesUsed}
            onNavigate={navigate}
          />
        )}

        {activeTab === 'inbox' && (
          <InboxCrmView
            conversations={state.conversations}
            onToggleMode={handleToggleMode}
            onSendMessage={handleInboxSend}
            onClickActionButton={handleInboxActionButton}
            onUpdateNotes={(id, notes) =>
              setState((prev) => ({
                ...prev,
                conversations: prev.conversations.map((c) => (c.id === id ? { ...c, notes } : c)),
              }))
            }
            onAddTag={(id, tag) =>
              setState((prev) => ({
                ...prev,
                conversations: prev.conversations.map((c) =>
                  c.id === id && !c.tags.includes(tag) ? { ...c, tags: [...c.tags, tag] } : c
                ),
              }))
            }
            onRemoveTag={(id, tag) =>
              setState((prev) => ({
                ...prev,
                conversations: prev.conversations.map((c) =>
                  c.id === id ? { ...c, tags: c.tags.filter((t) => t !== tag) } : c
                ),
              }))
            }
          />
        )}

        {activeTab === 'booking' && (
          <BookingView
            business={state.business}
            services={state.services}
            staff={state.staff}
            bookings={state.bookings}
            pastDues={state.pastDues}
            queuedMessages={state.queuedMessages}
            onCreateQuickBooking={(inp) => Boolean(createBookingInternal(inp))}
            onUpdateStatus={handleUpdateBookingStatus}
            onMarkAdvancePaid={handleMarkAdvancePaid}
            onSendDueReminder={handleSendDueReminder}
            onSendQueued={handleSendQueued}
            onSendAllQueued={handleSendAllQueued}
          />
        )}

        {activeTab === 'orders' && (
          <OrdersView
            orders={state.orders}
            onCreateOrder={(inp) => createOrderInternal({ ...inp, source: 'Manual' })}
            onUpdatePaidStatus={(id: string, paidStatus: PaidStatus) => {
              setState((prev) => ({
                ...prev,
                orders: prev.orders.map((o) => (o.id === id ? { ...o, paidStatus } : o)),
              }));
              toast(`Order payment: ${paidStatus}`);
            }}
            onUpdateOrderStatus={(id: string, orderStatus: OrderStatus) => {
              setState((prev) => ({
                ...prev,
                orders: prev.orders.map((o) => (o.id === id ? { ...o, orderStatus } : o)),
              }));
              toast(`Order status: ${orderStatus}`, undefined, 'info');
            }}
            onSendPaymentLink={handleSendOrderPaymentLink}
          />
        )}

        {activeTab === 'agent' && (
          <AgentSetupView
            business={state.business}
            rules={state.rules}
            services={state.services}
            bookings={state.bookings}
            onUpdateBusiness={(business) => setState((prev) => ({ ...prev, business }))}
            onUpdateRules={(rules) => {
              setState((prev) => ({ ...prev, rules }));
              toast('Escalation rule updated', undefined, 'info');
            }}
            onAddService={(svc: Omit<ServiceItem, 'id' | 'staffIds'>) => {
              setState((prev) => ({
                ...prev,
                services: [
                  ...prev.services,
                  { ...svc, id: genId('svc'), staffIds: [prev.staff[0]?.id || 'st-1'] },
                ],
              }));
              toast('Service added to AI knowledge base', svc.name);
            }}
            onDeleteService={(id) => {
              setState((prev) => ({
                ...prev,
                services: prev.services.filter((s) => s.id !== id),
              }));
              toast('Service removed', undefined, 'warning');
            }}
            onAiReplyUsed={() =>
              setState((prev) => ({ ...prev, aiRepliesUsed: prev.aiRepliesUsed + 1 }))
            }
            onTestBookSlot={(btn) => {
              if (!btn.payload.serviceId || !btn.payload.dateKey || !btn.payload.time) {
                return 'Please pick a valid slot button.';
              }
              const bk = createBookingInternal({
                serviceId: btn.payload.serviceId,
                dateKey: btn.payload.dateKey,
                dateLabel: btn.payload.dateLabel || btn.payload.dateKey,
                time: btn.payload.time,
                customerName: 'Demo Test User',
                phone: '01700-112233',
              });
              if (!bk) {
                return 'Sorry, that slot was just booked! Please choose another open time.';
              }
              return buildWhatsAppTemplate('confirmation', state.business, {
                name: bk.customerName,
                service: bk.serviceName,
                date: bk.dateLabel,
                time: bk.time,
              });
            }}
            onTestConfirmOrder={(btn) => {
              const ord = createOrderInternal({
                customerName: 'Demo Test User',
                phone: '01700-112233',
                itemName: btn.payload.itemName || 'Glow Vitamin C Serum',
                variant: btn.payload.variant || 'Standard',
                qty: 1,
                unitPrice: btn.payload.price || 1250,
                address: btn.payload.address || 'Dhanmondi, Dhaka',
                paymentMethod: 'bKash',
                source: 'WhatsApp AI',
              });
              return buildWhatsAppTemplate('order_confirm', state.business, {
                name: ord.customerName,
                orderNumber: ord.orderNumber,
                itemName: ord.itemName,
                variant: ord.variant,
                amount: ord.totalAmount,
                paymentLink: ord.paymentLink,
              });
            }}
          />
        )}

        {activeTab === 'website' && (
          <WebsiteQrView
            business={state.business}
            services={state.services}
            bookings={state.bookings}
            onPublicBook={(inp) => Boolean(createBookingInternal(inp))}
            onQrOrder={(item: MenuItem, table: string, customerName: string, phone: string) => {
              createOrderInternal({
                customerName,
                phone,
                itemName: item.name,
                variant: `${item.variant} • ${table}`,
                qty: 1,
                unitPrice: item.price,
                address: `QR Menu • ${table}, ${state.business.area}`,
                paymentMethod: 'bKash',
                source: 'QR Menu',
              });
            }}
          />
        )}

        {activeTab === 'reports' && (
          <ReportsView
            bookings={state.bookings}
            orders={state.orders}
            queuedMessages={state.queuedMessages}
            conversations={state.conversations}
            followUpsSent={state.followUpsSent}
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

echo "Building TypeScript check..."
npx tsc --noEmit

echo "Starting Opareex WhatsApp AI Agent on port 5173..."
npm run dev
