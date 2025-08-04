// lib/db.ts
import { Pool } from 'pg';

const pool = new Pool({
  user: 'easylease_user',
  host: 'localhost',
  database: 'easylease_db',
  password: 'easylease_pass',
  port: 15432,
});

export default pool;
