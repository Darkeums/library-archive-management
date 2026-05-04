import { db } from '@/lib/db';
import ReturnButton from '@/components/ReturnButton';

export default async function LibraryHome() {
  // Stats Query: Counts active loans and sums the Amount_Due from the FINES table
  const [stats]: any = await db.execute(`
    SELECT 
      (SELECT COUNT(*) FROM TRANSACTIONS WHERE Return_Date IS NULL) as active_loans,
      (SELECT SUM(Amount_Due) FROM FINES) as total_fines
  `);

  const [loans]: any = await db.execute(`
    SELECT T.Borrow_ID, S.First_Name, S.Last_Name, B.Title, T.Due_Date 
    FROM TRANSACTIONS T
    JOIN STUDENT S ON T.Student_ID = S.Student_ID
    JOIN IS_INVOLVED_IN I ON T.Borrow_ID = I.Borrow_ID
    JOIN BOOK B ON I.Book_ID = B.Book_ID
    WHERE T.Return_Date IS NULL
    ORDER BY T.Due_Date ASC
  `);

  return (
    <main className="p-10 font-serif text-[#3e2723]">
      <div className="max-w-5xl mx-auto">
        
        {/* STATS SECTION */}
        <div className="grid grid-cols-2 gap-8 mb-12">
          <div className="bg-[#fff9f0] border-4 border-[#3e2723] p-6 shadow-lg text-center">
            <span className="block text-xs uppercase tracking-widest text-[#8d6e63] mb-1">Pending Manuscripts</span>
            <span className="text-4xl font-black">{stats[0].active_loans || 0}</span>
          </div>
          <div className="bg-[#fff9f0] border-4 border-[#7f0000] p-6 shadow-lg text-center">
            <span className="block text-xs uppercase tracking-widest text-[#7f0000] mb-1">Total Outstanding Debt</span>
            <span className="text-4xl font-black text-[#7f0000]">
  ${stats[0].total_fines ? Number(stats[0].total_fines).toFixed(2) : '0.00'}
</span>
          </div>
        </div>

        {/* MAIN REGISTRY */}
        <div className="bg-[#fff9f0] rounded-sm shadow-2xl p-8 border-8 border-[#3e2723] outline outline-2 outline-[#8d6e63]">
          <h2 className="text-3xl font-bold italic mb-8 border-b-2 border-[#d7ccc8] pb-4">📜 Active Ledgers</h2>
          <table className="w-full text-left border-collapse">
            <thead>
              <tr className="border-b-2 border-[#3e2723] text-[#5d4037] uppercase text-sm">
                <th className="py-4 px-2">Patron</th>
                <th className="py-4 px-2">Title</th>
                <th className="py-4 px-2">Deadline</th>
                <th className="py-4 px-2 text-right">Action</th>
              </tr>
            </thead>
            <tbody>
              {loans.map((loan: any, i: number) => (
                <tr key={i} className="border-b border-[#d7ccc8] hover:bg-[#efe5d1]">
                  <td className="py-5 px-2 font-bold">{loan.First_Name} {loan.Last_Name}</td>
                  <td className="py-5 px-2 italic">{loan.Title}</td>
                  <td className="py-5 px-2 font-mono text-red-700 font-bold">{new Date(loan.Due_Date).toLocaleDateString()}</td>
                  <td className="py-5 px-2 text-right">
                    <ReturnButton borrowId={loan.Borrow_ID} />
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </main>
  );
}