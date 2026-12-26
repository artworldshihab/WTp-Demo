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
import { callLiveAiProvider } from '../utils/apiDetector';
import { genId, nowLabel } from '../data/repository';
import { AiHubSection } from './AiHubSection';
import { loadAiProviders, loadActiveAiId, AI_PROVIDERS_KEY, ACTIVE_AI_ID_KEY, type AiProviderConfig } from '../data/aiProviders';
import { useLanguage } from '../data/i18n';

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
  const { t } = useLanguage();
  const [providers, setProviders] = useState<AiProviderConfig[]>(() => loadAiProviders());
  const [activeAiId, setActiveAiId] = useState<string>(() => loadActiveAiId());
  const activeProvider = providers.find((p) => p.id === activeAiId) ?? providers[0];

  const updateProvider = (id: string, patch: Partial<AiProviderConfig>) => {
    setProviders((prev) => {
      const next = prev.map((p) => (p.id === id ? { ...p, ...patch } : p));
      try { window.localStorage.setItem(AI_PROVIDERS_KEY, JSON.stringify(next)); } catch {}
      return next;
    });
  };
  const selectActiveAi = (id: string) => {
    setActiveAiId(id);
    try { window.localStorage.setItem(ACTIVE_AI_ID_KEY, id); } catch {}
  };
  const addCustomAi = (p: AiProviderConfig) => {
    setProviders((prev) => {
      const next = [...prev, p];
      try { window.localStorage.setItem(AI_PROVIDERS_KEY, JSON.stringify(next)); } catch {}
      return next;
    });
    selectActiveAi(p.id);
  };
  const deleteCustomAi = (id: string) => {
    setProviders((prev) => {
      const next = prev.filter((p) => p.id !== id);
      try { window.localStorage.setItem(AI_PROVIDERS_KEY, JSON.stringify(next)); } catch {}
      return next;
    });
    if (activeAiId === id) selectActiveAi(providers[0]?.id || 'gemini');
  };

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

  const sendTestPrompt = async (text: string, attachmentType?: 'voice' | 'photo') => {
    const clean = text.trim();
    if (!clean) return;
    const customerMsg: ChatMessage = {
      id: genId('tc'),
      sender: 'customer',
      text: clean,
      time: nowLabel(),
      attachmentType,
    };
    setTestMessages((prev) => [...prev, customerMsg]);
    setChatInput('');
    onAiReplyUsed();

    // Try real live AI call if a key or local Ollama endpoint is configured!
    const hasLiveConfig = Boolean(activeProvider?.apiKey.trim()) || activeProvider?.id === 'ollama';
    if (hasLiveConfig && activeProvider) {
      const svcList = services.map((s) => `${s.name}: ৳${s.price} (${s.durationMin}m)`).join(', ');
      const sys = `${activeProvider.systemPrompt} Business: ${business.name}, Address: ${business.address}, Hours: ${business.hours}, bKash: ${business.bkashNumber}. Services: ${svcList}. Never invent prices. Escalate complaints/medical questions to human.`;
      const live = await callLiveAiProvider(activeProvider, sys, clean);
      if (live.text) {
        setTestMessages((prev) => [
          ...prev,
          {
            id: genId('tc-ai'),
            sender: 'ai',
            text: `${live.text}\n\n[Live • ${activeProvider.name} / ${activeProvider.model}]`,
            time: nowLabel(),
          },
        ]);
        return;
      }
    }

    // Smart instant local engine fallback (Bangla / Banglish / English)
    const result = runAIAgent({
      text: clean,
      attachmentType,
      business,
      rules,
      services,
      bookings,
    });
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
    setTestMessages((prev) => [...prev, aiMsg]);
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
        <p className="text-xs font-bold uppercase tracking-widest text-[#C7FF2E]">
          AI Knowledge Base & Guardrails
        </p>
        <h1 className="mt-1 text-2xl font-extrabold text-[#F7F7F1] sm:text-3xl">
          {t.agentHeading}
        </h1>
      </div>

      <div className="mt-6 grid gap-6 lg:grid-cols-12">
        {/* Left Config */}
        <div className="space-y-6 lg:col-span-7">
          <AiHubSection
            providers={providers}
            activeId={activeAiId}
            onSelectActive={selectActiveAi}
            onUpdateProvider={updateProvider}
            onAddCustom={addCustomAi}
            onDeleteCustom={deleteCustomAi}
          />

          {/* Business Info */}
          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-[#F7F7F1]">Business Profile</h2>
            <div className="mt-4 grid gap-3 sm:grid-cols-2">
              <label className="text-xs text-[#6F7780]">
                Business Name
                <input
                  value={business.name}
                  onChange={(e) => onUpdateBusiness({ ...business, name: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-sm text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
                />
              </label>
              <label className="text-xs text-[#6F7780]">
                Working Hours
                <input
                  value={business.hours}
                  onChange={(e) => onUpdateBusiness({ ...business, hours: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-sm text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
                />
              </label>
              <label className="text-xs text-[#6F7780]">
                bKash Number
                <input
                  value={business.bkashNumber}
                  onChange={(e) => onUpdateBusiness({ ...business, bkashNumber: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-sm text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
                />
              </label>
              <label className="text-xs text-[#6F7780]">
                Nagad Number
                <input
                  value={business.nagadNumber}
                  onChange={(e) => onUpdateBusiness({ ...business, nagadNumber: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-sm text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
                />
              </label>
              <label className="text-xs text-[#6F7780] sm:col-span-2">
                Full Address
                <input
                  value={business.address}
                  onChange={(e) => onUpdateBusiness({ ...business, address: e.target.value })}
                  className="mt-1 w-full rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-sm text-[#F7F7F1] outline-none focus:border-[#C7FF2E]"
                />
              </label>
            </div>
          </div>

          {/* Services (Live Knowledge) */}
          <div className="glass-card rounded-2xl p-5">
            <h2 className="text-base font-bold text-[#F7F7F1]">
              Services & Prices (AI answers strictly from this list)
            </h2>
            <div className="mt-3 space-y-2">
              {services.map((s) => (
                <div
                  key={s.id}
                  className="flex items-center justify-between rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.025] px-3.5 py-2 text-xs"
                >
                  <div>
                    <span className="font-bold text-[#F7F7F1]">{s.name}</span>
                    <span className="ml-2 text-[#6F7780]">{s.durationMin} min</span>
                  </div>
                  <div className="flex items-center gap-3">
                    <span className="font-bold text-[#C7FF2E]">{formatBDT(s.price)}</span>
                    {services.length > 1 && (
                      <button
                        onClick={() => onDeleteService(s.id)}
                        className="text-[#6F7780] hover:text-rose-400"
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
                className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none focus:border-[#C7FF2E] sm:col-span-2"
              />
              <input
                type="number"
                value={svcPrice}
                onChange={(e) => setSvcPrice(Number(e.target.value))}
                className="rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.04] px-3 py-2 text-xs text-[#F7F7F1] outline-none"
              />
              <button
                type="submit"
                className="inline-flex items-center justify-center gap-1 rounded-xl bg-[#C7FF2E] px-3 py-2 text-xs font-bold text-[#0A0A0A] hover:bg-[#d6dde3]"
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
            <h2 className="flex items-center gap-2 text-base font-bold text-[#F7F7F1]">
              <ShieldAlert className="h-4 w-4 text-[#C7FF2E]" />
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
                      ? 'border-[#C7FF2E]/40 bg-[#C7FF2E]/12 text-[#F7F7F1]'
                      : 'border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.02] text-[#6F7780]'
                  }`}
                >
                  <span>{label}</span>
                  <span
                    className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                      rules[key] ? 'bg-[#C7FF2E] text-[#0A0A0A]' : 'bg-[#C9D0D6]/12 text-[#6F7780]'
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
            <h2 className="text-base font-bold text-[#F7F7F1]">Welcome Menu Buttons</h2>
            <div className="mt-3 flex flex-wrap gap-2">
              {business.welcomeButtons.map((btn) => (
                <span
                  key={btn}
                  className="rounded-xl border border-[#C7FF2E]/35 bg-[#C7FF2E]/10 px-3 py-1.5 text-xs font-semibold text-[#C7FF2E]"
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
            <div className="flex items-center justify-between border-b border-[#C9D0D6]/14 bg-[#151717] px-4 py-3">
              <div className="flex items-center gap-2">
                <Bot className="h-5 w-5 text-[#C7FF2E]" />
                <div>
                  <p className="text-sm font-bold text-[#F7F7F1]">Live AI Test Chat</p>
                  <p className="text-[10px] text-[#C7FF2E]">{activeProvider?.name} • {activeProvider?.model}</p>
                </div>
              </div>
              <button
                onClick={() => setTestMessages([testMessages[0]])}
                className="rounded-lg bg-[#C9D0D6]/12 px-2 py-1 text-[10px] font-semibold text-[#C9D0D6] hover:bg-white/20"
              >
                Clear
              </button>
            </div>

            <div data-lenis-prevent className="wa-wallpaper flex h-[400px] flex-col gap-2.5 overflow-y-auto p-3.5">
              {testMessages.map((m) => (
                <div
                  key={m.id}
                  className={`max-w-[90%] rounded-2xl px-3 py-2 text-[12.5px] leading-relaxed font-bn ${
                    m.sender === 'customer'
                      ? 'self-end rounded-tr-sm bg-[#1B2410] text-[#F7F7F1]'
                      : 'self-start rounded-tl-sm bg-[#161818] text-[#F7F7F1]'
                  }`}
                >
                  <p className="whitespace-pre-line">{m.text}</p>
                  {m.buttons && (
                    <div className="mt-2 flex flex-wrap gap-1.5">
                      {m.buttons.map((b) => (
                        <button
                          key={b.label}
                          onClick={() => handleTestButton(b)}
                          className="rounded-lg border border-[#C7FF2E]/45 bg-[#C7FF2E]/15 px-2.5 py-1 text-[11px] font-semibold text-[#C9D0D6] hover:bg-[#C7FF2E]/30"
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
            <div className="flex flex-wrap gap-1.5 border-t border-[#C9D0D6]/14 bg-[#121414] px-3 pt-2.5">
              {[
                'Bridal makeover er price koto?',
                'Order Serum',
                'আমার স্কিনে অ্যালার্জি আছে',
                'Complaint: wrong charge',
              ].map((sample) => (
                <button
                  key={sample}
                  onClick={() => sendTestPrompt(sample)}
                  className="rounded-full border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.04] px-2.5 py-1 text-[10px] font-medium text-[#C9D0D6] hover:border-[#C7FF2E]/50 hover:text-[#F7F7F1]"
                >
                  {sample}
                </button>
              ))}
            </div>

            <div className="flex items-center gap-1.5 bg-[#121414] px-3 py-2.5">
              <button
                onClick={() => sendTestPrompt('Voice note: Kalke hair spa slot ache?', 'voice')}
                title="Simulate voice note"
                className="rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.05] p-2 text-[#C7FF2E] hover:bg-[#C9D0D6]/12"
              >
                <Mic className="h-4 w-4" />
              </button>
              <button
                onClick={() => sendTestPrompt('Photo: bKash payment screenshot', 'photo')}
                title="Simulate photo"
                className="rounded-xl border border-[#C9D0D6]/14 bg-[#F7F7F1]/[0.05] p-2 text-[#C7FF2E] hover:bg-[#C9D0D6]/12"
              >
                <Camera className="h-4 w-4" />
              </button>
              <input
                value={chatInput}
                onChange={(e) => setChatInput(e.target.value)}
                onKeyDown={(e) => e.key === 'Enter' && sendTestPrompt(chatInput)}
                placeholder="Ask in Bangla, Banglish or EN..."
                className="flex-1 rounded-xl border border-[#C9D0D6]/20 bg-[#F7F7F1]/[0.05] px-3 py-2 text-xs text-[#F7F7F1] placeholder-[#6F7780] outline-none focus:border-[#C7FF2E]"
              />
              <button
                onClick={() => sendTestPrompt(chatInput)}
                className="rounded-xl bg-[#C7FF2E] p-2 text-[#0A0A0A] hover:bg-[#b5eb1d]"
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
