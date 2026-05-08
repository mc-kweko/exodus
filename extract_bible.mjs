import { readFileSync, writeFileSync } from 'fs';
import { getDocument, GlobalWorkerOptions } from './node_modules/pdfjs-dist/legacy/build/pdf.mjs';

// workerSrc must be a string path or URL — use the worker file
GlobalWorkerOptions.workerSrc = new URL('./node_modules/pdfjs-dist/legacy/build/pdf.worker.mjs', import.meta.url).href;

const buf = new Uint8Array(readFileSync('CSB_Pew_Bible_2nd_Printing.pdf'));
console.log('Loaded PDF, parsing...');

const doc = await getDocument({
  data: buf,
  useWorkerFetch: false,
  isEvalSupported: false,
  useSystemFonts: true,
}).promise;

console.log(`Pages: ${doc.numPages}`);
let text = '';

for (let i = 1; i <= doc.numPages; i++) {
  if (i % 100 === 0) process.stdout.write(`\rPage ${i}/${doc.numPages}...`);
  const page = await doc.getPage(i);
  const content = await page.getTextContent();
  text += content.items.map(x => x.str).join(' ') + '\n';
}

console.log(`\nTotal chars: ${text.length}`);
writeFileSync('bible_raw.txt', text, 'utf8');
writeFileSync('bible_sample.txt', text.substring(0, 10000), 'utf8');
console.log('Saved bible_raw.txt and bible_sample.txt');
