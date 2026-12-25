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
