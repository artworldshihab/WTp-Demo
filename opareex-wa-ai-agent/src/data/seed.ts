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
