import type { Metadata, Viewport } from 'next';
import './globals.css';
import RegisterSW from '@/components/register-sw';
export const metadata: Metadata = { title: 'AI Engineer OS | 150-Day Challenge', description: 'Personal AI engineering preparation tracker' };
export const viewport: Viewport = { themeColor: '#090d17', width: 'device-width', initialScale: 1 };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="en"><body><RegisterSW />{children}</body></html>;
}
