import { useMemo, useState, type FormEvent } from 'react';
import { Check, Cpu, Eye, EyeOff, Plus, Settings2, Sparkles, Trash2, Wand2 } from 'lucide-react';
import type { AiProviderConfig } from '../data/aiProviders';
import { useLanguage } from '../data/i18n';
import { detectApiFromInput } from '../utils/apiDetector';

interface AiHubSectionProps {
  providers: AiProviderConfig[];
  activeId: string;
  onSelectActive: (id: string) => void;
  onUpdateProvider: (id: string, patch: Partial<AiProviderConfig>) => void;
  onAddCustom: (provider: AiProviderConfig) => void;
  onDeleteCustom: (id: string) => void;
}

export function AiHubSection({
  providers,
  activeId,
  onSelectActive,
  onUpdateProvider,
  onAddCustom,
  onDeleteCustom,
}: AiHubSectionProps) {
  const { t } = useLanguage();
  const [editingId, setEditingId] = useState<string | null>(activeId);
  const [showKey, setShowKey] = useState(false);
  const [showAdd, setShowAdd] = useState(false);

  // Universal Quick Auto-Detect box
  const [smartInput, setSmartInput] = useState('');
  const [detectBanner, setDetectBanner] = useState('');
  const detected = useMemo(() => detectApiFromInput(smartInput), [smartInput]);

  // Manual custom form
  const [cName, setCName] = useState('');
  const [cModel, setCModel] = useState('');
  const [cUrl, setCUrl] = useState('https://api.example.com/v1');
  const [cKey, setCKey] = useState('');
  const [cPrompt, setCPrompt] = useState('Reply politely in the customer language.');

  const editing = providers.find((p) => p.id === editingId) ?? null;

  const handleApplyDetected = () => {
    if (!detected) return;
    const raw = smartInput.trim();
    const isUrl = /^https?:\/\//i.test(raw);
    const existing = providers.find((p) => p.id === detected.providerId);

    if (existing) {
      onUpdateProvider(existing.id, {
        enabled: true,
        apiKey: isUrl ? existing.apiKey : raw,
        baseUrl: isUrl ? detected.baseUrl : existing.baseUrl || detected.baseUrl,
        model: existing.model || detected.model,
      });
      onSelectActive(existing.id);
      setEditingId(existing.id);
    } else {
      onAddCustom({
        id: detected.providerId,
        name: detected.name,
        vendor: detected.vendor,
        model: detected.model,
        availableModels: detected.availableModels,
        baseUrl: detected.baseUrl,
        apiKey: isUrl ? '' : raw,
        enabled: true,
        temperature: 0.4,
        maxTokens: 512,
        systemPrompt: 'Reply in the customer language (Bangla, Banglish, or English). Quote only verified business prices.',
        isCustom: true,
      });
      setEditingId(detected.providerId);
    }

    setDetectBanner(`Activated ${detected.name} (${detected.model}) — Live Test Chat will now use it!`);
    setSmartInput('');
    window.setTimeout(() => setDetectBanner(''), 5000);
  };

  const handleAdd = (e: FormEvent) => {
    e.preventDefault();
    if (!cName.trim() || !cModel.trim()) return;
    const id = `custom-${Date.now().toString(36)}`;
    onAddCustom({
      id,
      name: cName.trim(),
      vendor: 'Custom API',
      model: cModel.trim(),
      availableModels: [cModel.trim()],
      baseUrl: cUrl.trim(),
      apiKey: cKey.trim(),
      enabled: true,
      temperature: 0.4,
      maxTokens: 512,
      systemPrompt: cPrompt.trim(),
      isCustom: true,
    });
    setEditingId(id);
    setCName('');
    setCModel('');
    setCKey('');
    setShowAdd(false);
  };

  return (
    <div className="glass-card glass-card-glow rounded-2xl p-5">
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div>
          <h2 className="flex items-center gap-2 text-base font-extrabold" style={{ color: 'var(--text)' }}>
            <Cpu className="h-4 w-4" style={{ color: 'var(--accent)' }} />
            {t.aiHubTitle}
          </h2>
          <p className="mt-1 text-xs leading-relaxed" style={{ color: 'var(--subtle)' }}>
            {t.aiHubSub}
          </p>
        </div>
        <button
          onClick={() => setShowAdd((v) => !v)}
          className="btn-glass-pro inline-flex items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-bold"
        >
          <Plus className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
          {t.addCustomAi}
        </button>
      </div>

      {/* UNIVERSAL AUTO-DETECT API KEY BAR */}
      <div
        className="mt-4 rounded-2xl border p-4"
        style={{
          borderColor: 'color-mix(in srgb, var(--accent) 42%, transparent)',
          background: 'color-mix(in srgb, var(--accent) 6%, var(--surface))',
        }}
      >
        <div className="flex flex-wrap items-center justify-between gap-2">
          <span className="inline-flex items-center gap-1.5 text-xs font-extrabold" style={{ color: 'var(--accent)' }}>
            <Wand2 className="h-3.5 w-3.5" /> Universal Smart API Auto-Detect
          </span>
          <span className="text-[10px] font-semibold" style={{ color: 'var(--muted)' }}>
            Paste any key or local URL — auto-configures instantly!
          </span>
        </div>

        <div className="mt-2.5 flex flex-col gap-2 sm:flex-row">
          <input
            type="text"
            value={smartInput}
            onChange={(e) => setSmartInput(e.target.value)}
            placeholder="Paste AIza... / sk-proj-... / sk-ant-... / sk-or-v1-... / gsk_... / xai-... / http://localhost:11434"
            className="flex-1 rounded-xl border px-3.5 py-2.5 text-xs outline-none"
          />
          <button
            type="button"
            disabled={!detected}
            onClick={handleApplyDetected}
            className="btn-liquid inline-flex shrink-0 items-center justify-center gap-1.5 rounded-xl px-4 py-2.5 text-xs font-extrabold disabled:opacity-40"
          >
            <Sparkles className="h-3.5 w-3.5" />
            {detected ? `Use ${detected.vendor}` : 'Auto-Detect'}
          </button>
        </div>

        {detected && (
          <div className="animate-fade-in-up mt-2.5 flex flex-wrap items-center justify-between gap-2 rounded-xl border px-3 py-2 text-[11px]" style={{ borderColor: 'var(--accent)', backgroundColor: 'color-mix(in srgb, var(--bg) 55%, transparent)' }}>
            <div style={{ color: 'var(--text)' }}>
              <strong style={{ color: 'var(--accent)' }}>Detected: {detected.name}</strong> • Model:{' '}
              <span className="font-mono">{detected.model}</span>
              <p className="text-[10px]" style={{ color: 'var(--muted)' }}>{detected.note}</p>
            </div>
            <span className="rounded-full px-2 py-0.5 text-[9px] font-extrabold uppercase" style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
              {detected.confidence} match
            </span>
          </div>
        )}

        {detectBanner && (
          <div className="animate-fade-in-up mt-2.5 rounded-xl border px-3 py-2 text-[11px] font-bold" style={{ borderColor: 'var(--accent)', color: 'var(--accent)' }}>
            ✅ {detectBanner}
          </div>
        )}

        <div className="mt-2.5 flex flex-wrap gap-1.5 text-[9.5px] font-mono" style={{ color: 'var(--subtle)' }}>
          {['AIza (Gemini)', 'sk-proj (OpenAI)', 'sk-ant (Claude)', 'sk-or-v1 (OpenRouter)', 'gsk_ (Groq)', 'xai- (Grok)', 'pplx- (Perplexity)', 'hf_ (HuggingFace)', 'localhost (Ollama)'].map((chip) => (
            <span key={chip} className="rounded-md border px-1.5 py-0.5" style={{ borderColor: 'var(--border)' }}>
              {chip}
            </span>
          ))}
        </div>
      </div>

      {showAdd && (
        <form
          onSubmit={handleAdd}
          className="animate-fade-in-up mt-4 grid gap-2.5 rounded-2xl border p-4 sm:grid-cols-2"
          style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}
        >
          <input required value={cName} onChange={(e) => setCName(e.target.value)} placeholder="Provider Name" className="rounded-xl border px-3 py-2 text-xs outline-none" />
          <input required value={cModel} onChange={(e) => setCModel(e.target.value)} placeholder="Model ID" className="rounded-xl border px-3 py-2 text-xs outline-none" />
          <input value={cUrl} onChange={(e) => setCUrl(e.target.value)} placeholder="OpenAI-compatible Base URL" className="rounded-xl border px-3 py-2 text-xs outline-none" />
          <input type="password" value={cKey} onChange={(e) => setCKey(e.target.value)} placeholder="API Key (stored locally)" className="rounded-xl border px-3 py-2 text-xs outline-none" />
          <textarea rows={2} value={cPrompt} onChange={(e) => setCPrompt(e.target.value)} placeholder="Custom system instructions..." className="rounded-xl border px-3 py-2 text-xs outline-none sm:col-span-2" />
          <button type="submit" className="btn-liquid rounded-xl py-2 text-xs font-extrabold sm:col-span-2">
            Save &amp; Add Provider
          </button>
        </form>
      )}

      {/* Provider Grid */}
      <div className="mt-4 grid gap-2.5 sm:grid-cols-2">
        {providers.map((p) => {
          const isActive = p.id === activeId;
          const isEditing = p.id === editingId;
          const hasKey = Boolean(p.apiKey.trim()) || p.id === 'ollama';
          return (
            <div
              key={p.id}
              onClick={() => setEditingId(p.id)}
              className="cursor-pointer rounded-2xl border p-3.5 transition-all duration-250"
              style={{
                borderColor: isActive ? 'var(--accent)' : isEditing ? 'var(--secondary)' : 'var(--border)',
                backgroundColor: isActive ? 'color-mix(in srgb, var(--accent) 11%, var(--surface))' : 'var(--surface)',
                boxShadow: isActive ? '0 0 22px -10px var(--accent)' : undefined,
              }}
            >
              <div className="flex items-start justify-between gap-2">
                <div className="min-w-0">
                  <div className="flex flex-wrap items-center gap-1.5">
                    <span className="truncate text-sm font-bold" style={{ color: 'var(--text)' }}>{p.name}</span>
                    {hasKey && (
                      <span className="rounded-full px-1.5 py-0.5 text-[8.5px] font-extrabold uppercase" style={{ backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' }}>
                        Key Ready
                      </span>
                    )}
                  </div>
                  <p className="mt-0.5 truncate text-[11px]" style={{ color: 'var(--subtle)' }}>{p.model}</p>
                </div>

                <div className="flex items-center gap-1.5">
                  <button
                    type="button"
                    onClick={(e) => { e.stopPropagation(); onSelectActive(p.id); }}
                    className="rounded-lg px-2.5 py-1 text-[10px] font-extrabold"
                    style={isActive ? { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' } : { border: '1px solid var(--border)', color: 'var(--text)' }}
                  >
                    {isActive ? <span className="inline-flex items-center gap-1"><Check className="h-3 w-3" /> {t.activeNow}</span> : t.setActive}
                  </button>
                  {p.isCustom && (
                    <button type="button" onClick={(e) => { e.stopPropagation(); onDeleteCustom(p.id); }} className="rounded-lg p-1 opacity-65 hover:text-rose-500 hover:opacity-100" style={{ color: 'var(--muted)' }}>
                      <Trash2 className="h-3.5 w-3.5" />
                    </button>
                  )}
                </div>
              </div>
            </div>
          );
        })}
      </div>

      {/* Selected Provider Inspector */}
      {editing && (
        <div className="mt-4 space-y-3 rounded-2xl border p-4" style={{ borderColor: 'var(--border)', backgroundColor: 'var(--surface)' }}>
          <div className="flex items-center justify-between gap-2">
            <p className="flex items-center gap-1.5 text-xs font-extrabold" style={{ color: 'var(--text)' }}>
              <Settings2 className="h-3.5 w-3.5" style={{ color: 'var(--accent)' }} />
              Configure: {editing.name}
            </p>
            <button
              type="button"
              onClick={() => onUpdateProvider(editing.id, { enabled: !editing.enabled })}
              className="rounded-full px-2.5 py-0.5 text-[10px] font-extrabold"
              style={editing.enabled ? { backgroundColor: 'var(--accent)', color: 'var(--accent-ink)' } : { border: '1px solid var(--border)', color: 'var(--muted)' }}
            >
              {editing.enabled ? 'Enabled' : 'Disabled'}
            </button>
          </div>
          <div className="grid gap-3 sm:grid-cols-2">
            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              Model ID
              <input list={`models-${editing.id}`} value={editing.model} onChange={(e) => onUpdateProvider(editing.id, { model: e.target.value })} className="mt-1 w-full rounded-xl border px-3 py-2 text-xs outline-none" />
              <datalist id={`models-${editing.id}`}>
                {editing.availableModels.map((m) => <option key={m} value={m} />)}
              </datalist>
            </label>
            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              API Key (auto-detected if pasted above)
              <div className="relative mt-1">
                <input type={showKey ? 'text' : 'password'} value={editing.apiKey} onChange={(e) => onUpdateProvider(editing.id, { apiKey: e.target.value })} placeholder="Paste key..." className="w-full rounded-xl border py-2 pl-3 pr-9 text-xs outline-none" />
                <button type="button" onClick={() => setShowKey((v) => !v)} className="absolute right-2.5 top-1/2 -translate-y-1/2 opacity-70 hover:opacity-100" style={{ color: 'var(--text)' }}>
                  {showKey ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />}
                </button>
              </div>
            </label>
            <label className="text-[11px] font-semibold sm:col-span-2" style={{ color: 'var(--muted)' }}>
              API Endpoint (Base URL)
              <input value={editing.baseUrl} onChange={(e) => onUpdateProvider(editing.id, { baseUrl: e.target.value })} className="mt-1 w-full rounded-xl border px-3 py-2 text-xs outline-none" />
            </label>
            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              Temperature: <strong style={{ color: 'var(--accent)' }}>{editing.temperature.toFixed(2)}</strong>
              <input type="range" min={0} max={1.2} step={0.05} value={editing.temperature} onChange={(e) => onUpdateProvider(editing.id, { temperature: Number(e.target.value) })} className="mt-2 w-full accent-[#C7FF2E]" />
            </label>
            <label className="text-[11px] font-semibold" style={{ color: 'var(--muted)' }}>
              Max Tokens
              <input type="number" min={100} max={4096} step={64} value={editing.maxTokens} onChange={(e) => onUpdateProvider(editing.id, { maxTokens: Number(e.target.value) || 512 })} className="mt-1 w-full rounded-xl border px-3 py-2 text-xs outline-none" />
            </label>
          </div>
          <p className="text-[10px]" style={{ color: 'var(--subtle)' }}>
            Production note: Proxy API keys through a server/Supabase Edge Function so keys stay private.
          </p>
        </div>
      )}
    </div>
  );
}
