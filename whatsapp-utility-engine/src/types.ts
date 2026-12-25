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
