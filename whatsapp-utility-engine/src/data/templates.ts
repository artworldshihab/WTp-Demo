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
