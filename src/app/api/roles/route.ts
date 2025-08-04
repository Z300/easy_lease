// app/api/roles/route.ts
import { NextRequest, NextResponse } from 'next/server';
import db from '../../../../lib/db';

export async function POST(req: NextRequest) {
  try {
    const { description, userid_insert } = await req.json();

    const result = await db.query(
        'insert into public.roles (description, userid_insert)\
        select $1, $2\
        where not exists (\
            select id from public.roles where description = $3 and clock_timestamp() between dt_insert and dt_delete\
        ) returning *',
      [description, userid_insert, description]
    );

    if(result.rows.length == 0)
        return NextResponse.json({ error: 'Error while adding role ' + description + ', the role already exists' }, { status: 400 });
    return NextResponse.json(result.rows[0]);
  } catch (error) {
    console.error('Error while adding role data:', error);
    return NextResponse.json({ error: 'Error while adding role data' }, { status: 500 });
  }
}

export async function GET() {
  try {
    const result = await db.query(
      'select * from public.roles\
      where clock_timestamp() between dt_insert and dt_delete'
    );

    return NextResponse.json(result.rows);
  } catch (error) {
    console.error('Error while gathering roles data:', error);
    return NextResponse.json({ error: 'Error while gathering roles data' }, { status: 500 });
  }
}
