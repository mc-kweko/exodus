const fs = require('fs');

const BOOK_NAMES = [
  'Genesis','Exodus','Leviticus','Numbers','Deuteronomy','Joshua','Judges','Ruth',
  '1 Samuel','2 Samuel','1 Kings','2 Kings','1 Chronicles','2 Chronicles',
  'Ezra','Nehemiah','Esther','Job','Psalms','Proverbs','Ecclesiastes','Song of Songs',
  'Isaiah','Jeremiah','Lamentations','Ezekiel','Daniel','Hosea','Joel','Amos',
  'Obadiah','Jonah','Micah','Nahum','Habakkuk','Zephaniah','Haggai','Zechariah','Malachi',
  'Matthew','Mark','Luke','John','Acts','Romans',
  '1 Corinthians','2 Corinthians','Galatians','Ephesians','Philippians','Colossians',
  '1 Thessalonians','2 Thessalonians','1 Timothy','2 Timothy','Titus','Philemon',
  'Hebrews','James','1 Peter','2 Peter','1 John','2 John','3 John','Jude','Revelation',
];

// Normalise: remove all spaces and non-alphanumeric, lowercase
const norm = s => s.toLowerCase().replace(/[^a-z0-9]/g, '');

// Build map: normalised -> canonical
const bookMap = new Map(BOOK_NAMES.map(b => [norm(b), b]));

// Clean syllable-break spaces inserted by typesetter
// Syllable breaks = exactly 1 space between letters: "be gin ning" -> "beginning"
// Word boundaries = 2+ spaces: "In   the" -> "In the"
function cleanSyllables(text) {
  // Step 1: protect word boundaries (2+ spaces) with a placeholder
  let t = text.replace(/ {2,}/g, '\x00');
  // Step 2: merge single-space syllable breaks between letters
  for (let i = 0; i < 8; i++) t = t.replace(/([A-Za-z])\x00([a-z])/g, '$1$2');
  // Step 3: also merge single spaces between letters (true syllable breaks)
  for (let i = 0; i < 8; i++) t = t.replace(/([A-Za-z]) ([a-z])/g, '$1$2');
  // Step 4: handle hyphen-space breaks: "in - quired" -> "inquired"
  t = t.replace(/([a-z]) - ([a-z])/g, '$1$2');
  // Step 5: restore placeholders as single spaces
  t = t.replace(/\x00/g, ' ');
  return t;
}

// Remove footnote superscript markers: isolated single lowercase letters
function removeFootnotes(text) {
  return text
    .replace(/ [a-z] (?=[A-Z"'\u201C\u2018])/g, ' ')  // before capital/quote
    .replace(/ [a-z]$/g, '')                             // at end
    .replace(/\s{2,}/g, ' ')
    .trim();
}

function parse(rawText) {
  const lines = rawText.split('\n');
  const verses = [];
  const seenBooks = new Set();

  let currentBook = null;
  let currentChapter = 0;
  let currentVerse = 0;
  let verseText = '';

  const flushVerse = () => {
    if (currentBook && currentChapter > 0 && currentVerse > 0 && verseText.trim().length > 3) {
      const text = removeFootnotes(verseText.trim());
      if (text.length > 3) verses.push({ book: currentBook, chapter: currentChapter, verse: currentVerse, text });
    }
    verseText = '';
  };

  for (const rawLine of lines) {
    if (!rawLine.trim()) continue;

    // ── Step 1: detect book header on RAW line (before syllable cleaning) ──
    // Try first 1, 2, or 3 raw tokens as book name candidate
    const rawTokens = rawLine.trim().split(/\s+/);
    let bookFound = null;
    let skipTokens = 0;

    for (let wlen = 1; wlen <= Math.min(6, rawTokens.length); wlen++) {
      const candidate = norm(rawTokens.slice(0, wlen).join(''));
      if (bookMap.has(candidate)) {
        const bookName = bookMap.get(candidate);
        if (!seenBooks.has(bookName)) {
          bookFound = bookName;
          skipTokens = wlen;
          break;
        }
      }
    }

    if (bookFound) {
      flushVerse();
      currentBook = bookFound;
      currentChapter = 0;
      currentVerse = 0;
      seenBooks.add(bookFound);
    }

    if (!currentBook) continue;

    // ── Step 2: clean syllables on the content portion ──
    const contentRaw = skipTokens > 0 ? rawTokens.slice(skipTokens).join(' ') : rawLine.trim();
    const line = cleanSyllables(contentRaw).replace(/\s{2,}/g, ' ').trim();

    // ── Step 3: tokenise and parse verse numbers ──
    const tokens = line.split(/\s+/).filter(Boolean);

    for (let i = 0; i < tokens.length; i++) {
      const tok = tokens[i];
      const isNum = /^\d+$/.test(tok);
      const num = isNum ? parseInt(tok, 10) : NaN;

      if (isNum && num >= 1 && num <= 200) {
        if (currentChapter === 0) {
          // First number = chapter 1 (verse numbers start after)
          currentChapter = 1;
          continue;
        }
        if (currentVerse === 0 && num === 1) {
          currentVerse = 1;
          continue;
        }
        if (num === currentVerse + 1) {
          flushVerse();
          currentVerse = num;
          continue;
        }
        if (num === 1 && currentVerse > 1) {
          // New chapter
          flushVerse();
          currentChapter++;
          currentVerse = 1;
          continue;
        }
        // Otherwise it's part of verse text (e.g. "40 years")
        verseText += ' ' + tok;
      } else {
        verseText += ' ' + tok;
      }
    }
  }
  flushVerse();
  return verses;
}

console.log('Reading...');
const raw = fs.readFileSync('bible_raw.txt', 'utf8');
console.log('Parsing...');
const verses = parse(raw);

// Stats
const bookCounts = {};
for (const v of verses) bookCounts[v.book] = (bookCounts[v.book] || 0) + 1;
const booksFound = Object.keys(bookCounts).length;
console.log(`\nTotal verses: ${verses.length} | Books: ${booksFound}/66`);

// Key verse checks
const checks = [
  ['Genesis',1,1], ['Genesis',1,2], ['Exodus',1,1], ['Psalms',23,1],
  ['John',3,16], ['Romans',8,28], ['Revelation',22,21],
];
console.log('\nKey verse checks:');
for (const [b,c,v] of checks) {
  const found = verses.find(x => x.book===b && x.chapter===c && x.verse===v);
  console.log(`  ${b} ${c}:${v} — ${found ? found.text.substring(0,90) : 'NOT FOUND'}`);
}

const missing = BOOK_NAMES.filter(b => !bookCounts[b]);
if (missing.length) console.log('\nMissing:', missing.join(', '));

// Save
fs.writeFileSync('bible_csb.json', JSON.stringify({
  translation: 'CSB', name: 'Christian Standard Bible',
  language: 'en', copyright: '© 2017 Holman Bible Publishers', verses,
}), 'utf8');
const mb = (fs.statSync('bible_csb.json').size / 1024 / 1024).toFixed(1);
console.log(`\nSaved bible_csb.json — ${mb} MB, ${verses.length} verses`);
