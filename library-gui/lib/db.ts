import mysql from 'mysql2/promise';

// The 'export' keyword turns this file into a module
export const db = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  // Adding this helps with modern Next.js connections
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
});