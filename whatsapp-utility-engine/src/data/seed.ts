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
