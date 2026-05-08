import('pdfjs-dist/legacy/build/pdf.mjs').then(async (pdfjsLib) => {
  pdfjsLib.GlobalWorkerOptions.workerSrc = '';
  const fs = require('fs');
  const buf = new Uint8Array(fs.readFileSync('CSB_Pew_Bible_2nd_Printing.pdf'));
  const doc = await pdfjsLib.getDocument({ data: buf, useWorkerFetch: false, isEvalSupported: false, useSystemFonts: true }).promise;
  console.log(`Pages: ${doc.numPages}`);
  let fullText = '';
  for (let i = 1; i <= doc.numPages; i++) {
    if (i % 50 === 0) process.stdout.write(`\rPage ${i}/${doc.numPages}...`);
    const page = await doc.getPage(i);
    const content = await page.getTextContent();
    const pageText = content.items.map(item => item.str).join(' ') + '\n';
    fullText += pageText;
  }
  console.log(`\nTotal chars: ${fullText.length}`);
  fs.writeFileSync('bible_raw.txt', fullText, 'utf8');
  fs.writeFileSync('bible_sample.txt', fullText.substring(0, 8000), 'utf8');
  console.log('Done.');
}).catch(e => console.error(e.message));
