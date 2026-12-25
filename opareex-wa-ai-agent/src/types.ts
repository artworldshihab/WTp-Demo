export type ViewTab =
  | 'landing'
  | 'dashboard'
  | 'inbox'
  | 'booking'
  | 'orders'
  | 'agent'
  | 'website'
  | 'reports'
  | 'auth'
  | 'tasks'
  | 'clients';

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

export interface AuthUser {
  id: string;
  name: string;
  email: string;
  phone: string;
  businessName: string;
  industry: string;
  plan: 'BD' | 'Global';
  createdAt: string;
}

export interface StoredAccount extends AuthUser {
  password: string;
}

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
  dueId?: string;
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

export type TaskPriority = 'High' | 'Normal' | 'Low';
export type TaskStatus = 'To Do' | 'In Progress' | 'Done';
export type TaskCategory = 'Booking' | 'Follow-up' | 'Payment' | 'Order' | 'Team';

export interface WorkTask {
  id: string;
  title: string;
  category: TaskCategory;
  priority: TaskPriority;
  status: TaskStatus;
  assignee: string;
  dueLabel: string;
  createdAt: string;
}

export type LedgerType = 'Income' | 'Expense' | 'Refund';
export type PaymentChannel = 'bKash' | 'Nagad' | 'Cash' | 'Bank';

export interface LedgerEntry {
  id: string;
  date: string;
  type: LedgerType;
  category: string;
  clientName: string;
  amount: number;
  method: PaymentChannel;
  reference: string;
  note?: string;
}

export interface ClientDirectoryRow {
  id: string;
  name: string;
  phone: string;
  source: 'Live' | 'Scale Demo';
  visits: number;
  totalBilled: number;
  totalPaid: number;
  totalDue: number;
  lastSeen: string;
}
