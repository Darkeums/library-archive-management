import { db } from '@/lib/db';

export default async function AuthorsPage() {
  // Querying the specific columns seen in your MySQL Workbench
  const [authors]: any = await db.execute('SELECT Author_ID, First_Name, Last_Name, Nationality FROM AUTHOR ORDER BY First_Name ASC');

  return (
    <main className="p-10 font-serif text-[#3e2723]">
      <div className="max-w-4xl mx-auto bg-[#fff9f0] border-8 border-[#3e2723] p-10 shadow-2xl">
        <h1 className="text-4xl font-bold mb-10 italic border-b-4 border-[#3e2723] pb-4 text-center underline decoration-double">
          Registry of Master Scribes
        </h1>
        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          {authors.map((a: any) => (
            <div key={a.Author_ID} className="p-6 border-2 border-[#d7ccc8] bg-white shadow-md hover:shadow-xl transition-all flex flex-col justify-center relative overflow-hidden">
              {/* Vertical "Stamp" for the ID */}
              <div className="absolute top-0 right-0 bg-[#3e2723] text-white px-3 py-1 text-xs font-sans uppercase tracking-tighter">
                ID: {a.Author_ID}
              </div>
              
              <span className="text-2xl font-bold italic text-[#2d1b18] mb-1">
                {a.First_Name} {a.Last_Name}
              </span>
              
              <span className="text-xs uppercase tracking-[0.2em] text-[#8d6e63] font-sans font-bold">
                Origin: {a.Nationality}
              </span>
            </div>
          ))}
        </div>
      </div>
    </main>
  );
}