'use server'
import { db } from './db';
import { revalidatePath } from 'next/cache';

export async function returnBook(borrowId: number) {
  await db.execute(
    'UPDATE TRANSACTIONS SET Return_Date = CURDATE() WHERE Borrow_ID = ?',
    [borrowId]
  );

  revalidatePath('/');
  
  revalidatePath('/fines');
}