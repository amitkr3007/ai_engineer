import type { MetadataRoute } from 'next';
export default function manifest(): MetadataRoute.Manifest {
  return {
    name: 'AI Engineer OS – 150 Day Challenge',
    short_name: 'AI Engineer OS',
    description: 'Personal AI engineering preparation tracker',
    start_url: '/',
    display: 'standalone',
    background_color: '#090d17',
    theme_color: '#090d17',
    icons: [{ src: '/icon.svg', sizes: 'any', type: 'image/svg+xml', purpose: 'any maskable' }]
  };
}
