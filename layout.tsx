import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {
  title: "يومي | خطتي لحياتي ودراستي",
  description: "مساحتك الشخصية لتنظيم المذاكرة والحياة اليومية",
};
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="ar" dir="rtl"><body>{children}</body></html>;
}