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
import { useLanguage } from '../data/i18n';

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
  WhatsApp: 'bg-[#C7FF2E]/15 text-[#C7FF2E]',
  Instagram: 'bg-[#C9D0D6]/15 text-[#F7F7F1]',
  Website: 'bg-[#C9D0D6]/15 text-[#C9D0D6]',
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
  const { t } = useLanguage();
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
          <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
            Unified Inbox & CRM
          </p>
          <h1 className="text-2xl font-extrabold text-[#F7F7F1]">{t.inboxHeading}</h1>
        </div>
        <p className="text-xs text-[#6F7780]">
          Switch composer to <strong className="text-[#C7FF2E]">Simulate Customer</strong> to test
          Banglish AI replies, complaints, voice notes or photo handling.
        </p>
      </div>

      <div className="grid gap-4 lg:grid-cols-12">
        {/* Customer List */}
        <div className="glass-card flex flex-col rounded-2xl p-3.5 lg:col-span-3">
          <div className="flex gap-1 rounded-xl bg-[#F7F7F1]/[0.04] p-1 text-xs">
            {(['all', 'ai', 'human'] as const).map((f) => (
              <button
                key={f}
                onClick={() => setFilter(f)}
                className={`flex-1 rounded-lg py-1.5 font-semibold capitalize transition ${
                  filter === f ? 'bg-[#C7FF2E] text-[#0A0A0A]' : 'text-[#6F7780] hover:text-[#F7F7F1]'
                }`}
              >
                {f}
              </button>
            ))}
          </div>

          <div data-lenis-prevent className="mt-3 space-y-2 overflow-y-auto lg:max-h-[580px]">
            {filtered.map((c) => {
              const selected = c.id === active.id;
              return (
                <button
                  key={c.id}
                  onClick={() => setSelectedId(c.id)}
                  className={`w-full rounded-xl border p-3 text-left transition ${
                    selected
                      ? 'border-[#C7FF2E]/70 bg-[#C7FF2E]/12'
                      : 'border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.025] hover:bg-[#F7F7F1]/[0.06]'
                  }`}
                >
                  <div className="flex items-start justify-between gap-2">
                    <p className="truncate text-sm font-bold text-[#F7F7F1]">{c.customerName}</p>
                    <span className="text-[10px] text-[#6F7780]">{c.lastMessageTime}</span>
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
                          ? 'bg-[#C7FF2E]/15 text-[#C7FF2E]'
                          : 'bg-rose-500/20 text-rose-300'
                      }`}
                    >
                      {c.mode === 'ai' ? 'AI On' : 'Human'}
                    </span>
                    <span className="rounded-full bg-[#C9D0D6]/12 px-1.5 py-0.5 text-[10px] text-[#C9D0D6]">
                      {LANG_LABEL[c.language]}
                    </span>
                  </div>
                  <p className="mt-1.5 truncate text-xs text-[#6F7780]">
                    {c.messages[c.messages.length - 1]?.text}
                  </p>
                </button>
              );
            })}
          </div>
        </div>

        {/* Chat Thread */}
        <div className="glass-card flex flex-col overflow-hidden rounded-2xl lg:col-span-6">
          <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[#C9D0D6]/14 px-4 py-3">
            <div>
              <p className="text-sm font-bold text-[#F7F7F1]">{active.customerName}</p>
              <p className="text-xs text-[#6F7780]">
                {active.phone} • {active.channel}
              </p>
            </div>
            <button
              onClick={() => onToggleMode(active.id)}
              className={`inline-flex items-center gap-2 rounded-xl border px-3 py-1.5 text-xs font-bold transition ${
                active.mode === 'ai'
                  ? 'border-[#C7FF2E]/40 bg-[#C7FF2E]/15 text-[#C7FF2E] hover:bg-[#C7FF2E]/25'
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

          <div data-lenis-prevent className="wa-wallpaper flex max-h-[420px] min-h-[340px] flex-1 flex-col gap-3 overflow-y-auto p-4">
            {active.messages.map((m) => {
              const isCustomer = m.sender === 'customer';
              return (
                <div
                  key={m.id}
                  className={`max-w-[88%] rounded-2xl px-3.5 py-2.5 text-[13px] leading-relaxed shadow ${
                    isCustomer
                      ? 'self-end rounded-tr-sm bg-[#1B2410] text-[#F7F7F1]'
                      : m.sender === 'human'
                        ? 'self-start rounded-tl-sm border border-[#C7FF2E]/35 bg-[#1E201D] text-[#F7F7F1]'
                        : 'self-start rounded-tl-sm bg-[#161818] text-[#F7F7F1]'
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
                          className="rounded-lg border border-[#C7FF2E]/45 bg-[#C7FF2E]/15 px-2.5 py-1 text-[11px] font-semibold text-[#C9D0D6] transition hover:bg-[#C7FF2E]/30"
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

          <form onSubmit={handleSubmit} className="border-t border-[#C9D0D6]/14 bg-[#121414] p-3">
            <div className="mb-2 flex flex-wrap items-center justify-between gap-2 text-[11px]">
              <div className="flex gap-1 rounded-lg bg-[#F7F7F1]/[0.05] p-0.5">
                <button
                  type="button"
                  onClick={() => setSendAs('human')}
                  className={`rounded-md px-2.5 py-1 font-semibold ${
                    sendAs === 'human' ? 'bg-[#C7FF2E] text-[#0A0A0A]' : 'text-[#6F7780]'
                  }`}
                >
                  Reply as Team
                </button>
                <button
                  type="button"
                  onClick={() => setSendAs('customer')}
                  className={`rounded-md px-2.5 py-1 font-semibold ${
                    sendAs === 'customer' ? 'bg-[#C7FF2E] text-[#0A0A0A]' : 'text-[#6F7780]'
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
                  className="inline-flex items-center gap-1 rounded-lg border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.04] px-2 py-1 text-[#C9D0D6] hover:text-[#F7F7F1]"
                >
                  <Mic className="h-3 w-3 text-[#C7FF2E]" /> Voice Test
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
                  className="inline-flex items-center gap-1 rounded-lg border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.04] px-2 py-1 text-[#C9D0D6] hover:text-[#F7F7F1]"
                >
                  <Camera className="h-3 w-3 text-[#C7FF2E]" /> Photo Test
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
                className="flex-1 rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-3.5 py-2.5 text-sm text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
              />
              <button
                type="submit"
                className="inline-flex items-center gap-1.5 rounded-xl bg-[#C7FF2E] px-4 py-2.5 text-sm font-bold text-[#0A0A0A] hover:bg-[#b5eb1d]"
              >
                <Send className="h-4 w-4" />
              </button>
            </div>
          </form>
        </div>

        {/* CRM Tags & Notes */}
        <div className="glass-card space-y-5 rounded-2xl p-4 lg:col-span-3">
          <div>
            <p className="text-xs font-bold uppercase tracking-wider text-[#6F7780]">
              Customer Profile
            </p>
            <p className="mt-2 text-lg font-bold text-[#F7F7F1]">{active.customerName}</p>
            <p className="text-xs text-[#6F7780]">{active.phone}</p>
            <p className="mt-1 text-xs text-[#C7FF2E]">
              Auto-detected language: {LANG_LABEL[active.language]}
            </p>
          </div>

          <div>
            <label className="flex items-center gap-1.5 text-xs font-bold uppercase tracking-wider text-[#6F7780]">
              <Tag className="h-3.5 w-3.5" /> Tags
            </label>
            <div className="mt-2 flex flex-wrap gap-1.5">
              {active.tags.map((tag) => (
                <span
                  key={tag}
                  className="inline-flex items-center gap-1 rounded-full border border-[#C7FF2E]/35 bg-[#C7FF2E]/15 px-2.5 py-0.5 text-xs font-semibold text-[#C9D0D6]"
                >
                  {tag}
                  <button
                    onClick={() => onRemoveTag(active.id, tag)}
                    className="hover:text-[#F7F7F1]"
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
                className="flex-1 rounded-lg border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-2.5 py-1.5 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
              />
              <button
                onClick={handleTagAdd}
                className="rounded-lg bg-[#C9D0D6]/12 px-2.5 py-1.5 text-xs font-semibold text-[#F7F7F1] hover:bg-white/20"
              >
                <Plus className="h-3.5 w-3.5" />
              </button>
            </div>
          </div>

          <div>
            <label className="block text-xs font-bold uppercase tracking-wider text-[#6F7780]">
              CRM Notes
            </label>
            <textarea
              rows={5}
              value={active.notes}
              onChange={(e) => onUpdateNotes(active.id, e.target.value)}
              placeholder="Write preferences, follow-up notes, payment details..."
              className="mt-2 w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] p-3 text-xs leading-relaxed text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
            />
          </div>
        </div>
      </div>
    </div>
  );
}
