/**
 * Vault Proxy Worker - Stateless CORS pass-through
 * For providers that block direct browser requests (Ahrefs, Semrush)
 * Zero logging. Key discarded from memory immediately after forwarding.
 */

export interface Env {
  // No persistent storage - stateless by design
}

export default {
  async fetch(request: Request, _env: Env, _ctx: ExecutionContext): Promise<Response> {
    if (request.method === 'OPTIONS') {
      return new Response(null, {
        headers: {
          'Access-Control-Allow-Origin': '*',
          'Access-Control-Allow-Methods': 'POST, OPTIONS',
          'Access-Control-Allow-Headers': 'Content-Type, Authorization',
        }
      });
    }
    if (request.method !== 'POST') {
      return new Response('Method not allowed', { status: 405 });
    }

    let body: { provider?: string; endpoint?: string; key?: string; payload?: unknown };
    try {
      body = await request.json();
    } catch {
      return new Response('Invalid JSON body', { status: 400 });
    }

    const { provider, endpoint, key, payload } = body;

    if (!provider || !endpoint || !key) {
      return new Response('Missing provider, endpoint, or key', { status: 400 });
    }

    const allowedProviders = ['ahrefs', 'semrush'];
    if (!allowedProviders.includes(provider)) {
      return new Response('Provider not supported by proxy', { status: 403 });
    }

    try {
      const proxyResponse = await fetch(endpoint, {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${key}`,
          'Content-Type': 'application/json',
          'User-Agent': 'Vault-Proxy/1.0 (Hackknow)',
        },
        body: payload ? JSON.stringify(payload) : undefined,
      });

      const responseBody = await proxyResponse.text();

      return new Response(responseBody, {
        status: proxyResponse.status,
        headers: {
          'Content-Type': proxyResponse.headers.get('Content-Type') || 'application/json',
          'Access-Control-Allow-Origin': '*',
          'Access-Control-Allow-Methods': 'POST, OPTIONS',
          'Access-Control-Allow-Headers': 'Content-Type, Authorization',
        },
      });
    } catch {
      return new Response(
        JSON.stringify({ error: 'Proxy request failed' }),
        { status: 502, headers: { 'Content-Type': 'application/json', 'Access-Control-Allow-Origin': '*' } }
      );
    }
  },
};