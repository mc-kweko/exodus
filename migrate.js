const { Client } = require('pg');

// Supabase connection pooler (port 6543) — works through most firewalls
const configs = [
  'postgresql://postgres.ucgvxwsdtjfctasdrsyo:Umr+2xuad!Q7D4L@aws-0-eu-central-1.pooler.supabase.com:6543/postgres',
  'postgresql://postgres.ucgvxwsdtjfctasdrsyo:Umr+2xuad!Q7D4L@aws-0-eu-central-1.pooler.supabase.com:5432/postgres',
];

async function tryConnect(connStr) {
  const client = new Client({ connectionString: connStr, ssl: { rejectUnauthorized: false }, connectionTimeoutMillis: 8000 });
  try {
    await client.connect();
    return client;
  } catch (e) {
    return null;
  }
}

async function run() {
  let client = null;
  for (const c of configs) {
    process.stdout.write(`Trying ${c.split('@')[1]}... `);
    client = await tryConnect(c);
    if (client) { console.log('Connected!'); break; }
    console.log('Failed');
  }

  if (!client) {
    console.log('\nCannot reach Supabase Postgres from this network.');
    console.log('Run the following SQL manually in Supabase Dashboard → SQL Editor:\n');
    printManualSQL();
    return;
  }

  const migrations = [
    ['Add live_stream_url to churches',
      `ALTER TABLE public.churches ADD COLUMN IF NOT EXISTS live_stream_url text;`],
    ['Make admin_id nullable',
      `ALTER TABLE public.churches ALTER COLUMN admin_id DROP NOT NULL;`],
    ['Seed sample churches', `
      INSERT INTO public.churches (name, denomination, description, location_address, status)
      VALUES
        ('Namirembe Cathedral','Anglican','The mother church of the Church of Uganda.','Namirembe Hill, Kampala','verified'),
        ('Rubaga Cathedral','Catholic','The seat of the Archbishop of Kampala.','Rubaga Hill, Kampala','verified'),
        ('Watoto Church Kampala','Pentecostal','A vibrant multi-site church serving Kampala.','Kampala','verified'),
        ('Makerere Community Church','Evangelical','Serving the Makerere University community.','Makerere, Kampala','verified'),
        ('Kampala SDA Central Church','Seventh-day Adventist','Central Adventist congregation.','Kampala','verified')
      ON CONFLICT DO NOTHING;`],
  ];

  for (const [name, sql] of migrations) {
    process.stdout.write(`${name}... `);
    try {
      await client.query(sql);
      console.log('OK');
    } catch (e) {
      console.log(`SKIP (${e.message.split('\n')[0]})`);
    }
  }

  const { rows } = await client.query(`SELECT name, status FROM public.churches ORDER BY name`);
  console.log(`\n✓ ${rows.length} churches in DB:`);
  rows.forEach(r => console.log(`  - ${r.name} [${r.status}]`));

  await client.end();
  console.log('\nMigrations complete.');
}

function printManualSQL() {
  console.log('─'.repeat(60));
  console.log(`-- 1. Add live_stream_url column
ALTER TABLE public.churches ADD COLUMN IF NOT EXISTS live_stream_url text;

-- 2. Make admin_id nullable (allows seeding without a user)
ALTER TABLE public.churches ALTER COLUMN admin_id DROP NOT NULL;

-- 3. Seed sample churches
INSERT INTO public.churches (name, denomination, description, location_address, status)
VALUES
  ('Namirembe Cathedral','Anglican','The mother church of the Church of Uganda.','Namirembe Hill, Kampala','verified'),
  ('Rubaga Cathedral','Catholic','The seat of the Archbishop of Kampala.','Rubaga Hill, Kampala','verified'),
  ('Watoto Church Kampala','Pentecostal','A vibrant multi-site church serving Kampala.','Kampala','verified'),
  ('Makerere Community Church','Evangelical','Serving the Makerere University community.','Makerere, Kampala','verified'),
  ('Kampala SDA Central Church','Seventh-day Adventist','Central Adventist congregation.','Kampala','verified')
ON CONFLICT DO NOTHING;`);
  console.log('─'.repeat(60));
}

run().catch(e => { console.error(e.message); process.exit(1); });
