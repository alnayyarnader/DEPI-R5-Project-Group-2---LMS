const normalizeBaseUrl = (value) => (
  typeof value === 'string' ? value.trim().replace(/\/+$/, '') : ''
);

export const getApiBaseUrl = (env = import.meta.env) => (
  normalizeBaseUrl(env.VITE_API_BASE || env.VITE_API_BASE_URL)
);

export const buildApiUrl = (path, env = import.meta.env) => {
  if (!path || typeof path !== 'string') return path;
  if (/^[a-z][a-z\d+\-.]*:/i.test(path) || path.startsWith('//')) return path;

  const baseUrl = getApiBaseUrl(env);
  if (!baseUrl) return path;

  return path.startsWith('/') ? `${baseUrl}${path}` : `${baseUrl}/${path}`;
};

export const getSocketUrl = (env = import.meta.env) => {
  const configuredUrl = normalizeBaseUrl(
    env.VITE_SOCKET_URL || env.VITE_API_BASE || env.VITE_API_BASE_URL
  );

  if (configuredUrl) return configuredUrl;

  if (env.DEV || env.MODE === 'development') return 'http://localhost:3000';

  // Same-origin deployment: the ingress routes /socket.io to the backend, so
  // the socket connects to the address the page was opened from. An empty
  // string is not that: socket.io-client turns '' into "https://" with no host
  // and never connects.
  return typeof window !== 'undefined' ? window.location.origin : undefined;
};
