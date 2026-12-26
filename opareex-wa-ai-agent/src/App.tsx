import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import type {
  AppDataSnapshot,
  AuthUser,
  BookingStatus,
  ChatActionButton,
  ClientDirectoryRow,
  DueItem,
  LedgerEntry,
  MenuItem,
  OrderItem,
  OrderStatus,
  PaidStatus,
  QueuedMessage,
  ServiceItem,
  StoredAccount,
  TaskStatus,
  ToastItem,
  ViewTab,
  WorkTask,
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
import { AnimatePresence, motion } from 'motion/react';
import { useRevealOnScroll, useScrollProgress } from './hooks/useSmoothMotion';
import { useMotionStack } from './hooks/useMotionStack';
import { CommandPalette } from './components/KokonutActions';
import { useDeviceMode } from './hooks/useDeviceMode';
import { Sidebar } from './components/Sidebar';
import { CustomCursor } from './components/CustomCursor';
import { LuxuryBackground } from './components/LuxuryBackground';
import { ToastContainer } from './components/ToastContainer';
import { LandingView } from './components/LandingView';
import { DashboardView } from './components/DashboardView';
import { InboxCrmView } from './components/InboxCrmView';
import { BookingView } from './components/BookingView';
import { OrdersView } from './components/OrdersView';
import { AgentSetupView } from './components/AgentSetupView';
import { WebsiteQrView } from './components/WebsiteQrView';
import { ReportsView } from './components/ReportsView';
import { AuthView } from './components/AuthView';
import { WorkManagerView } from './components/WorkManagerView';
import { ClientsHisabView } from './components/ClientsHisabView';
import { ThermalPrinterModal } from './components/ThermalPrinterModal';
import { formatBstNow, type ThermalReceiptData } from './utils/receiptCanvas';

const AUTH_USER_KEY = 'opareex_auth_user_v1';
const AUTH_ACCOUNTS_KEY = 'opareex_auth_accounts_v1';
const TASKS_KEY = 'opareex_tasks_v1';
const LEDGER_KEY = 'opareex_ledger_v2';

const SEED_LEDGER: LedgerEntry[] = [
  { id: 'lg-1', date: 'Today, 09:15 AM', type: 'Income', category: 'Bridal Advance (bk-1)', clientName: 'Nusrat Jahan', amount: 2500, method: 'bKash', reference: 'BK-9182' },
  { id: 'lg-2', date: 'Yesterday, 09:42 PM', type: 'Income', category: 'Party Makeup Adv (bk-2)', clientName: 'Farhana Akter', amount: 1000, method: 'bKash', reference: 'BK-9140' },
  { id: 'lg-3', date: 'Yesterday, 04:15 PM', type: 'Income', category: 'Facial Advance (bk-4)', clientName: 'Samia Rahman', amount: 700, method: 'Nagad', reference: 'NG-4382' },
  { id: 'lg-4', date: '2 days ago', type: 'Income', category: 'Bridal Advance (bk-6)', clientName: 'Raisa Karim', amount: 2500, method: 'bKash', reference: 'BK-9015' },
  { id: 'lg-5', date: 'Yesterday, 07:50 PM', type: 'Income', category: 'Hair Spa Advance (bk-7)', clientName: 'Sabrina Haque', amount: 500, method: 'bKash', reference: 'BK-9118' },
  { id: 'lg-6', date: 'Today, 10:20 AM', type: 'Income', category: 'Order #1041 Advance', clientName: 'Anika Hossain', amount: 400, method: 'bKash', reference: 'BK-9204' },
  { id: 'lg-7', date: 'Today, 11:05 AM', type: 'Income', category: 'QR Order #1042 Paid', clientName: 'Tahmidul Islam', amount: 840, method: 'Nagad', reference: 'NG-4410' },
  { id: 'lg-8', date: 'Today, 12:00 PM', type: 'Expense', category: 'Studio Supplies', clientName: 'Dhanmondi Mart', amount: 950, method: 'Cash', reference: 'EXP-108', note: 'Hair mask refill' },
];

const SEED_TASKS: WorkTask[] = [
  {
    id: 'tk-1',
    title: 'Reply to Sadia Afrin skin allergy question',
    category: 'Follow-up',
    priority: 'High',
    status: 'To Do',
    assignee: 'Dr. Tania Karim',
    dueLabel: 'Today',
    createdAt: '09:30 AM',
  },
  {
    id: 'tk-2',
    title: 'Collect ৳3,500 bridal balance from Mehzabin',
    category: 'Payment',
    priority: 'High',
    status: 'In Progress',
    assignee: 'Owner',
    dueLabel: 'Today',
    createdAt: '10:00 AM',
  },
  {
    id: 'tk-3',
    title: 'Confirm tomorrow 11 AM bridal makeup prep kit',
    category: 'Booking',
    priority: 'Normal',
    status: 'To Do',
    assignee: 'Naila Ferdous',
    dueLabel: 'Tomorrow',
    createdAt: '11:15 AM',
  },
  {
    id: 'tk-4',
    title: 'Dispatch Order #1041 Vitamin C Serum to Banani',
    category: 'Order',
    priority: 'Normal',
    status: 'Done',
    assignee: 'Owner',
    dueLabel: 'Today',
    createdAt: '08:45 AM',
  },
];

function loadJSON<T>(key: string, fallback: T): T {
  try {
    const raw = window.localStorage.getItem(key);
    return raw ? (JSON.parse(raw) as T) : fallback;
  } catch {
    return fallback;
  }
}

export function App() {
  const [state, setState] = useState<AppDataSnapshot>(() => loadSnapshot());
  const [activeTab, setActiveTab] = useState<ViewTab>('landing');
  const [sidebarCollapsed, setSidebarCollapsed] = useState(false);
  const [cmdOpen, setCmdOpen] = useState(false);
  const [toasts, setToasts] = useState<ToastItem[]>([]);
  const [activeReceipt, setActiveReceipt] = useState<ThermalReceiptData | null>(null);
  const [authUser, setAuthUser] = useState<AuthUser | null>(() => loadJSON(AUTH_USER_KEY, null));
  const [accounts, setAccounts] = useState<StoredAccount[]>(() => loadJSON(AUTH_ACCOUNTS_KEY, []));
  const [tasks, setTasks] = useState<WorkTask[]>(() => loadJSON(TASKS_KEY, SEED_TASKS));
  const [ledger, setLedger] = useState<LedgerEntry[]>(() => loadJSON(LEDGER_KEY, SEED_LEDGER));
  const progressRef = useRef<HTMLDivElement>(null);

  useDeviceMode();
  useScrollProgress(progressRef, activeTab);
  useRevealOnScroll(activeTab);
  useMotionStack(activeTab);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k') {
        e.preventDefault();
        setCmdOpen((v) => !v);
      } else if (e.key === 'Escape') {
        setCmdOpen(false);
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, []);

  useEffect(() => saveSnapshot(state), [state]);
  useEffect(() => {
    try {
      if (authUser) window.localStorage.setItem(AUTH_USER_KEY, JSON.stringify(authUser));
      else window.localStorage.removeItem(AUTH_USER_KEY);
    } catch { /* ignore */ }
  }, [authUser]);
  useEffect(() => {
    try { window.localStorage.setItem(AUTH_ACCOUNTS_KEY, JSON.stringify(accounts)); } catch { /* ignore */ }
  }, [accounts]);
  useEffect(() => {
    try { window.localStorage.setItem(TASKS_KEY, JSON.stringify(tasks)); } catch { /* ignore */ }
  }, [tasks]);
  useEffect(() => {
    try { window.localStorage.setItem(LEDGER_KEY, JSON.stringify(ledger)); } catch { /* ignore */ }
  }, [ledger]);

  const dismissToast = useCallback((id: string) => {
    setToasts((prev) => prev.filter((t) => t.id !== id));
  }, []);

  const toast = useCallback(
    (title: string, description?: string, variant: ToastItem['variant'] = 'success') => {
      const id = genId('toast');
      setToasts((prev) => [...prev.slice(-3), { id, title, description, variant }]);
      window.setTimeout(() => setToasts((prev) => prev.filter((t) => t.id !== id)), 4000);
    },
    []
  );

  const navigate = (tab: ViewTab) => {
    setActiveTab(tab);
    window.scrollTo(0, 0);
  };

  const attentionCount = useMemo(
    () => state.conversations.filter((c) => c.needsAttention || c.mode === 'human').length,
    [state.conversations]
  );
  const queuedCount = useMemo(
    () => state.queuedMessages.filter((m) => m.status === 'Queued').length,
    [state.queuedMessages]
  );
  const pendingTasksCount = useMemo(
    () => tasks.filter((t) => t.status !== 'Done').length,
    [tasks]
  );

  const openBookingReceipt = (b: AppDataSnapshot['bookings'][number]) => {
    const due = Math.max(0, b.price - (b.advancePaid ? b.advanceAmount : 0));
    setActiveReceipt({
      bannerTitle: 'OFFICIAL BOOKING MANIFEST',
      merchantId: 'OPX-BD-2026 // ST-01',
      trackingId: `OPX-BK-${b.id.slice(-4).toUpperCase()}`,
      businessName: state.business.name,
      businessTagline: state.business.tagline,
      businessContact: `${state.business.area} · bKash ${state.business.bkashNumber}`,
      issuedAt: formatBstNow(),
      lines: [
        { no: '01', label: b.serviceName, value: formatBDT(b.price) },
        { no: '02', label: `Staff: ${b.staffName}`, value: `${b.durationMin}m` },
      ],
      totalLabel: 'ADVANCE / DUE',
      totalValue: `${b.advancePaid ? formatBDT(b.advanceAmount) : '৳0'} / ${formatBDT(due)}`,
      metaRows: [
        { label: 'APPOINTMENT', value: `${b.dateLabel} · ${b.time}` },
        { label: 'STATUS', value: b.status.toUpperCase() },
        { label: 'PAYMENT', value: b.advancePaid ? 'ADVANCE PAID' : 'PENDING ADVANCE' },
      ],
      clientName: b.customerName,
      clientPhone: b.phone,
      clientAddress: state.business.address,
      note: 'Appointment drafted & locked via Opareex WhatsApp AI.',
      stampText: b.advancePaid ? 'VERIFIED // PAID' : 'VERIFIED // READY',
    });
  };

  const openOrderReceipt = (o: OrderItem) => {
    setActiveReceipt({
      bannerTitle: 'OFFICIAL DISPATCH MANIFEST',
      merchantId: 'OPX-BD-2026 // ST-01',
      trackingId: `OPX-2026-${o.orderNumber.replace('#', '')}`,
      businessName: state.business.name,
      businessTagline: state.business.tagline,
      businessContact: `${state.business.area} · ${o.paymentMethod} ${state.business.bkashNumber}`,
      issuedAt: formatBstNow(),
      lines: [
        { no: '01', label: `${o.qty}x ${o.itemName}`, value: formatBDT(o.totalAmount) },
        { no: '02', label: `Variant: ${o.variant}`, value: o.source.toUpperCase() },
      ],
      totalLabel: 'TOTAL AMOUNT',
      totalValue: formatBDT(o.totalAmount),
      metaRows: [
        { label: 'PAYMENT LINK', value: o.paidStatus.toUpperCase() },
        { label: 'METHOD', value: o.paymentMethod.toUpperCase() },
        { label: 'ORDER STAT', value: o.orderStatus.toUpperCase() },
      ],
      clientName: o.customerName,
      clientPhone: o.phone,
      clientAddress: o.address,
      note: `Order confirmed via ${o.source}. Track with ID ${o.orderNumber}.`,
      stampText: o.paidStatus === 'Paid' ? 'VERIFIED // PAID' : 'VERIFIED // READY',
    });
  };

  const openSamplePrinter = () => {
    const latestOrder = state.orders[0];
    if (latestOrder) return openOrderReceipt(latestOrder);
    if (state.bookings[0]) return openBookingReceipt(state.bookings[0]);
    setActiveReceipt({
      bannerTitle: 'OFFICIAL DISPATCH MANIFEST',
      merchantId: 'OPX-BD-2026 // ST-01',
      trackingId: 'OPX-2026-2863',
      businessName: state.business.name,
      businessTagline: state.business.tagline,
      businessContact: `${state.business.area} · OPAREEX`,
      issuedAt: formatBstNow(),
      lines: [{ no: '01', label: 'Awaiting selection...', value: '--' }],
      metaRows: [
        { label: 'PLATFORMS', value: 'WHATSAPP · IG · WEB' },
        { label: 'TIMELINE', value: 'FLEXIBLE' },
        { label: 'STATUS', value: 'READY' },
      ],
      clientName: authUser?.name || '-',
      clientPhone: authUser?.phone || '-',
      clientAddress: state.business.area,
      note: 'Project scope drafted via Opareex Studio.',
      stampText: 'VERIFIED // READY',
    });
  };

  const handleReset = () => {
    setState(resetSnapshot());
    setTasks(SEED_TASKS);
    try { window.localStorage.removeItem('opareex_ledger_v1'); } catch {}
    setLedger(SEED_LEDGER);
    toast('Demo reset', 'Restored fresh demo bookings, orders & tasks.', 'info');
  };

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
    const staffMember = state.staff.find((st) => svc.staffIds.includes(st.id)) ?? state.staff[0];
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
    toast(`Booked for ${input.customerName}`, `${svc.name} • ${input.dateLabel} ${input.time}.`);
    return booking;
  };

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

  const handleUpdateBookingStatus = (id: string, status: BookingStatus) => {
    const target = state.bookings.find((b) => b.id === id);
    if (!target) return;
    setState((prev) => {
      const nextBookings = prev.bookings.map((b) => (b.id === id ? { ...b, status } : b));
      let nextQueue = prev.queuedMessages;
      if (status === 'Done' && !prev.queuedMessages.some((m) => m.bookingId === id && m.type === 'review_request')) {
        nextQueue = [
          {
            id: genId('q'),
            bookingId: id,
            type: 'review_request',
            customerName: target.customerName,
            phone: target.phone,
            scheduledFor: 'Post-service (Ready)',
            status: 'Queued',
            body: buildWhatsAppTemplate('review_request', prev.business, { name: target.customerName }),
            createdAt: nowLabel(),
          },
          ...prev.queuedMessages,
        ];
      }
      return { ...prev, bookings: nextBookings, queuedMessages: nextQueue };
    });
    toast(`Booking ${status}`, target.customerName, status === 'Done' ? 'info' : 'success');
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
      body: buildWhatsAppTemplate('due_reminder', state.business, { name: due.customerName, amount: due.amount }),
      createdAt: nowLabel(),
    };
    setState((prev) => ({
      ...prev,
      queuedMessages: [msg, ...prev.queuedMessages],
      pastDues: prev.pastDues.map((d) => (d.id === due.id ? { ...d, lastRemindedAt: 'Just now' } : d)),
      followUpsSent: prev.followUpsSent + 1,
    }));
    toast('Due reminder queued', `${formatBDT(due.amount)} bKash reminder ready.`, 'warning');
  };

  const handleSendQueued = async (id: string) => {
    const target = state.queuedMessages.find((m) => m.id === id);
    if (!target || target.status === 'Sent') return;
    await dispatchWhatsAppMessageMock({ to: target.phone, body: target.body, templateType: target.type });
    setState((prev) => ({
      ...prev,
      queuedMessages: prev.queuedMessages.map((m) => (m.id === id ? { ...m, status: 'Sent', sentAt: nowLabel() } : m)),
    }));
    toast('Sent (Mock Meta API)', `Delivered to ${target.customerName}.`);
  };

  const handleInboxSend = (convId: string, text: string, asSender: 'customer' | 'human', attachmentType?: 'voice' | 'photo') => {
    const conv = state.conversations.find((c) => c.id === convId);
    if (!conv) return;
    const newMsg = {
      id: genId('cm'),
      sender: asSender,
      text,
      time: nowLabel(),
      attachmentType,
      attachmentLabel: attachmentType === 'voice' ? 'Voice note' : attachmentType === 'photo' ? 'Photo' : undefined,
    };
    if (asSender === 'human') {
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId ? { ...c, mode: 'human', needsAttention: false, lastMessageTime: 'Just now', messages: [...c.messages, newMsg] } : c
        ),
      }));
      toast('Team reply sent (Mock)');
      return;
    }
    if (conv.mode === 'ai') {
      const res = runAIAgent({ text, attachmentType, business: state.business, rules: state.rules, services: state.services, bookings: state.bookings });
      const aiMsg = { id: genId('cm-ai'), sender: 'ai' as const, text: res.reply, time: nowLabel(), language: res.language, buttons: res.buttons };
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
      if (res.escalate) toast('Human handoff triggered!', res.handoffSummary, 'warning');
    } else {
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId ? { ...c, needsAttention: true, lastMessageTime: 'Just now', messages: [...c.messages, newMsg] } : c
        ),
      }));
      toast('New customer message', 'AI is paused (Human Mode).', 'info');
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
        const confirmText = buildWhatsAppTemplate('confirmation', state.business, { name: conv.customerName, service: bk.serviceName, date: bk.dateLabel, time: bk.time });
        setState((prev) => ({
          ...prev,
          conversations: prev.conversations.map((c) =>
            c.id === convId
              ? { ...c, messages: [...c.messages, { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() }, { id: genId('cm-ai'), sender: 'ai', text: confirmText, time: nowLabel() }] }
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
      const text = buildWhatsAppTemplate('order_confirm', state.business, { name: conv.customerName, orderNumber: ord.orderNumber, itemName: ord.itemName, variant: ord.variant, amount: ord.totalAmount, paymentLink: ord.paymentLink });
      setState((prev) => ({
        ...prev,
        conversations: prev.conversations.map((c) =>
          c.id === convId
            ? { ...c, messages: [...c.messages, { id: genId('cm'), sender: 'customer', text: btn.label, time: nowLabel() }, { id: genId('cm-ai'), sender: 'ai', text, time: nowLabel() }] }
            : c
        ),
      }));
      return;
    }
    handleInboxSend(convId, btn.payload.text || btn.label, 'customer');
  };

  return (
    <div className="relative min-h-[100dvh]" style={{ color: 'var(--text)' }}>
      <div ref={progressRef} className="scroll-progress-bar" />
      <CustomCursor />
      <LuxuryBackground />

      {/* App Shell: Left Sidebar + Right Scrollable Workspace */}
      <div className="relative z-10 flex min-h-[100dvh] flex-col lg:flex-row">
        <Sidebar
          activeTab={activeTab}
          onSelect={navigate}
          attentionCount={attentionCount}
          queuedCount={queuedCount}
          pendingTasksCount={pendingTasksCount}
          collapsed={sidebarCollapsed}
          onToggleCollapse={() => setSidebarCollapsed((c) => !c)}
          onReset={handleReset}
          onOpenPrinter={openSamplePrinter}
          authUser={authUser}
          onLogout={() => {
            setAuthUser(null);
            toast('Signed out', 'Back in guest demo mode.', 'info');
            navigate('landing');
          }}
        />

        <div className="min-w-0 flex-1">
          <main className="pb-28 lg:pb-14">
            <AnimatePresence mode="wait">
              <motion.div
                key={activeTab}
                initial={{ opacity: 0, y: 18, scale: 0.986 }}
                animate={{ opacity: 1, y: 0, scale: 1 }}
                exit={{ opacity: 0, y: -12, scale: 1.006 }}
                transition={{ duration: 0.34, ease: [0.16, 1, 0.3, 1] }}
                className="gpu-layer"
              >
            {activeTab === 'landing' && (
              <LandingView
                onNavigate={navigate}
                onFreeDemo={() => {
                  toast('Live demo ready', 'Try AI Setup or open Tasks / Work board.', 'info');
                  navigate('agent');
                }}
              />
            )}

            {activeTab === 'clients' && (
              <ClientsHisabView
                bookings={state.bookings}
                orders={state.orders}
                pastDues={state.pastDues}
                ledger={ledger}
                onAddLedger={(inp) => {
                  setLedger((prev) => [{ ...inp, id: genId('lg'), date: nowLabel() }, ...prev]);
                  toast(`${inp.type} recorded in Hisab`, `${formatBDT(inp.amount)} • ${inp.clientName}`);
                }}
                onDeleteLedger={(id) => {
                  setLedger((prev) => prev.filter((l) => l.id !== id));
                  toast('Ledger entry removed', undefined, 'warning');
                }}
                onPrintClient={(c: ClientDirectoryRow) => {
                  setActiveReceipt({
                    bannerTitle: 'CLIENT HISAB STATEMENT',
                    merchantId: 'OPX-BD-2026 // ST-01',
                    trackingId: `OPX-HISAB-${c.phone.slice(-4)}`,
                    businessName: state.business.name,
                    businessTagline: state.business.tagline,
                    businessContact: `${state.business.area} · bKash ${state.business.bkashNumber}`,
                    issuedAt: formatBstNow(),
                    lines: [
                      { no: '01', label: `Total Visits: ${c.visits}`, value: formatBDT(c.totalBilled) },
                      { no: '02', label: 'Total Paid / Advance', value: formatBDT(c.totalPaid) },
                    ],
                    totalLabel: 'DUE BALANCE',
                    totalValue: formatBDT(c.totalDue),
                    metaRows: [
                      { label: 'TOTAL BILLED', value: formatBDT(c.totalBilled) },
                      { label: 'TOTAL PAID', value: formatBDT(c.totalPaid) },
                      { label: 'STATUS', value: c.totalDue === 0 ? 'CLEARED' : 'DUE PENDING' },
                    ],
                    clientName: c.name,
                    clientPhone: c.phone,
                    clientAddress: state.business.area,
                    note: 'Complete statement verified via Opareex Hisab Engine.',
                    stampText: c.totalDue === 0 ? 'VERIFIED // PAID' : 'VERIFIED // DUE',
                  });
                }}
                onNotify={(title, desc) => toast(title, desc)}
              />
            )}

            {activeTab === 'tasks' && (
              <WorkManagerView
                tasks={tasks}
                staff={state.staff}
                pastDues={state.pastDues}
                attentionCount={attentionCount}
                queuedCount={queuedCount}
                onAddTask={(inp) => {
                  setTasks((prev) => [{ ...inp, id: genId('tk'), status: 'To Do', createdAt: nowLabel() }, ...prev]);
                  toast('Task added', inp.title);
                }}
                onSetStatus={(id: string, status: TaskStatus) => {
                  setTasks((prev) => prev.map((t) => (t.id === id ? { ...t, status } : t)));
                  toast(`Task moved to ${status}`, undefined, 'info');
                }}
                onDeleteTask={(id: string) => {
                  setTasks((prev) => prev.filter((t) => t.id !== id));
                  toast('Task removed', undefined, 'warning');
                }}
                onNavigate={navigate}
              />
            )}

            {activeTab === 'auth' && (
              <AuthView
                existingAccounts={accounts}
                onLoginSuccess={(user) => {
                  setAuthUser(user);
                  toast(`Welcome back, ${user.name}!`, `Signed into ${user.businessName}.`);
                  navigate('dashboard');
                }}
                onRegisterSuccess={(account) => {
                  const { password: _, ...safeUser } = account;
                  setAccounts((prev) => [account, ...prev]);
                  setAuthUser(safeUser);
                  setState((prev) => ({ ...prev, business: { ...prev.business, name: account.businessName, industry: account.industry } }));
                  toast('Workspace created!', `${account.businessName} is ready.`);
                  navigate('dashboard');
                }}
                onForgotPassword={() => toast('Demo mode', 'Use 1-Click Demo Login or Register.', 'info')}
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
                onToggleMode={(id) => {
                  setState((prev) => ({
                    ...prev,
                    conversations: prev.conversations.map((c) =>
                      c.id === id ? { ...c, mode: c.mode === 'ai' ? 'human' : 'ai', needsAttention: c.mode === 'ai' ? c.needsAttention : false } : c
                    ),
                  }));
                  toast('Chat mode toggled', undefined, 'info');
                }}
                onSendMessage={handleInboxSend}
                onClickActionButton={handleInboxActionButton}
                onUpdateNotes={(id, notes) =>
                  setState((prev) => ({ ...prev, conversations: prev.conversations.map((c) => (c.id === id ? { ...c, notes } : c)) }))
                }
                onAddTag={(id, tag) =>
                  setState((prev) => ({
                    ...prev,
                    conversations: prev.conversations.map((c) => (c.id === id && !c.tags.includes(tag) ? { ...c, tags: [...c.tags, tag] } : c)),
                  }))
                }
                onRemoveTag={(id, tag) =>
                  setState((prev) => ({
                    ...prev,
                    conversations: prev.conversations.map((c) => (c.id === id ? { ...c, tags: c.tags.filter((t) => t !== tag) } : c)),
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
                onMarkAdvancePaid={(id) => {
                  setState((prev) => ({
                    ...prev,
                    bookings: prev.bookings.map((b) => (b.id === id ? { ...b, advancePaid: true, status: b.status === 'Pending' ? 'Confirmed' : b.status } : b)),
                  }));
                  const bk = state.bookings.find((x) => x.id === id);
                  if (bk && !bk.advancePaid) {
                    setLedger((prev) => [{ id: genId('lg'), date: nowLabel(), type: 'Income', category: 'Booking Advance', clientName: bk.customerName, amount: bk.advanceAmount, method: 'bKash', reference: `BK-${bk.id.slice(-4).toUpperCase()}` }, ...prev]);
                  }
                  toast('Advance paid & logged in Hisab');
                }}
                onSendDueReminder={handleSendDueReminder}
                onSettleDue={(due) => {
                  setState((prev) => ({ ...prev, pastDues: prev.pastDues.filter((d) => d.id !== due.id) }));
                  setLedger((prev) => [{ id: genId('lg'), date: nowLabel(), type: 'Income', category: 'Due Recovered', clientName: due.customerName, amount: due.amount, method: 'bKash', reference: `DUE-${due.id.slice(-4).toUpperCase()}` }, ...prev]);
                  toast('Due settled & added to Hisab!', `${formatBDT(due.amount)} from ${due.customerName}`);
                }}
                onSendQueued={handleSendQueued}
                onPrintBooking={openBookingReceipt}
                onSendAllQueued={() => {
                  const count = state.queuedMessages.filter((m) => m.status === 'Queued').length;
                  if (!count) return;
                  setState((prev) => ({
                    ...prev,
                    queuedMessages: prev.queuedMessages.map((m) => (m.status === 'Queued' ? { ...m, status: 'Sent', sentAt: nowLabel() } : m)),
                  }));
                  toast(`${count} messages sent (Mock)`);
                }}
              />
            )}

            {activeTab === 'orders' && (
              <OrdersView
                orders={state.orders}
                onCreateOrder={(inp) => createOrderInternal({ ...inp, source: 'Manual' })}
                onUpdatePaidStatus={(id: string, paidStatus: PaidStatus) => {
                  const ord = state.orders.find((o) => o.id === id);
                  if (ord && ord.paidStatus !== paidStatus) {
                    const prevPaid = ord.paidStatus === 'Paid' ? ord.totalAmount : ord.paidStatus === 'Advance Paid' ? ord.advanceAmount : 0;
                    const nextPaid = paidStatus === 'Paid' ? ord.totalAmount : paidStatus === 'Advance Paid' ? ord.advanceAmount : 0;
                    const delta = nextPaid - prevPaid;
                    if (delta > 0) {
                      setLedger((prev) => [{
                        id: genId('lg'),
                        date: nowLabel(),
                        type: 'Income',
                        category: `Order ${ord.orderNumber} (${paidStatus})`,
                        clientName: ord.customerName,
                        amount: delta,
                        method: ord.paymentMethod,
                        reference: `ORD-${ord.orderNumber.replace('#', '')}`,
                      }, ...prev]);
                    } else if (delta < 0) {
                      setLedger((prev) => [{
                        id: genId('lg'),
                        date: nowLabel(),
                        type: 'Refund',
                        category: `Order ${ord.orderNumber} Adjustment`,
                        clientName: ord.customerName,
                        amount: Math.abs(delta),
                        method: ord.paymentMethod,
                        reference: `REF-${ord.orderNumber.replace('#', '')}`,
                      }, ...prev]);
                    }
                  }
                  setState((prev) => ({ ...prev, orders: prev.orders.map((o) => (o.id === id ? { ...o, paidStatus } : o)) }));
                  toast(`Order payment: ${paidStatus}`, 'Synced to Cashbook / Hisab automatically.');
                }}
                onUpdateOrderStatus={(id: string, orderStatus: OrderStatus) => {
                  setState((prev) => ({ ...prev, orders: prev.orders.map((o) => (o.id === id ? { ...o, orderStatus } : o)) }));
                  toast(`Order status: ${orderStatus}`, undefined, 'info');
                }}
                onPrintOrder={openOrderReceipt}
                onSendPaymentLink={(order) => {
                  setState((prev) => ({
                    ...prev,
                    queuedMessages: [
                      {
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
                      },
                      ...prev.queuedMessages,
                    ],
                  }));
                  toast('Payment link queued', order.orderNumber);
                }}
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
                  setState((prev) => ({ ...prev, services: [...prev.services, { ...svc, id: genId('svc'), staffIds: [prev.staff[0]?.id || 'st-1'] }] }));
                  toast('Service added', svc.name);
                }}
                onDeleteService={(id) => {
                  setState((prev) => ({ ...prev, services: prev.services.filter((s) => s.id !== id) }));
                  toast('Service removed', undefined, 'warning');
                }}
                onAiReplyUsed={() => setState((prev) => ({ ...prev, aiRepliesUsed: prev.aiRepliesUsed + 1 }))}
                onTestBookSlot={(btn) => {
                  if (!btn.payload.serviceId || !btn.payload.dateKey || !btn.payload.time) return 'Please pick a valid slot.';
                  const bk = createBookingInternal({ serviceId: btn.payload.serviceId, dateKey: btn.payload.dateKey, dateLabel: btn.payload.dateLabel || btn.payload.dateKey, time: btn.payload.time, customerName: authUser?.name || 'Demo Test User', phone: authUser?.phone || '01700-112233' });
                  if (!bk) return 'Slot already booked! Pick another time.';
                  return buildWhatsAppTemplate('confirmation', state.business, { name: bk.customerName, service: bk.serviceName, date: bk.dateLabel, time: bk.time });
                }}
                onTestConfirmOrder={(btn) => {
                  const ord = createOrderInternal({ customerName: authUser?.name || 'Demo Test User', phone: authUser?.phone || '01700-112233', itemName: btn.payload.itemName || 'Glow Vitamin C Serum', variant: btn.payload.variant || 'Standard', qty: 1, unitPrice: btn.payload.price || 1250, address: btn.payload.address || 'Dhanmondi, Dhaka', paymentMethod: 'bKash', source: 'WhatsApp AI' });
                  return buildWhatsAppTemplate('order_confirm', state.business, { name: ord.customerName, orderNumber: ord.orderNumber, itemName: ord.itemName, variant: ord.variant, amount: ord.totalAmount, paymentLink: ord.paymentLink });
                }}
              />
            )}

            {activeTab === 'website' && (
              <WebsiteQrView
                business={state.business}
                services={state.services}
                bookings={state.bookings}
                onPublicBook={(inp) => Boolean(createBookingInternal(inp))}
                onQrOrder={(item: MenuItem, table: string, customerName: string, phone: string) =>
                  createOrderInternal({ customerName, phone, itemName: item.name, variant: `${item.variant} • ${table}`, qty: 1, unitPrice: item.price, address: `QR Menu • ${table}, ${state.business.area}`, paymentMethod: 'bKash', source: 'QR Menu' })
                }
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
              </motion.div>
            </AnimatePresence>
          </main>
        </div>
      </div>

      <CommandPalette
        open={cmdOpen}
        onClose={() => setCmdOpen(false)}
        onNavigate={navigate}
        onOpenPrinter={openSamplePrinter}
      />
      <ToastContainer toasts={toasts} onDismiss={dismissToast} />
      {activeReceipt && (
        <ThermalPrinterModal
          receipt={activeReceipt}
          onClose={() => setActiveReceipt(null)}
          onDownloaded={(id) => toast('Receipt torn & downloaded!', `${id}-receipt.png saved to Downloads.`)}
        />
      )}
    </div>
  );
}

export default App;
