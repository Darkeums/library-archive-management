'use client';

import { usePathname, useRouter, useSearchParams } from 'next/navigation';

export default function SearchBar() {
  const searchParams = useSearchParams();
  const pathname = usePathname();
  const { replace } = useRouter();

  function handleSearch(term: string) {
    const params = new URLSearchParams(searchParams);
    if (term) {
      params.set('query', term);
    } else {
      params.delete('query');
    }
    replace(`${pathname}?${params.toString()}`);
  }

  return (
    <div className="mb-8">
      <input
        type="text"
        placeholder="Search the archives for a title..."
        className="w-full p-4 bg-[#fff9f0] border-4 border-[#3e2723] font-serif italic text-lg shadow-inner focus:outline-none focus:ring-2 focus:ring-amber-600"
        onChange={(e) => handleSearch(e.target.value)}
        defaultValue={searchParams.get('query')?.toString()}
      />
    </div>
  );
}