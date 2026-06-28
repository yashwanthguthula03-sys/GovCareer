/**
 * GovCareer — build.js
 * ─────────────────────────────────────────────────────────────────────────────
 * Pipeline:
 *   1. Clean dist/
 *   2. Minify app.js  → terser  (compress + mangle — deters casual cloning)
 *   3. Minify style.css → clean-css
 *   4. Minify index.html → html-minifier-terser
 *   5. Copy data.json verbatim (it is fetched at runtime, not bundled)
 *
 * Run:  node build.js
 * Output: govcareer_web/dist/
 */

'use strict';

const fs       = require('fs');
const path     = require('path');
const fse      = require('fs-extra');
const { minify: terserMinify } = require('terser');
const CleanCSS = require('clean-css');
const { minify: htmlMinify }   = require('html-minifier-terser');

// ─── CONFIG ──────────────────────────────────────────────────────────────────
const SRC  = path.resolve(__dirname);
const DIST = path.resolve(__dirname, 'dist');

const TERSER_OPTIONS = {
  compress: {
    passes:         3,       // Multi-pass compression
    drop_console:   false,   // Keep console.error — useful for prod debugging
    drop_debugger:  true,
    pure_funcs:     [],
    unsafe_arrows:  true,
    booleans_as_integers: true,
  },
  mangle: {
    toplevel:  true,         // Renames top-level variables — deters cloning
    eval:      false,
    reserved:  [             // Keep public API names called from HTML attributes
      'openModal', 'closeModal', 'toggleBookmark', 'shareJob',
      'escHtml', 'safeUrl',
    ],
  },
  format: {
    comments:       false,   // Strip all comments from output
    ascii_only:     true,
    semicolons:     true,
  },
  sourceMap: false,          // No source maps in production dist
};

const CLEAN_CSS_OPTIONS = {
  level: {
    1: { specialComments: 0 },  // Strip all CSS comments
    2: { restructureRules: true, mergeAdjacentRules: true },
  },
};

const HTML_MINIFY_OPTIONS = {
  collapseWhitespace:            true,
  removeComments:                true,
  removeRedundantAttributes:     true,
  removeScriptTypeAttributes:    true,
  removeStyleLinkTypeAttributes: true,
  minifyCSS:                     false,  // CSS already minified externally
  minifyJS:                      false,  // JS already minified externally
  useShortDoctype:               true,
  sortAttributes:                true,
};

// ─── HELPERS ──────────────────────────────────────────────────────────────────
function log(emoji, label, detail = '') {
  const detail_str = detail ? `  (${detail})` : '';
  console.log(`  ${emoji}  ${label}${detail_str}`);
}

function sizeLabel(before, after) {
  const saved = (((before - after) / before) * 100).toFixed(1);
  return `${(before / 1024).toFixed(1)} KB → ${(after / 1024).toFixed(1)} KB, saved ${saved}%`;
}

// ─── BUILD ────────────────────────────────────────────────────────────────────
async function build() {
  console.log('\n🔨  GovCareer Build Pipeline\n' + '─'.repeat(48));
  const t0 = Date.now();

  // 1. Clean and recreate dist/
  fse.removeSync(DIST);
  fse.ensureDirSync(DIST);
  log('🗑️ ', 'Cleaned dist/');

  // 2. Minify JavaScript (terser with top-level mangle)
  const jsSrc = fs.readFileSync(path.join(SRC, 'app.js'), 'utf8');
  const jsResult = await terserMinify(jsSrc, TERSER_OPTIONS);
  if (jsResult.error) throw new Error(`Terser error: ${jsResult.error}`);
  fs.writeFileSync(path.join(DIST, 'app.js'), jsResult.code, 'utf8');
  log('⚡', 'app.js    → terser', sizeLabel(
    Buffer.byteLength(jsSrc),
    Buffer.byteLength(jsResult.code)
  ));

  // 3. Minify CSS (clean-css)
  const cssSrc = fs.readFileSync(path.join(SRC, 'style.css'), 'utf8');
  const cssResult = new CleanCSS(CLEAN_CSS_OPTIONS).minify(cssSrc);
  if (cssResult.errors.length) throw new Error(`CleanCSS errors: ${cssResult.errors}`);
  fs.writeFileSync(path.join(DIST, 'style.css'), cssResult.styles, 'utf8');
  log('🎨', 'style.css → clean-css', sizeLabel(
    Buffer.byteLength(cssSrc),
    Buffer.byteLength(cssResult.styles)
  ));

  // 4. Minify HTML (html-minifier-terser)
  const htmlSrc = fs.readFileSync(path.join(SRC, 'index.html'), 'utf8');
  const htmlMin = await htmlMinify(htmlSrc, HTML_MINIFY_OPTIONS);
  fs.writeFileSync(path.join(DIST, 'index.html'), htmlMin, 'utf8');
  log('📄', 'index.html → html-minifier', sizeLabel(
    Buffer.byteLength(htmlSrc),
    Buffer.byteLength(htmlMin)
  ));

  // 5. Copy data.json verbatim (runtime-fetched, not bundled)
  fse.copySync(path.join(SRC, 'data.json'), path.join(DIST, 'data.json'));
  const dataSize = (fs.statSync(path.join(DIST, 'data.json')).size / 1024).toFixed(1);
  log('📦', 'data.json → copied verbatim', `${dataSize} KB`);

  const elapsed = Date.now() - t0;
  console.log('\n' + '─'.repeat(48));
  console.log(`✅  Build complete in ${elapsed}ms → dist/\n`);
}

build().catch(err => {
  console.error('\n❌  Build failed:', err.message);
  process.exit(1);
});
