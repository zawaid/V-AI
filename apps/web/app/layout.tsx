import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = { title: "V-AI", description: "Your multilingual proactive AI workspace" };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="en"><body>{children}</body></html>;
}
