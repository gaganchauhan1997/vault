# Vault by Hackknow

A BYOK (Bring Your Own Key) AI aggregator. One master key encrypts and routes your tasks across 30+ AI providers. Keys never leave your device.

## Features

- **Zero-Knowledge Architecture** — AES-256-GCM encryption with PBKDF2 key derivation (100K iterations). Keys stored only in browser IndexedDB.
- **30+ Providers** — Video, Image, Chat/LLM, Coding, SEO/Data, Agent/Orchestration, Voice, and Custom slots.
- **Smart Orchestrator** — Heuristic intent classifier splits multi-modal prompts and routes to the best available provider.
- **Usage Analytics** — Track calls, tokens, and quota across all providers with charts and history.
- **Trusted Devices** — Device fingerprinting with per-device trust and revoke capability.
- **Emergency Revoke** — Atomic "Revoke All" wipes everything instantly.

## Tech Stack

- React 18 + TypeScript + Vite
- Tailwind CSS (neo-brutalist design)
- Web Crypto API (PBKDF2 + AES-GCM)
- IndexedDB (client-side persistence)
- Cloudflare Worker (stateless CORS proxy)
- Supabase (provider catalog metadata only)

## Quick Start

```bash
npm install
npm run dev
```

## Security Model

1. **Master Key** — Created with a user password. Encrypts all provider API keys.
2. **PBKDF2** — 100,000 iterations with random 16-byte salt.
3. **AES-256-GCM** — All provider keys encrypted before storage.
4. **IndexedDB** — Encrypted keys stored only in browser. No server storage.
5. **Stateless Proxy** — Cloudflare Worker for CORS-blocked providers. Zero logging.

## License

MIT
