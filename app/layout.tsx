import type { Metadata } from 'next';
import './globals.css';
import { Header } from '@/components/header';
import { Footer } from '@/components/footer';
export const metadata: Metadata = {
  title: 'Peter Smart Stitches | Styling with a Difference',
  description: 'Premium bespoke tailoring, contemporary Nigerian fashion and personal fittings in Omole Phase 1, Ikeja, Lagos.',
  openGraph: { title: 'Peter Smart Stitches', description: 'Styling with a Difference.', images: ['/peter-smart-stitches-logo.png'] }
};
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body><Header />{children}<Footer /></body></html>; }
