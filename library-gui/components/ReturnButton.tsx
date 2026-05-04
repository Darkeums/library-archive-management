'use client';

import { returnBook } from '@/lib/actions';

export default function ReturnButton({ borrowId }: { borrowId: number }) {
  return (
    <button 
      onClick={async () => {
        if (confirm("Are you sure this manuscript has been returned to the archives?")) {
          await returnBook(borrowId);
        }
      }}
      className="bg-[#2e7d32] text-white px-4 py-1 rounded-sm shadow-md hover:bg-[#1b5e20] font-sans text-xs uppercase tracking-tighter"
    >
      Mark Returned
    </button>
  );
}