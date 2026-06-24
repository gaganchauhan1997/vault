-- Provider catalog - public metadata only, no keys
CREATE TABLE providers (
  id SERIAL PRIMARY KEY,
  slug TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  category_order INTEGER NOT NULL DEFAULT 0,
  sort_order INTEGER NOT NULL DEFAULT 0,
  logo_url TEXT,
  description TEXT,
  website_url TEXT,
  docs_url TEXT,
  free_quota TEXT,
  free_tier_info TEXT,
  is_daily_reset BOOLEAN DEFAULT FALSE,
  is_paid_only BOOLEAN DEFAULT FALSE,
  is_custom_slot BOOLEAN DEFAULT FALSE,
  auth_header_format TEXT DEFAULT 'Bearer {key}',
  base_url TEXT,
  test_endpoint TEXT,
  test_method TEXT DEFAULT 'POST',
  status_check_type TEXT DEFAULT 'auth_test',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE app_config (
  id INTEGER PRIMARY KEY DEFAULT 1,
  app_name TEXT DEFAULT 'Vault',
  version TEXT DEFAULT '1.0.0',
  maintenance_mode BOOLEAN DEFAULT FALSE,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE usage_stats (
  id SERIAL PRIMARY KEY,
  date DATE NOT NULL,
  category TEXT NOT NULL,
  provider_slug TEXT NOT NULL,
  call_count INTEGER DEFAULT 0,
  error_count INTEGER DEFAULT 0,
  avg_latency_ms INTEGER,
  UNIQUE(date, provider_slug)
);

INSERT INTO app_config (id, app_name, version) VALUES (1, 'Vault by Hackknow', '1.0.0');

-- Seed provider catalog (abbreviated - full seed in app)
INSERT INTO providers (slug, name, category, category_order, sort_order, description, free_quota, free_tier_info, is_daily_reset, is_paid_only) VALUES
('groq', 'Groq', 'chat', 3, 1, 'Fastest inference. Llama, Mixtral, Gemma.', '14,400 req/day', '14,400 requests/day free', TRUE, FALSE),
('gemini-chat', 'Google Gemini', 'chat', 3, 2, '1M context, multimodal.', '1,500 req/day', '1,500 requests/day free', TRUE, FALSE),
('luma', 'Luma AI', 'video', 1, 1, 'Free daily video generation.', '5 videos/day', '5 free generations per day', TRUE, FALSE),
('elevenlabs', 'ElevenLabs', 'voice', 7, 1, 'AI voices. TTS, voice cloning.', NULL, 'Free tier: 10k chars/mo', FALSE, FALSE),
('ahrefs', 'Ahrefs API', 'seo', 5, 1, 'Backlink data, keyword research.', NULL, 'Paid API only', FALSE, TRUE),
('semrush', 'Semrush API', 'seo', 5, 2, 'Keyword data, domain analytics.', NULL, 'Business subscription', FALSE, TRUE);
