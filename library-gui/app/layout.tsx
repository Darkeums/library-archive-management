import './globals.css';
import type { Metadata } from "next";

// This sets the name of the tab in your browser
export const metadata: Metadata = {
  title: "Vintage Library Archives",
  description: "Senior Project 2026 - Library Management System",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body className="bg-[#f4ecd8] antialiased">
        <nav className="bg-[#3e2723] text-[#f4ecd8] p-5 shadow-2xl font-serif border-b-4 border-[#8d6e63]">
          <div className="max-w-5xl mx-auto flex justify-between items-center">
            <span className="font-bold italic text-2xl border-b-2 border-amber-600">The Archives</span>
            <div className="space-x-10 text-xs uppercase tracking-[0.2em] font-bold">
              <a href="/" className="hover:text-amber-400 transition">Registry</a>
              <a href="/authors" className="hover:text-amber-400 transition">Scribes</a>
              <a href="/fines" className="hover:text-amber-400 transition text-red-400">Debt Ledger</a>
              <a href="/books" className="hover:text-amber-400 transition">Manuscripts</a>
            </div>
          </div>
        </nav>
        {children}
      </body>
    </html>
  );
}