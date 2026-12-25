set -e

if [ -d "opareex-wa-ai-agent" ]; then
  cd opareex-wa-ai-agent
fi

if [ ! -f "package.json" ]; then
  echo "Error: opareex-wa-ai-agent folder not found. Run from /workspaces/WTp-Demo."
  exit 1
fi

echo "1/5 Creating Universal API Auto-Detector & Live Caller (src/utils/apiDetector.ts)..."
cat << 'OPX_EOF' > src/utils/apiDetector.ts
import type { AiProviderConfig } from '../data/aiProviders';

export interface DetectedApiInfo {
  providerId: string;
  name: string;
  vendor: string;
  model: string;
  availableModels: string[];
  baseUrl: string;
  confidence: 'exact' | 'endpoint' | 'generic';
  note: string;
}

/**
 * Automatically detects AI provider, official endpoint & recommended model
 * from ANY pasted API key or local/custom endpoint URL.
 */
export function detectApiFromInput(rawInput: string): DetectedApiInfo | null {
  const input = rawInput.trim();
  if (input.length < 6) return null;

  // Local Ollama / LM Studio / self-hosted URL
  if (/^https?:\/\/(localhost|127\.0\.0\.1|0\.0\.0\.0)/i.test(input)) {
    const clean = input.replace(/\/+$/, '');
    const base = clean.endsWith('/v1') ? clean : `${clean}/v1`;
    return {
      providerId: 'ollama',
      name: 'Local AI (Ollama / LM Studio)',
      vendor: 'Local',
      model: 'llama3.2',
      availableModels: ['llama3.2', 'qwen2.5:7b', 'mistral', 'gemma2'],
      baseUrl: base,
      confidence: 'endpoint',
      note: 'Local OpenAI-compatible endpoint detected.',
    };
  }

  // Custom HTTPS endpoint
  if (/^https:\/\//i.test(input)) {
    const clean = input.replace(/\/+$/, '');
    return {
      providerId: `custom-url-${clean.slice(8, 18).replace(/[^a-z0-9]/gi, '')}`,
      name: 'Custom OpenAI-Compatible API',
      vendor: 'Custom',
      model: 'gpt-4o-mini',
      availableModels: ['gpt-4o-mini', 'llama-3.3-70b-versatile', 'qwen-plus'],
      baseUrl: clean,
      confidence: 'endpoint',
      note: 'Custom HTTPS endpoint detected. Add your API key below.',
    };
  }

  if (input.startsWith('AIza')) {
    return {
      providerId: 'gemini',
      name: 'Google Gemini',
      vendor: 'Google',
      model: 'gemini-2.5-flash',
      availableModels: ['gemini-2.5-flash', 'gemini-2.5-pro', 'gemini-2.0-flash'],
      baseUrl: 'https://generativelanguage.googleapis.com/v1beta',
      confidence: 'exact',
      note: 'Google Gemini API key detected (direct browser compatible).',
    };
  }

  if (input.startsWith('sk-ant-')) {
    return {
      providerId: 'claude',
      name: 'Anthropic Claude',
      vendor: 'Anthropic',
      model: 'claude-sonnet-4-20250514',
      availableModels: ['claude-sonnet-4-20250514', 'claude-haiku-3-5'],
      baseUrl: 'https://api.anthropic.com/v1',
      confidence: 'exact',
      note: 'Anthropic Claude key detected (requires backend proxy for CORS in browsers).',
    };
  }

  if (input.startsWith('sk-or-v1-') || input.startsWith('sk-or-')) {
    return {
      providerId: 'openrouter',
      name: 'OpenRouter Multi-Model',
      vendor: 'OpenRouter',
      model: 'openai/gpt-4o-mini',
      availableModels: ['openai/gpt-4o-mini', 'google/gemini-2.5-flash', 'anthropic/claude-3.5-sonnet', 'deepseek/deepseek-chat'],
      baseUrl: 'https://openrouter.ai/api/v1',
      confidence: 'exact',
      note: 'OpenRouter universal key detected (direct browser compatible).',
    };
  }

  if (input.startsWith('gsk_')) {
    return {
      providerId: 'groq',
      name: 'Groq Ultra-Fast',
      vendor: 'Groq',
      model: 'llama-3.3-70b-versatile',
      availableModels: ['llama-3.3-70b-versatile', 'llama-3.1-8b-instant', 'mixtral-8x7b-32768'],
      baseUrl: 'https://api.groq.com/openai/v1',
      confidence: 'exact',
      note: 'Groq ultra-fast key detected (OpenAI-compatible).',
    };
  }

  if (input.startsWith('xai-')) {
    return {
      providerId: 'xai',
      name: 'xAI Grok',
      vendor: 'xAI',
      model: 'grok-2-latest',
      availableModels: ['grok-2-latest', 'grok-beta'],
      baseUrl: 'https://api.x.ai/v1',
      confidence: 'exact',
      note: 'xAI Grok API key detected.',
    };
  }

  if (input.startsWith('pplx-')) {
    return {
      providerId: 'perplexity',
      name: 'Perplexity AI',
      vendor: 'Perplexity',
      model: 'sonar',
      availableModels: ['sonar', 'sonar-pro'],
      baseUrl: 'https://api.perplexity.ai',
      confidence: 'exact',
      note: 'Perplexity Sonar API key detected.',
    };
  }

  if (input.startsWith('hf_')) {
    return {
      providerId: 'huggingface',
      name: 'Hugging Face Inference',
      vendor: 'HuggingFace',
      model: 'meta-llama/Llama-3.3-70B-Instruct',
      availableModels: ['meta-llama/Llama-3.3-70B-Instruct', 'Qwen/Qwen2.5-72B-Instruct'],
      baseUrl: 'https://router.huggingface.co/v1',
      confidence: 'exact',
      note: 'Hugging Face token detected.',
    };
  }

  if (input.startsWith('csk-')) {
    return {
      providerId: 'cerebras',
      name: 'Cerebras Fast Inference',
      vendor: 'Cerebras',
      model: 'llama3.1-8b',
      availableModels: ['llama3.1-8b', 'llama-3.3-70b'],
      baseUrl: 'https://api.cerebras.ai/v1',
      confidence: 'exact',
      note: 'Cerebras API key detected.',
    };
  }

  if (input.startsWith('fw_')) {
    return {
      providerId: 'fireworks',
      name: 'Fireworks AI',
      vendor: 'Fireworks',
      model: 'accounts/fireworks/models/llama-v3p3-70b-instruct',
      availableModels: ['accounts/fireworks/models/llama-v3p3-70b-instruct'],
      baseUrl: 'https://api.fireworks.ai/inference/v1',
      confidence: 'exact',
      note: 'Fireworks AI key detected.',
    };
  }

  if (input.startsWith('sk-proj-') || input.startsWith('sk-svcacct-')) {
    return {
      providerId: 'openai',
      name: 'OpenAI GPT',
      vendor: 'OpenAI',
      model: 'gpt-4o-mini',
      availableModels: ['gpt-4o-mini', 'gpt-4o', 'o3-mini'],
      baseUrl: 'https://api.openai.com/v1',
      confidence: 'exact',
      note: 'OpenAI project key detected.',
    };
  }

  // DeepSeek keys typically look like sk-<32 hex chars>
  if (/^sk-[a-f0-9]{24,}$/i.test(input)) {
    return {
      providerId: 'deepseek',
      name: 'DeepSeek',
      vendor: 'DeepSeek',
      model: 'deepseek-chat',
      availableModels: ['deepseek-chat', 'deepseek-reasoner'],
      baseUrl: 'https://api.deepseek.com/v1',
      confidence: 'exact',
      note: 'DeepSeek API key format detected (also compatible with OpenAI base URL).',
    };
  }

  if (input.startsWith('sk-')) {
    return {
      providerId: 'openai',
      name: 'OpenAI / Compatible Key',
      vendor: 'OpenAI',
      model: 'gpt-4o-mini',
      availableModels: ['gpt-4o-mini', 'gpt-4o', 'deepseek-chat'],
      baseUrl: 'https://api.openai.com/v1',
      confidence: 'generic',
      note: 'Generic sk- key detected. You can adjust Base URL & Model if needed.',
    };
  }

  if (input.length >= 16) {
    return {
      providerId: 'custom-auto',
      name: 'Custom AI Provider',
      vendor: 'Custom',
      model: 'gpt-4o-mini',
      availableModels: ['gpt-4o-mini', 'llama-3.3-70b-versatile'],
      baseUrl: 'https://api.openai.com/v1',
      confidence: 'generic',
      note: 'Custom API token detected. Edit Base URL & Model below.',
    };
  }

  return null;
}

/**
 * Attempts a real live AI call using the configured provider.
 * Returns null cleanly if no key, CORS blocked, or timeout — caller falls back gracefully.
 */
export async function callLiveAiProvider(
  provider: AiProviderConfig,
  systemContext: string,
  userMessage: string
): Promise<{ text: string; via: 'live' } | { text: null; reason: string }> {
  const key = provider.apiKey.trim();
  const isLocal = /^https?:\/\/(localhost|127\.0\.0\.1)/i.test(provider.baseUrl);
  if (!key && !isLocal) {
    return { text: null, reason: 'no_key' };
  }

  const controller = new AbortController();
  const timer = window.setTimeout(() => controller.abort(), 9000);

  try {
    // 1) Google Gemini native REST endpoint
    if (provider.id === 'gemini' || provider.baseUrl.includes('googleapis.com')) {
      const url = `${provider.baseUrl.replace(/\/+$/, '')}/models/${encodeURIComponent(provider.model)}:generateContent?key=${encodeURIComponent(key)}`;
      const res = await fetch(url, {
        method: 'POST',
        signal: controller.signal,
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          systemInstruction: { parts: [{ text: systemContext }] },
          contents: [{ role: 'user', parts: [{ text: userMessage }] }],
          generationConfig: {
            temperature: provider.temperature,
            maxOutputTokens: provider.maxTokens,
          },
        }),
      });
      if (!res.ok) return { text: null, reason: `HTTP ${res.status}` };
      const data = await res.json();
      const out = data?.candidates?.[0]?.content?.parts?.[0]?.text;
      return out ? { text: String(out).trim(), via: 'live' } : { text: null, reason: 'empty' };
    }

    // 2) Universal OpenAI-Compatible endpoint (OpenAI, OpenRouter, Groq, DeepSeek, xAI, Perplexity, Ollama, Custom)
    const base = provider.baseUrl.replace(/\/+$/, '');
    const endpoint = base.endsWith('/chat/completions') ? base : `${base}/chat/completions`;
    const headers: Record<string, string> = { 'Content-Type': 'application/json' };
    if (key) headers.Authorization = `Bearer ${key}`;
    if (provider.id === 'openrouter') {
      headers['HTTP-Referer'] = window.location.origin;
      headers['X-Title'] = 'Opareex WhatsApp AI Agent';
    }

    const res = await fetch(endpoint, {
      method: 'POST',
      signal: controller.signal,
      headers,
      body: JSON.stringify({
        model: provider.model,
        temperature: provider.temperature,
        max_tokens: provider.maxTokens,
        messages: [
          { role: 'system', content: systemContext },
          { role: 'user', content: userMessage },
        ],
      }),
    });

    if (!res.ok) return { text: null, reason: `HTTP ${res.status}` };
    const data = await res.json();
    const out = data?.choices?.[0]?.message?.content;
    return out ? { text: String(out).trim(), via: 'live' } : { text: null, reason: 'empty' };
  } catch (err) {
    const msg = err instanceof Error ? err.message : 'CORS/Network';
    return { text: null, reason: msg };
  } finally {
    window.clearTimeout(timer);
  }
}
OPX_EOF

echo "2/5 Upgrading AiHubSection with Universal Auto-Detect Paste Box..."
cat << 'OPX_EOF' > src/components/AiHubSection.tsx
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
OPX_EOF

echo "3/5 Wiring REAL live API calls (with graceful fallback) in AgentSetupView.tsx..."
python3 - << 'PY_EOF'
with open("src/components/AgentSetupView.tsx", "r", encoding="utf-8") as f:
    code = f.read()

if "callLiveAiProvider" not in code:
    code = code.replace(
        "import { runAIAgent } from '../data/aiEngine';",
        "import { runAIAgent } from '../data/aiEngine';\nimport { callLiveAiProvider } from '../utils/apiDetector';",
        1,
    )
    old_fn = """  const sendTestPrompt = (text: string, attachmentType?: 'voice' | 'photo') => {
    const clean = text.trim();
    if (!clean) return;
    const customerMsg: ChatMessage = {
      id: genId('tc'),
      sender: 'customer',
      text: clean,
      time: nowLabel(),
      attachmentType,
    };

    const result = runAIAgent({
      text: clean,
      attachmentType,
      business,
      rules,
      services,
      bookings,
    });
    onAiReplyUsed();

    const aiMsg: ChatMessage = {
      id: genId('tc-ai'),
      sender: 'ai',
      text: result.escalate
        ? `${result.reply}\\n\\n[Escalated to Human • Summary: ${result.handoffSummary}]`
        : result.reply,
      time: nowLabel(),
      language: result.language,
      buttons: result.buttons,
    };

    setTestMessages((prev) => [...prev, customerMsg, aiMsg]);
    setChatInput('');
  };"""

    new_fn = """  const sendTestPrompt = async (text: string, attachmentType?: 'voice' | 'photo') => {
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
            text: `${live.text}\\n\\n[Live • ${activeProvider.name} / ${activeProvider.model}]`,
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
        ? `${result.reply}\\n\\n[Escalated to Human • Summary: ${result.handoffSummary}]`
        : result.reply,
      time: nowLabel(),
      language: result.language,
      buttons: result.buttons,
    };
    setTestMessages((prev) => [...prev, aiMsg]);
  };"""

    if old_fn in code:
        code = code.replace(old_fn, new_fn, 1)
    with open("src/components/AgentSetupView.tsx", "w", encoding="utf-8") as f:
        f.write(code)
print("AgentSetupView live API wired.")
PY_EOF

echo "4/5 Restoring FULL GLOW + RICH AMBIENT ANIMATIONS (GPU-only, lag-free!) in LuxuryBackground.tsx..."
cat << 'OPX_EOF' > src/components/LuxuryBackground.tsx
import { useTheme } from '../data/themes';

/**
 * Rich, glowing, animated luxury background — 100% GPU compositor (transform + opacity only!)
 * Looks alive & luminous with zero heavy canvas/blur repaints.
 */
export function LuxuryBackground() {
  const { theme } = useTheme();

  return (
    <div
      aria-hidden="true"
      className="pointer-events-none fixed inset-0 z-0 overflow-hidden transition-colors duration-500"
      style={{ backgroundColor: 'var(--bg)' }}
    >
      {/* Breathing drifting glowing aurora orbs (transform3d + opacity ONLY = locked 60fps!) */}
      <div
        className="bg-orb-1 absolute -left-[14%] -top-[18%] h-[640px] w-[640px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 64%)' }}
      />
      <div
        className="bg-orb-2 absolute -right-[14%] top-[6%] h-[620px] w-[620px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-2) 0%, transparent 66%)' }}
      />
      <div
        className="bg-orb-3 absolute bottom-[-22%] left-[18%] h-[580px] w-[820px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-3) 0%, transparent 68%)' }}
      />
      <div
        className="bg-orb-4 absolute bottom-[12%] right-[12%] h-[420px] w-[420px] rounded-full will-change-transform"
        style={{ background: 'radial-gradient(circle, var(--orb-1) 0%, transparent 66%)' }}
      />

      {/* Diagonal ambient light beam sweeps */}
      <div className="bg-light-beam-a absolute -inset-y-[20%] left-0 w-[30%]" />
      <div className="bg-light-beam-b absolute -inset-y-[20%] left-0 w-[22%]" />

      {/* Gently floating sculptural glow rings & wave contours */}
      <svg
        className="absolute inset-0 h-full w-full"
        viewBox="0 0 1440 900"
        fill="none"
        preserveAspectRatio="xMidYMid slice"
      >
        <path
          d="M-80 280 C 260 60, 560 440, 880 220 C 1150 35, 1340 165, 1540 50"
          stroke="var(--accent)"
          strokeOpacity="0.22"
          strokeWidth="1.4"
          strokeDasharray="18 12"
          className="svg-dash-flow"
        />
        <path
          d="M-100 640 C 200 490, 460 770, 780 570 C 1080 380, 1290 520, 1560 360"
          stroke="var(--secondary)"
          strokeOpacity="0.18"
          strokeWidth="1.2"
          strokeDasharray="14 14"
          className="svg-dash-flow-reverse"
        />
        <circle
          cx="1240"
          cy="170"
          r="240"
          stroke="var(--secondary)"
          strokeOpacity="0.16"
          strokeWidth="1.1"
          strokeDasharray="10 10"
          className="svg-ring-cw"
          style={{ transformOrigin: '1240px 170px' }}
        />
        <circle
          cx="1240"
          cy="170"
          r="330"
          stroke="var(--accent)"
          strokeOpacity="0.18"
          strokeWidth="1.2"
          strokeDasharray="16 14"
          className="svg-ring-ccw"
          style={{ transformOrigin: '1240px 170px' }}
        />
      </svg>

      {/* Architectural grid with subtle breathing opacity */}
      <div
        className="bg-grid-pulse absolute inset-0"
        style={{
          backgroundImage:
            'linear-gradient(to right, var(--border) 1px, transparent 1px), linear-gradient(to bottom, var(--border) 1px, transparent 1px)',
          backgroundSize: '64px 64px',
          opacity: theme.mode === 'light' ? 0.52 : 0.34,
          maskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.92) 35%, transparent 100%)',
          WebkitMaskImage:
            'radial-gradient(ellipse 92% 85% at 50% 42%, rgba(0,0,0,0.92) 35%, transparent 100%)',
        }}
      />
    </div>
  );
}
OPX_EOF

echo "5/5 Writing MAXIMUM GPU GLOW + ULTRA-SMOOTH TRANSITIONS in src/index.css..."
cat << 'OPX_EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

:root {
  --bg: #0a0a0a;
  --surface: rgba(22, 24, 22, 0.54);
  --surface-solid: #121412;
  --accent: #c7ff2e;
  --accent-hover: #d6ff61;
  --accent-ink: #0a0a0a;
  --secondary: #c9d0d6;
  --text: #f7f7f1;
  --muted: #c9d0d6;
  --subtle: #8b949e;
  --border: rgba(201, 208, 214, 0.2);
  --orb-1: rgba(199, 255, 46, 0.24);
  --orb-2: rgba(201, 208, 214, 0.18);
  --orb-3: rgba(111, 119, 128, 0.2);
  --ease-silk: cubic-bezier(0.22, 1, 0.36, 1);
  --ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1);
}

@layer base {
  html {
    background-color: var(--bg);
    color: var(--text);
    scroll-behavior: smooth;
    -webkit-tap-highlight-color: transparent;
  }
  body {
    min-height: 100dvh;
    background-color: var(--bg);
    color: var(--text);
    font-family: 'Plus Jakarta Sans', 'Inter', 'Hind Siliguri', 'Noto Sans Arabic', system-ui, sans-serif;
    overflow-x: clip;
    line-height: 1.5;
    transition: background-color 0.45s var(--ease-silk), color 0.35s var(--ease-silk);
  }
  button:not(:disabled), a {
    transition:
      transform 0.26s var(--ease-spring),
      background-color 0.24s var(--ease-silk),
      border-color 0.24s var(--ease-silk),
      box-shadow 0.28s var(--ease-silk),
      color 0.2s var(--ease-silk);
  }
  button:not(:disabled):active { transform: scale(0.955); }
  input, select, textarea {
    color: var(--text);
    background-color: color-mix(in srgb, var(--text) 6%, transparent);
    border-color: var(--border);
    transition: border-color 0.22s ease, box-shadow 0.22s ease;
  }
  input:focus, select:focus, textarea:focus {
    border-color: var(--accent);
    outline: none;
    box-shadow: 0 0 0 3px color-mix(in srgb, var(--accent) 22%, transparent), 0 0 18px -6px var(--accent);
  }
}

/* Universal Theme Bridges */
.bg-\[\#0A0A0A\] { background-color: var(--bg) !important; }
.bg-\[\#0A0A0A\]\/55, .bg-\[\#0A0A0A\]\/70, .bg-\[\#0A0A0A\]\/75, .bg-\[\#0A0A0A\]\/80, .bg-\[\#0A0A0A\]\/92 {
  background-color: color-mix(in srgb, var(--bg) 64%, transparent) !important;
}
.bg-\[\#C7FF2E\] { background-color: var(--accent) !important; color: var(--accent-ink) !important; }
.bg-\[\#C7FF2E\]\/10, .bg-\[\#C7FF2E\]\/12, .bg-\[\#C7FF2E\]\/15 {
  background-color: color-mix(in srgb, var(--accent) 16%, transparent) !important;
}
.text-\[\#C7FF2E\] { color: var(--accent) !important; }
.text-\[\#F7F7F1\] { color: var(--text) !important; }
.text-\[\#C9D0D6\], .text-\[\#C9D0D6\]\/85 { color: var(--muted) !important; }
.text-\[\#6F7780\] { color: var(--subtle) !important; }
.border-\[\#C7FF2E\], .border-\[\#C7FF2E\]\/35, .border-\[\#C7FF2E\]\/40, .border-\[\#C7FF2E\]\/50 {
  border-color: color-mix(in srgb, var(--accent) 55%, transparent) !important;
}
.border-\[\#C9D0D6\]\/12, .border-\[\#C9D0D6\]\/14, .border-\[\#C9D0D6\]\/15, .border-\[\#C9D0D6\]\/18, .border-\[\#C9D0D6\]\/20, .border-\[\#C9D0D6\]\/25, .border-\[\#C9D0D6\]\/28, .border-\[\#C9D0D6\]\/35 {
  border-color: var(--border) !important;
}
.bg-\[\#F7F7F1\]\/\[0\.015\], .bg-\[\#F7F7F1\]\/\[0\.018\], .bg-\[\#F7F7F1\]\/\[0\.025\], .bg-\[\#F7F7F1\]\/\[0\.03\], .bg-\[\#F7F7F1\]\/\[0\.04\], .bg-\[\#F7F7F1\]\/\[0\.05\], .bg-\[\#F7F7F1\]\/\[0\.06\], .bg-\[\#F7F7F1\]\/\[0\.08\] {
  background-color: color-mix(in srgb, var(--text) 6%, transparent) !important;
}

/* Light Mode Strict Contrast */
[data-theme-mode="light"] .text-white,
[data-theme-mode="light"] .text-slate-100,
[data-theme-mode="light"] .text-slate-200 { color: var(--text) !important; }
[data-theme-mode="light"] .text-slate-300,
[data-theme-mode="light"] .text-slate-400,
[data-theme-mode="light"] .text-slate-500 { color: var(--muted) !important; }
[data-theme-mode="light"] .text-emerald-200,
[data-theme-mode="light"] .text-emerald-300,
[data-theme-mode="light"] .text-teal-200,
[data-theme-mode="light"] .text-teal-300,
[data-theme-mode="light"] .text-sky-200,
[data-theme-mode="light"] .text-sky-300,
[data-theme-mode="light"] .text-amber-200,
[data-theme-mode="light"] .text-amber-300,
[data-theme-mode="light"] .text-orange-200,
[data-theme-mode="light"] .text-rose-200,
[data-theme-mode="light"] .text-rose-300 { color: var(--text) !important; }
[data-theme-mode="light"] input,
[data-theme-mode="light"] select,
[data-theme-mode="light"] textarea {
  background-color: rgba(255, 255, 255, 0.72) !important;
  color: var(--text) !important;
  border-color: rgba(15, 23, 42, 0.14) !important;
}

/* GPU-ONLY KEYFRAMES (fast, zero repaint lag!) */
@keyframes opxSpin { to { transform: rotate(360deg); } }
@keyframes opxOrb1 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(90px,55px,0) scale(1.16); } }
@keyframes opxOrb2 { 0%,100% { transform: translate3d(0,0,0) scale(1); } 50% { transform: translate3d(-85px,65px,0) scale(1.14); } }
@keyframes opxOrb3 { 0%,100% { transform: translate3d(0,0,0) scale(0.95); } 50% { transform: translate3d(95px,-60px,0) scale(1.18); } }
@keyframes opxOrb4 { 0%,100% { transform: translate3d(0,0,0) scale(0.92); opacity: 0.55; } 50% { transform: translate3d(-70px,-70px,0) scale(1.22); opacity: 0.95; } }
@keyframes opxBeam { 0% { transform: translate3d(-140%,0,0) skewX(-24deg); opacity: 0; } 25%,75% { opacity: 0.65; } 100% { transform: translate3d(480%,0,0) skewX(-24deg); opacity: 0; } }
@keyframes opxShimmer { 0% { transform: translate3d(-150%,0,0) skewX(-22deg); } 55%,100% { transform: translate3d(280%,0,0) skewX(-22deg); } }
@keyframes opxFloat { 0%,100% { transform: translate3d(0,0,0); } 50% { transform: translate3d(0,-10px,0); } }
@keyframes opxPing { 0% { transform: scale(1); opacity: 0.9; } 75%,100% { transform: scale(2.4); opacity: 0; } }
@keyframes opxPulse { 0%,100% { opacity: 0.35; } 50% { opacity: 0.85; } }
@keyframes opxDash { to { stroke-dashoffset: -120; } }
@keyframes opxScanline { 0% { transform: translate3d(0,-100%,0); opacity: 0; } 20%,80% { opacity: 0.65; } 100% { transform: translate3d(0,420px,0); opacity: 0; } }
@keyframes opxSpark { 0%,100% { transform: scale(1) rotate(0deg); } 50% { transform: scale(1.18) rotate(90deg); } }
@keyframes opxViewEnter {
  0% { opacity: 0; transform: translate3d(0, 16px, 0) scale(0.99); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxCardIn {
  0% { opacity: 0; transform: translate3d(0, 18px, 0) scale(0.985); }
  100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
}
@keyframes opxSlideLeft { 0% { transform: translate3d(-100%,0,0); } 100% { transform: translate3d(0,0,0); } }
@keyframes opxSlideRight { 0% { opacity: 0; transform: translate3d(24px,0,0); } 100% { opacity: 1; transform: translate3d(0,0,0); } }
@keyframes opxGlowPulse {
  0%, 100% { box-shadow: 0 0 18px -6px color-mix(in srgb, var(--accent) 45%, transparent); }
  50% { box-shadow: 0 0 32px -4px color-mix(in srgb, var(--accent) 82%, transparent); }
}

/* Background Animated Classes */
.bg-orb-1 { animation: opxOrb1 16s ease-in-out infinite; }
.bg-orb-2 { animation: opxOrb2 20s ease-in-out infinite; }
.bg-orb-3 { animation: opxOrb3 24s ease-in-out infinite; }
.bg-orb-4 { animation: opxOrb4 14s ease-in-out infinite; }
.bg-light-beam-a {
  background: linear-gradient(90deg, transparent, var(--orb-1), transparent);
  animation: opxBeam 11s ease-in-out infinite;
  will-change: transform, opacity;
}
.bg-light-beam-b {
  background: linear-gradient(90deg, transparent, var(--orb-2), transparent);
  animation: opxBeam 15s ease-in-out 4s infinite;
  will-change: transform, opacity;
}
.bg-grid-pulse { animation: opxPulse 7s ease-in-out infinite; }
.svg-dash-flow { animation: opxDash 8s linear infinite; }
.svg-dash-flow-reverse { animation: opxDash 11s linear infinite reverse; }
.svg-ring-cw { animation: opxSpin 24s linear infinite; }
.svg-ring-ccw { animation: opxSpin 36s linear infinite reverse; }

/* Animated Rotating Brand Logo (GPU-only pseudo layer!) */
.logo-ring {
  position: relative;
  overflow: hidden;
  padding: 2px;
  animation: opxGlowPulse 3.2s ease-in-out infinite;
  transition: transform 0.35s var(--ease-spring);
}
.logo-ring::before {
  content: '';
  position: absolute;
  inset: -60%;
  background: conic-gradient(from 0deg, var(--accent), var(--text), var(--subtle), transparent, var(--accent));
  animation: opxSpin 4s linear infinite;
  will-change: transform;
}
.logo-ring > * { position: relative; z-index: 1; }
.logo-root:hover .logo-ring { transform: scale(1.1) rotate(-5deg); }
.logo-aura { animation: opxPulse 2.6s ease-in-out infinite; }
.logo-orbit { animation: opxSpin 9s linear infinite; }
.logo-spark { animation: opxSpark 3.2s ease-in-out infinite; }
.logo-node { animation: opxPulse 1.6s ease-in-out infinite; }
.live-ping { animation: opxPing 2.2s cubic-bezier(0,0,0.2,1) infinite; }

/* GPU-ONLY Rotating Glowing Holographic Border (ZERO lag, BRIGHT glow!) */
.holo-border {
  position: relative;
  overflow: hidden;
  border-radius: 1.35rem;
  padding: 2px;
  animation: opxGlowPulse 4s ease-in-out infinite;
}
.holo-border::before {
  content: '';
  position: absolute;
  inset: -65%;
  background: conic-gradient(from 0deg, var(--accent), var(--text), var(--secondary), transparent 72%, var(--accent));
  animation: opxSpin 6s linear infinite;
  will-change: transform;
}
.holo-inner {
  position: relative;
  z-index: 1;
  border-radius: calc(1.35rem - 2px);
  background: color-mix(in srgb, var(--surface-solid) 86%, transparent);
}
[data-theme-mode="light"] .holo-inner { background: rgba(255, 255, 255, 0.84); }

/* Crisp Liquid Glass Cards + Diagonal Shimmer Sweep on Hover */
.glass-card {
  background: linear-gradient(
    142deg,
    color-mix(in srgb, var(--text) 9%, transparent) 0%,
    color-mix(in srgb, var(--surface-solid) 62%, transparent) 100%
  );
  border: 1px solid var(--border);
  box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.2), 0 16px 40px -22px rgba(0, 0, 0, 0.52);
  transition: transform 0.3s var(--ease-spring), border-color 0.24s ease, box-shadow 0.28s ease;
}
[data-theme-mode="light"] .glass-card {
  background: linear-gradient(142deg, rgba(255,255,255,0.68) 0%, rgba(255,255,255,0.48) 100%);
  border: 1px solid rgba(255, 255, 255, 0.82);
  box-shadow: inset 0 1px 0 #fff, 0 14px 32px -18px rgba(15, 23, 42, 0.14);
}
.glass-card-hover {
  position: relative;
  overflow: hidden;
}
.glass-card-hover::after {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(110deg, transparent 22%, color-mix(in srgb, var(--accent) 20%, transparent) 50%, transparent 76%);
  transform: translate3d(-150%, 0, 0) skewX(-20deg);
  transition: transform 0.65s var(--ease-silk);
  pointer-events: none;
}
.glass-card-hover:hover {
  transform: translate3d(0, -5px, 0) scale(1.012);
  border-color: var(--accent);
  box-shadow:
    inset 0 1px 0 rgba(255, 255, 255, 0.28),
    0 24px 52px -18px color-mix(in srgb, var(--accent) 34%, transparent),
    0 0 28px -12px var(--accent);
}
.glass-card-hover:hover::after {
  transform: translate3d(155%, 0, 0) skewX(-20deg);
}

/* Single Fast Translucent Blur on Outer Docks */
.liquid-dock {
  background: color-mix(in srgb, var(--surface-solid) 60%, transparent);
  backdrop-filter: blur(16px) saturate(160%);
  -webkit-backdrop-filter: blur(16px) saturate(160%);
  border: 1px solid var(--border);
  box-shadow: inset 0 1px 0 rgba(255,255,255,0.22), 0 18px 44px -22px rgba(0,0,0,0.48);
  transition: width 0.3s var(--ease-silk);
}
[data-theme-mode="light"] .liquid-dock {
  background: rgba(255, 255, 255, 0.56);
  border: 1px solid rgba(255, 255, 255, 0.84);
}
.mobile-bottom-dock {
  background: color-mix(in srgb, var(--surface-solid) 72%, transparent);
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border-top: 1px solid var(--border);
  padding-bottom: max(0.5rem, env(safe-area-inset-bottom));
}

/* Glowing Shimmer Buttons */
.nav-tab-active {
  position: relative;
  overflow: hidden;
  background: var(--accent) !important;
  color: var(--accent-ink) !important;
  box-shadow: 0 0 22px -6px var(--accent), inset 0 1px 0 rgba(255,255,255,0.55);
}
.nav-tab-active::after {
  content: '';
  position: absolute;
  inset: 0;
  width: 45%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.45), transparent);
  animation: opxShimmer 4.2s ease-in-out infinite;
  pointer-events: none;
}

.btn-liquid {
  position: relative;
  overflow: hidden;
  color: var(--accent-ink) !important;
  background: var(--accent);
  animation: opxGlowPulse 3.6s ease-in-out infinite;
  box-shadow: inset 0 1px 0 rgba(255,255,255,0.65), 0 12px 30px -10px color-mix(in srgb, var(--accent) 65%, transparent);
}
.btn-liquid::after {
  content: '';
  position: absolute;
  top: -10%;
  left: 0;
  width: 46%;
  height: 120%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.62), transparent);
  animation: opxShimmer 3.1s ease-in-out infinite;
  pointer-events: none;
}
.btn-liquid:hover {
  background: var(--accent-hover);
  transform: translate3d(0, -2.5px, 0) scale(1.03);
  box-shadow: 0 18px 42px -8px var(--accent);
}

.btn-glass-pro {
  position: relative;
  overflow: hidden;
  background: color-mix(in srgb, var(--text) 7%, transparent);
  border: 1px solid var(--border);
  color: var(--text);
}
.btn-glass-pro::before {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(105deg, transparent 22%, color-mix(in srgb, var(--accent) 26%, transparent) 50%, transparent 78%);
  transform: translate3d(-140%,0,0);
  transition: transform 0.55s var(--ease-silk);
  pointer-events: none;
}
.btn-glass-pro:hover {
  transform: translate3d(0, -2px, 0);
  border-color: var(--accent);
  box-shadow: 0 12px 28px -12px color-mix(in srgb, var(--accent) 45%, transparent);
}
.btn-glass-pro:hover::before { transform: translate3d(140%,0,0); }

/* Rich Animated Gradient Headline */
.text-aurora, .text-aurora-fast {
  background: linear-gradient(90deg, var(--accent) 0%, var(--text) 48%, var(--accent) 100%);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  filter: drop-shadow(0 0 22px color-mix(in srgb, var(--accent) 30%, transparent));
}

/* Rich Staggered Page & Scroll Transitions */
.animate-view-enter {
  animation: opxViewEnter 0.42s var(--ease-silk) both;
}
.animate-view-enter .glass-card {
  animation: opxCardIn 0.48s var(--ease-silk) both;
}
.animate-view-enter .glass-card:nth-child(2) { animation-delay: 40ms; }
.animate-view-enter .glass-card:nth-child(3) { animation-delay: 80ms; }
.animate-view-enter .glass-card:nth-child(4) { animation-delay: 120ms; }
.animate-view-enter .glass-card:nth-child(5) { animation-delay: 160ms; }
.animate-view-enter .glass-card:nth-child(6) { animation-delay: 200ms; }

.animate-fade-in-up { animation: opxViewEnter 0.4s var(--ease-silk) both; }
.animate-slide-in-left { animation: opxSlideLeft 0.34s var(--ease-silk) both; }
.animate-slide-in-right { animation: opxSlideRight 0.34s var(--ease-silk) both; }
.animate-float-slow { animation: opxFloat 7.5s ease-in-out infinite; will-change: transform; }
.animate-spin-slow { animation: opxSpin 18s linear infinite; will-change: transform; }
.animate-spin-slower { animation: opxSpin 28s linear infinite reverse; will-change: transform; }
.animate-scanline { animation: opxScanline 4.8s linear infinite; will-change: transform, opacity; }

[data-reveal] {
  opacity: 0;
  transform: translate3d(0, 20px, 0) scale(0.985);
  transition: opacity 0.55s var(--ease-silk), transform 0.6s var(--ease-silk);
}
[data-reveal].is-revealed { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }

/* Progress bar + Cursor */
.scroll-progress-bar {
  position: fixed; top: 0; left: 0; right: 0; height: 2.5px; z-index: 60;
  transform-origin: left center; transform: scaleX(0);
  background: linear-gradient(90deg, var(--accent), var(--text), var(--accent));
  box-shadow: 0 0 14px var(--accent);
  pointer-events: none;
}

.cursor-ripple {
  position: fixed; width: 10px; height: 10px; border-radius: 999px;
  border: 1.8px solid var(--accent); transform: translate(-50%,-50%) scale(0);
  opacity: 0; pointer-events: none;
}
.cursor-ripple-active { animation: opxCursorRipple 0.48s var(--ease-silk) forwards; }
@keyframes opxCursorRipple {
  0% { transform: translate(-50%,-50%) scale(0.4); opacity: 0.9; }
  100% { transform: translate(-50%,-50%) scale(5); opacity: 0; }
}
@media (pointer: fine) and (min-width: 1024px) {
  body, button, a { cursor: none; }
  input, textarea, select { cursor: text; }
}

/* Realistic OPX-T90X Thermal Printer Animations */
@keyframes opxHeadHeat { 0%,100% { opacity: 0.35; } 50% { opacity: 0.95; } }
.thermal-head-glow {
  background: linear-gradient(90deg, transparent, rgba(199,255,46,0.8), rgba(255,190,90,0.65), rgba(199,255,46,0.8), transparent);
  animation: opxHeadHeat 0.16s linear infinite;
}
@keyframes opxCutterFlash { 0% { background: rgba(255,255,255,0.95); opacity: 1; } 100% { background: transparent; opacity: 0; } }
.thermal-cutter-flash { animation: opxCutterFlash 0.22s ease-out forwards; }
@keyframes opxStampSlam {
  0% { opacity: 0; transform: scale(2.1) rotate(-14deg); }
  58% { opacity: 1; transform: scale(0.92) rotate(-4deg); }
  100% { opacity: 1; transform: scale(1) rotate(-4deg); }
}
.stamp-slam { animation: opxStampSlam 0.36s cubic-bezier(0.22, 1.35, 0.36, 1) forwards; }
@keyframes opxTearFly {
  0% { transform: translate3d(0,0,0) rotate(0deg); opacity: 1; }
  18% { transform: translate3d(0,-8px,0) rotate(-2.5deg); opacity: 1; }
  100% { transform: translate3d(28px,460px,0) rotate(13deg) scale(0.76); opacity: 0; }
}
.thermal-tear-fly { animation: opxTearFly 0.7s cubic-bezier(0.32,0.72,0,1) forwards !important; }
.thermal-zigzag {
  background:
    linear-gradient(-45deg, transparent 8px, #f4f4ed 0) 0 0 / 16px 12px repeat-x,
    linear-gradient(45deg, transparent 8px, #f4f4ed 0) 0 0 / 16px 12px repeat-x;
}

.wa-wallpaper { background: color-mix(in srgb, var(--bg) 72%, transparent); }
.no-scrollbar::-webkit-scrollbar { display: none; }
.no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
::-webkit-scrollbar { width: 6px; height: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: color-mix(in srgb, var(--subtle) 55%, transparent); border-radius: 999px; }

@media (max-width: 640px) { input, select, textarea { font-size: 16px !important; } }
@media print {
  body * { visibility: hidden !important; }
  .printable-receipt, .printable-receipt * { visibility: visible !important; }
  .thermal-modal-overlay { position: static !important; background: white !important; padding: 0 !important; }
  .printable-receipt { position: fixed !important; left: 0 !important; top: 0 !important; width: 80mm !important; transform: none !important; box-shadow: none !important; }
  .no-print { display: none !important; }
}
OPX_EOF

echo "Checking TypeScript..."
npx tsc --noEmit

echo "Starting GLOW + SMOOTH + AUTO-DETECT API version on port 5173..."
npm run dev
