/**
 * Watch dashbud/ for .md changes and re-run build-docs.sh automatically.
 * Runs as a background process alongside `astro dev`.
 */
import { watch } from 'fs';
import { execSync } from 'child_process';
import { resolve, dirname } from 'path';
import { fileURLToPath } from 'url';

const __dirname = dirname(fileURLToPath(import.meta.url));
const watchDir = resolve(__dirname, 'dashbud');
let debounce = null;

function sync() {
  try {
    execSync('bash build-docs.sh', { cwd: __dirname, stdio: 'pipe' });
    console.log('[watch-sync] Docs synced');
  } catch (e) {
    console.error('[watch-sync] Sync failed:', e.message);
  }
}

watch(watchDir, { recursive: true }, (event, filename) => {
  if (!filename?.endsWith('.md')) return;
  clearTimeout(debounce);
  debounce = setTimeout(sync, 300);
});

console.log('[watch-sync] Watching dashbud/ for .md changes...');
