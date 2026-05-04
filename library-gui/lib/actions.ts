'use server'
import { db } from './db';
import { revalidatePath } from 'next/cache';

export async function returnBook(borrowId: number) {
  // 1. Run the update to set the Return_Date to today
  await db.execute(
    'UPDATE TRANSACTIONS SET Return_Date = CURDATE() WHERE Borrow_ID = ?',
    [borrowId]
  );

  // 2. Refresh the Home/Registry page
  revalidatePath('/');
  
  // 3. ADD THIS: Refresh the Debt Ledger page so the new fine shows up
  revalidatePath('/fines');
}