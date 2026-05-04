import { db } from '@/lib/db';

// Forces the page to fetch fresh data from MySQL on every visit 
// This ensures new fines show up immediately after a book is returned
export const dynamic = 'force-dynamic';

export default async function FinesPage() {
  // 1. Fetch fines joined with student data to get the Debtor IDs
  // Uses 'Amount_Due' to match your specific SQL schema
  const [fines]: any = await db.execute(`
    SELECT F.Fine_ID, F.Borrow_ID, F.Amount_Due, S.Student_ID
    FROM FINES F
    JOIN TRANSACTIONS T ON F.Borrow_ID = T.Borrow_ID
    JOIN STUDENT S ON T.Student_ID = S.Student_ID
    ORDER BY F.Fine_ID DESC
  `);

  // 2. Calculate the Cumulative Library Debt for the header stat
  const totalFines = fines.reduce((sum: number, fine: any) => sum + Number(fine.Amount_Due), 0);

  return (
    <main className="p-10 font-serif text-[#3e2723]">
      <div className="max-w-5xl mx-auto">
        <header className="mb-8 border-b-4 border-[#3e2723] pb-4">
          <h1 className="text-4xl font-bold italic underline decoration-double">Debt Ledger</h1>
          <p className="text-[#8d6e63] mt-2 italic">Records of outstanding and settled penance for the archives.</p>
        </header>

        {/* --- TOTAL STATS SECTION --- */}
        <div className="flex justify-center mb-10">
          <div className="bg-[#fff9f0] border-4 border-[#7f0000] p-6 shadow-lg text-center min-w-[300px]">
            <span className="block text-xs uppercase tracking-widest text-[#7f0000] mb-1">
              Cumulative Library Debt
            </span>
            <span className="text-4xl font-black text-[#7f0000]">
              ${totalFines.toFixed(2)}
            </span>
          </div>
        </div>

        {/* --- MAIN LEDGER TABLE --- */}
        <div className="bg-[#fff9f0] rounded-sm shadow-2xl p-8 border-8 border-[#3e2723] outline outline-2 outline-[#8d6e63]">
          <table className="w-full text-left border-collapse">
            <thead>
              <tr className="border-b-2 border-[#3e2723] text-[#5d4037] uppercase text-sm">
                <th className="py-4 px-2">Fine ID</th>
                <th className="py-4 px-2">Debtor</th> 
                <th className="py-4 px-2">Manuscript</th> 
                <th className="py-4 px-2 text-right">Amount</th>
              </tr>
            </thead>
            <tbody>
              {fines.length > 0 ? (
                fines.map((fine: any) => (
                  <tr key={fine.Fine_ID} className="border-b border-[#d7ccc8] hover:bg-[#f5ebe0] transition-colors">
                    <td className="py-4 px-2 font-mono text-sm">{fine.Fine_ID}</td>
                    {/* Debtor: Showing the Student ID */}
                    <td className="py-4 px-2 font-bold">{fine.Student_ID}</td> 
                    {/* Manuscript: Showing the Borrowing Reference */}
                    <td className="py-4 px-2 text-[#8d6e63] italic text-sm">Borrow #{fine.Borrow_ID}</td>
                    <td className="py-4 px-2 text-right font-bold text-[#7f0000]">
                      ${Number(fine.Amount_Due).toFixed(2)}
                    </td>
                  </tr>
                ))
              ) : (
                <tr>
                  <td colSpan={4} className="py-10 text-center italic text-[#8d6e63]">
                    The archives are currently free of all outstanding debts.
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      </div>
    </main>
  );
}