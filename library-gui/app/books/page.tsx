import { db } from '@/lib/db';
import SearchBar from '@/components/SearchBar';

export default async function BooksPage({
  searchParams,
}: {
  searchParams?: Promise<{ query?: string }>;
}) {
  const query = (await searchParams)?.query || '';

  // Updated SQL to use 'Year_Published' from your screenshot
  const [books]: any = await db.execute(
    `SELECT Book_ID, Title, Genre, Year_Published 
     FROM BOOK 
     WHERE Title LIKE ? 
     ORDER BY Title ASC`,
    [`%${query}%`]
  );

  return (
    <main className="p-10 font-serif text-[#3e2723]">
      <div className="max-w-5xl mx-auto">
        <header className="mb-8 border-b-4 border-[#3e2723] pb-4">
          <h1 className="text-4xl font-bold italic underline decoration-double">The Great Collection</h1>
          <p className="text-[#8d6e63] mt-2 italic">Official Manuscript Ledger for the Beirut Campus Archives.</p>
        </header>

        <SearchBar />

        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          {books.length > 0 ? (
            books.map((book: any) => (
              <div key={book.Book_ID} className="bg-[#fff9f0] border-2 border-[#3e2723] p-6 shadow-md hover:shadow-xl transition-all relative">
                <div className="absolute top-2 right-2 text-[10px] uppercase font-sans font-bold bg-[#3e2723] text-white px-2 py-1">
                  REF: {book.Book_ID}
                </div>
                <h3 className="text-xl font-bold mb-2 uppercase tracking-tight leading-tight">{book.Title}</h3>
                <div className="flex justify-between items-end border-t border-[#d7ccc8] pt-2 mt-4 text-sm italic text-[#8d6e63]">
                  <span>Genre: {book.Genre}</span>
                  {/* Updated to match the database column name */}
                  <span>Published: {book.Year_Published}</span>
                </div>
              </div>
            ))
          ) : (
            <p className="col-span-2 text-center py-20 italic border-2 border-dashed border-[#8d6e63]">
              No manuscripts match your search criteria in these archives.
            </p>
          )}
        </div>
      </div>
    </main>
  );
}