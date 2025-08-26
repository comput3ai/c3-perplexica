/**
 * Extracts API key from request headers
 * Supports both Authorization: Bearer <token> and X-C3-API-KEY: <token>
 * @param req - The incoming request object
 * @returns The API key or null if not found
 */
export function extractApiKey(req: Request): string | null {
  // Extract API key from either Authorization header or X-C3-API-KEY header
  const authHeader = req.headers.get('authorization');
  const c3ApiKeyHeader = req.headers.get('x-c3-api-key');

  let apiKey: string | null = null;

  // Parse Authorization header properly
  if (authHeader) {
    const [scheme, token] = authHeader.split(' ');
    if (scheme?.toLowerCase() === 'bearer' && token) {
      apiKey = token;
    }
  }

  // Fallback to X-C3-API-KEY if no bearer token
  if (!apiKey && c3ApiKeyHeader) {
    apiKey = c3ApiKeyHeader;
  }

  return apiKey;
}
