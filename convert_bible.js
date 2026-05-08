const fs = require('fs');
// Strip BOM if present
let rawText = fs.readFileSync('bible_kjv_raw.json', 'utf8');
if (rawText.charCodeAt(0) === 0xFEFF) rawText = rawText.slice(1);
const raw = JSON.parse(rawText);

const verses = [];
for (const book of raw) {
  for (let ci = 0; ci < book.chapters.length; ci++) {
    const chapter = book.chapters[ci];
    for (let vi = 0; vi < chapter.length; vi++) {
      // Strip {footnote} markers
      const text = chapter[vi].replace(/\{[^}]*\}/g, '').replace(/\s{2,}/g, ' ').trim();
      if (text.length > 0) {
        verses.push({
          b: book.name,
          c: ci + 1,
          v: vi + 1,
          t: text,
        });
      }
    }
  }
}

console.log(`Total verses: ${verses.length}`);
// Spot checks
const gen11 = verses.find(v => v.b === 'Genesis' && v.c === 1 && v.v === 1);
const jn316 = verses.find(v => v.b === 'John' && v.c === 3 && v.v === 16);
const ps231 = verses.find(v => v.b === 'Psalms' && v.c === 23 && v.v === 1);
console.log('Gen 1:1 -', gen11?.t.substring(0, 60));
console.log('John 3:16 -', jn316?.t.substring(0, 60));
console.log('Ps 23:1 -', ps231?.t.substring(0, 60));

const output = JSON.stringify({ translation: 'KJV', name: 'King James Version', language: 'en', verses });
fs.writeFileSync('assets/bible_kjv.json', output, 'utf8');
const mb = (fs.statSync('assets/bible_kjv.json').size / 1024 / 1024).toFixed(1);
console.log(`\nSaved assets/bible_kjv.json — ${mb} MB`);
