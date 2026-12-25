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
