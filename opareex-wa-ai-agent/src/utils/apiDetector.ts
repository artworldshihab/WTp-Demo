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
