const https = require('https');

const SERVICE_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVjZ3Z4d3NkdGpmY3Rhc2Ryc3lvIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc3ODIxNzcxMSwiZXhwIjoyMDkzNzkzNzExfQ.1cKTb_sBYPjb0ysQcrJNTRRV19yQ-HYWJV1ebS5_ZYA';
const ANON_KEY   = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVjZ3Z4d3NkdGpmY3Rhc2Ryc3lvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgyMTc3MTEsImV4cCI6MjA5Mzc5MzcxMX0.hacx9g1gPgZCcgFXSSu7EuIw7HUkqo0JPduvCr4PRr0';

function req(method, path, key, body) {
  return new Promise((resolve, reject) => {
    const data = body ? JSON.stringify(body) : null;
    const r = https.request({
      hostname: 'ucgvxwsdtjfctasdrsyo.supabase.co',
      path, method,
      headers: {
        'apikey': key,
        'Authorization': `Bearer ${key}`,
        'Content-Type': 'application/json',
        ...(data ? { 'Content-Length': Buffer.byteLength(data) } : {}),
      },
    }, (res) => {
      let b = '';
      res.on('data', c => b += c);
      res.on('end', () => {
        try { resolve({ status: res.statusCode, data: JSON.parse(b) }); }
        catch { resolve({ status: res.statusCode, data: b }); }
      });
    });
    req.on('error', reject);
    if (data) r.write(data);
    r.end();
  });
}

function get(path, key) {
  return new Promise((resolve, reject) => {
    const r = https.request({
      hostname: 'ucgvxwsdtjfctasdrsyo.supabase.co',
      path, method: 'GET',
      headers: { 'apikey': key, 'Authorization': `Bearer ${key}` },
    }, (res) => {
      let b = '';
      res.on('data', c => b += c);
      res.on('end', () => {
        try { resolve({ status: res.statusCode, data: JSON.parse(b) }); }
        catch { resolve({ status: res.statusCode, data: b }); }
      });
    });
    r.on('error', reject);
    r.end();
  });
}

async function run() {
  // 1. churches with anon (no auth token) — tests the select policy
  const anon = await get('/rest/v1/churches?select=id,name&limit=1', ANON_KEY);
  console.log('churches (anon):', anon.status, JSON.stringify(anon.data).substring(0,120));

  // 2. churches with service key — bypasses RLS entirely
  const svc  = await get('/rest/v1/churches?select=id,name&limit=1', SERVICE_KEY);
  console.log('churches (svc): ', svc.status,  JSON.stringify(svc.data).substring(0,120));

  // 3. memberships with service key — check what columns exist
  const mem  = await get('/rest/v1/memberships?select=*&limit=1', SERVICE_KEY);
  console.log('memberships (svc):', mem.status, JSON.stringify(mem.data).substring(0,200));

  // 4. Try to read pg_policies via service role with Accept-Profile header
  const pol  = await get('/rest/v1/pg_policies?select=tablename,policyname,qual&schemaname=eq.public&tablename=in.(churches,memberships)&order=tablename', SERVICE_KEY);
  console.log('\npg_policies:', pol.status, JSON.stringify(pol.data).substring(0,500));
}

run().catch(e => console.error(e.message));
