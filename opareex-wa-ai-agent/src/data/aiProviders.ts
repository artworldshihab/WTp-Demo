export interface AiProviderConfig {
  id: string;
  name: string;
  vendor: string;
  model: string;
  availableModels: string[];
  baseUrl: string;
  apiKey: string;
  enabled: boolean;
  temperature: number;
  maxTokens: number;
  systemPrompt: string;
  isCustom?: boolean;
}

export const AI_PROVIDERS_KEY = 'opareex_ai_providers_v1';
export const ACTIVE_AI_ID_KEY = 'opareex_active_ai_id_v1';

export const DEFAULT_AI_PROVIDERS: AiProviderConfig[] = [
  {
    id: 'gemini',
    name: 'Google Gemini',
    vendor: 'Google',
    model: 'gemini-2.5-flash',
    availableModels: ['gemini-2.5-flash', 'gemini-2.5-pro', 'gemini-2.0-flash'],
    baseUrl: 'https://generativelanguage.googleapis.com/v1beta',
    apiKey: '',
    enabled: true,
    temperature: 0.4,
    maxTokens: 512,
    systemPrompt: 'Reply in the customer language (Bangla, Banglish, or English). Quote only verified business prices and offer open booking slots.',
  },
  {
    id: 'openai',
    name: 'OpenAI GPT',
    vendor: 'OpenAI',
    model: 'gpt-4o-mini',
    availableModels: ['gpt-4o-mini', 'gpt-4o', 'o3-mini'],
    baseUrl: 'https://api.openai.com/v1',
    apiKey: '',
    enabled: true,
    temperature: 0.35,
    maxTokens: 512,
    systemPrompt: 'Polite WhatsApp front-desk assistant. Never invent prices or medical advice.',
  },
  {
    id: 'claude',
    name: 'Anthropic Claude',
    vendor: 'Anthropic',
    model: 'claude-sonnet-4-20250514',
    availableModels: ['claude-sonnet-4-20250514', 'claude-haiku-3-5'],
    baseUrl: 'https://api.anthropic.com/v1',
    apiKey: '',
    enabled: true,
    temperature: 0.35,
    maxTokens: 600,
    systemPrompt: 'Helpful, concise customer support agent for Bangladesh small businesses.',
  },
  {
    id: 'deepseek',
    name: 'DeepSeek',
    vendor: 'DeepSeek',
    model: 'deepseek-chat',
    availableModels: ['deepseek-chat', 'deepseek-reasoner'],
    baseUrl: 'https://api.deepseek.com/v1',
    apiKey: '',
    enabled: true,
    temperature: 0.4,
    maxTokens: 512,
    systemPrompt: 'Answer clearly in Bangla/Banglish/English strictly from provided catalog.',
  },
  {
    id: 'groq',
    name: 'Groq Ultra-Fast',
    vendor: 'Groq',
    model: 'llama-3.3-70b-versatile',
    availableModels: ['llama-3.3-70b-versatile', 'mixtral-8x7b-32768'],
    baseUrl: 'https://api.groq.com/openai/v1',
    apiKey: '',
    enabled: false,
    temperature: 0.3,
    maxTokens: 400,
    systemPrompt: 'Ultra-fast WhatsApp reply assistant.',
  },
  {
    id: 'openrouter',
    name: 'OpenRouter Multi-Model',
    vendor: 'OpenRouter',
    model: 'openai/gpt-4o-mini',
    availableModels: ['openai/gpt-4o-mini', 'google/gemini-2.5-flash', 'anthropic/claude-3.5-sonnet'],
    baseUrl: 'https://openrouter.ai/api/v1',
    apiKey: '',
    enabled: false,
    temperature: 0.4,
    maxTokens: 512,
    systemPrompt: 'Route customer chats to the configured OpenRouter model.',
  },
  {
    id: 'ollama',
    name: 'Ollama / Self-Hosted',
    vendor: 'Local',
    model: 'llama3.2',
    availableModels: ['llama3.2', 'qwen2.5:7b', 'mistral'],
    baseUrl: 'http://localhost:11434/v1',
    apiKey: '',
    enabled: false,
    temperature: 0.5,
    maxTokens: 512,
    systemPrompt: 'Private self-hosted model endpoint.',
  },
];

export function loadAiProviders(): AiProviderConfig[] {
  try {
    const raw = window.localStorage.getItem(AI_PROVIDERS_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as AiProviderConfig[];
      if (Array.isArray(parsed) && parsed.length > 0) return parsed;
    }
  } catch {
    // ignore
  }
  return DEFAULT_AI_PROVIDERS;
}

export function loadActiveAiId(): string {
  try {
    return window.localStorage.getItem(ACTIVE_AI_ID_KEY) || 'gemini';
  } catch {
    return 'gemini';
  }
}
