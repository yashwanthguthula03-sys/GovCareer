/**
 * GovCareer — app.js  (Production Hardened — Day 3 Sprint Final)
 *
 * Security: Zero-dependency XSS sanitization via escHtml() + safeUrl().
 * Architecture: Designed for Phase 2 migration to Supabase REST + Flutter.
 *
 * Handles: data fetching, card rendering, search (debounced),
 * filter, modal, skeleton loader, bookmarks, share API
 */

// ─── XSS SANITIZER ───────────────────────────────────────────────────────────
/**
 * Escapes the OWASP Top 5 HTML entities before injecting into innerHTML.
 * MUST be applied to every raw data value that touches the DOM.
 *
 * @param {*} str - Raw value from JSON (any type; non-strings coerced safely)
 * @returns {string} HTML-entity-escaped string, safe for innerHTML injection
 */
function escHtml(str) {
  if (str === null || str === undefined) return '';
  return String(str)
    .replace(/&/g, '&amp;')   // First — prevents double-escaping downstream
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

/**
 * Validates that a URL uses an allowed protocol (http/https only).
 * Prevents javascript: URI execution. Returns '#' for any invalid input.
 *
 * ⚠️  NEVER use safeUrl() alone in an href="" attribute.
 *     Always compose as: escHtml(safeUrl(url))
 *
 * Attack vector without escHtml:
 *   Input:  http://legit.com/" onmouseover="evil()"
 *   safeUrl passes it (starts with http), but the unescaped quote
 *   breaks the href="" attribute and injects an event handler.
 *
 * @param {string|null} url - Raw URL from JSON feed
 * @returns {string} A structurally valid http/https URL, or '#'
 */
function safeUrl(url) {
  if (!url) return '#';
  return /^https?:\/\//i.test(url.trim()) ? url.trim() : '#';
}

// ─── STATE ───────────────────────────────────────────────────────────────────
let allJobs      = [];
let filteredJobs = [];
let savedJobs    = JSON.parse(localStorage.getItem('govcareer_bookmarks')) || [];

// ─── DOM REFS ────────────────────────────────────────────────────────────────
const jobsGrid      = document.getElementById('jobsGrid');
const emptyState    = document.getElementById('emptyState');
const resultsCount  = document.getElementById('resultsCount');
const searchInput   = document.getElementById('searchInput');
const searchClear   = document.getElementById('searchClear');
const filterDept    = document.getElementById('filterDept');
const filterState   = document.getElementById('filterState');
const filterStatus  = document.getElementById('filterStatus');
const filterReset   = document.getElementById('filterReset');
const statTotal     = document.getElementById('statTotal');
const statOpen      = document.getElementById('statOpen');
const statExpected  = document.getElementById('statExpected');
const modalBackdrop = document.getElementById('modalBackdrop');
const modalBody     = document.getElementById('modalBody');
const modalClose    = document.getElementById('modalClose');
const hamburger     = document.getElementById('hamburger');
const navLinks      = document.getElementById('navLinks');

// ─── BOOT ────────────────────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
  renderSkeletons(6);
  loadJobs();
  bindEvents();
});

// ─── DATA LOADING ─────────────────────────────────────────────────────────────
/**
 * Phase 1: Loads from local data.json.
 *
 * Phase 2 migration — replace fetch() with Supabase PostgREST:
 *
 *   const res = await fetch(
 *     `${SUPABASE_URL}/rest/v1/notifications?status=eq.PUBLISHED&order=last_date.asc`,
 *     { headers: {
 *         'apikey': SUPABASE_ANON_KEY,
 *         'Authorization': `Bearer ${SUPABASE_ANON_KEY}`
 *     }}
 *   );
 *
 * Everything below the fetch() call is identical — schema maps 1:1.
 * See phase2_architecture_transition.md for the full field mapping table.
 */
async function loadJobs() {
  try {
    const res = await fetch('data.json');
    if (!res.ok) throw new Error('Failed to fetch data.json');

    allJobs      = await res.json();
    filteredJobs = [...allJobs];

    updateStats(allJobs);
    renderCards(filteredJobs);
  } catch (err) {
    console.error('GovCareer: data load error —', err);
    jobsGrid.innerHTML = `
      <div class="empty-state" style="grid-column:1/-1">
        <div class="empty-icon">⚠️</div>
        <h3>Could not load jobs</h3>
        <p>Make sure data.json is in the same folder as index.html.</p>
      </div>`;
  }
}

// ─── SKELETON LOADER ──────────────────────────────────────────────────────────
function renderSkeletons(n) {
  jobsGrid.innerHTML = Array.from({ length: n }, () => `
    <div class="skeleton-card">
      <div style="display:flex;justify-content:space-between">
        <div class="skeleton" style="height:22px;width:90px"></div>
        <div class="skeleton" style="height:22px;width:70px"></div>
      </div>
      <div class="skeleton" style="height:20px;width:75%;margin-top:10px"></div>
      <div class="skeleton" style="height:14px;width:55%;margin-top:8px"></div>
      <div style="display:flex;gap:8px;margin-top:14px">
        <div class="skeleton" style="height:24px;width:80px"></div>
        <div class="skeleton" style="height:24px;width:80px"></div>
      </div>
      <div style="display:flex;justify-content:space-between;padding-top:14px;margin-top:14px;border-top:1px solid #E5E9F0">
        <div class="skeleton" style="height:14px;width:110px"></div>
        <div class="skeleton" style="height:30px;width:80px"></div>
      </div>
    </div>
  `).join('');
}

// ─── RENDER CARDS ─────────────────────────────────────────────────────────────
// Security: ALL user-supplied fields pass through escHtml() before DOM injection.
function renderCards(jobs) {
  if (jobs.length === 0) {
    jobsGrid.innerHTML = '';
    emptyState.hidden  = false;
    resultsCount.textContent = '0 results';
    return;
  }

  emptyState.hidden = true;
  resultsCount.textContent = `${jobs.length} notification${jobs.length !== 1 ? 's' : ''}`;

  jobsGrid.innerHTML = jobs.map(job => {
    const statusClass  = statusToClass(job.status);
    const deadlineInfo = formatDeadline(job.deadline);
    const isUrgent     = deadlineInfo.daysLeft !== null && deadlineInfo.daysLeft <= 5;
    const isBookmarked = savedJobs.includes(job.id);
    const criteria     = job.eligibility_criteria || [];

    return `
      <article
        class="job-card"
        style="--accent-color: ${escHtml(job.accentColor || 'var(--navy)')}"
        onclick="openModal(${Number(job.id)})"
        role="button"
        tabindex="0"
        aria-label="View details for ${escHtml(job.title)}"
        onkeydown="if(event.key==='Enter'||event.key===' ')openModal(${Number(job.id)})"
      >
        <div class="card-top">
          <span class="dept-badge">${escHtml(job.department)}</span>
          <span class="status-badge ${escHtml(statusClass)}">${escHtml(job.status)}</span>
        </div>

        <div>
          <h3 class="card-title">${escHtml(job.title)}</h3>
          <p class="card-org">${escHtml(job.organization)}</p>
        </div>

        <div class="card-meta">
          <span class="meta-item">
            ${icons.users}
            <strong>${escHtml(formatNumber(job.vacancies || 0))}</strong>&nbsp;vacancies
          </span>
          <span class="meta-item">
            ${icons.money}
            <strong>${escHtml(job.salary) || 'TBA'}</strong>
          </span>
          <span class="meta-item">
            ${icons.location}
            ${escHtml(job.state) || 'All India'}
          </span>
        </div>

        <div class="card-eligibility">
          ${criteria.slice(0, 2).map(c => {
            const label = c.split(':')[0].trim();
            return `<span class="elig-tag">${escHtml(label)}</span>`;
          }).join('')}
          ${criteria.length > 2 ? `<span class="elig-tag">+${criteria.length - 2} more</span>` : ''}
        </div>

        <div class="card-footer">
          <div class="deadline-wrap ${isUrgent ? 'urgent' : ''}">
            Last date:&nbsp;
            <span class="deadline-date">
              ${escHtml(deadlineInfo.label)}
              ${isUrgent && deadlineInfo.daysLeft > 0 ? `(${deadlineInfo.daysLeft}d left)` : ''}
            </span>
          </div>
          <button class="card-apply-btn" onclick="event.stopPropagation(); openModal(${Number(job.id)})">
            View Details
          </button>
        </div>

        <button
          class="bookmark-btn"
          aria-label="${isBookmarked ? 'Remove bookmark' : 'Bookmark job'}"
          style="position:absolute; top:20px; right:20px; background:none; border:none; cursor:pointer; font-size:18px; z-index:2; padding:4px;"
          onclick="event.stopPropagation(); toggleBookmark(${Number(job.id)})"
        >
          ${isBookmarked ? '❤️' : '🤍'}
        </button>
      </article>
    `;
  }).join('');
}

// ─── MODAL ────────────────────────────────────────────────────────────────────
// Security summary:
//   • escHtml()            — entity-escapes all text fields
//   • escHtml(safeUrl())   — protocol check + attribute-breakout prevention on href
function openModal(id) {
  const job = allJobs.find(j => j.id === id);
  if (!job) return;

  const deadlineInfo = formatDeadline(job.deadline);
  const criteria     = job.eligibility_criteria || [];

  modalBody.innerHTML = `
    <p class="modal-dept">${escHtml(job.department)} · ${escHtml(job.state) || 'All India'}</p>
    <h2 class="modal-title">${escHtml(job.title)}</h2>
    <p class="modal-org">${escHtml(job.organization)}</p>

    <div class="modal-section">
      <h4>Key Details</h4>
      <div class="modal-grid">
        <div class="modal-stat">
          <label>Total Vacancies</label>
          <span>${escHtml(formatNumber(job.vacancies || 0))}</span>
        </div>
        <div class="modal-stat">
          <label>Pay Scale</label>
          <span>${escHtml(job.salary) || 'TBA'}</span>
        </div>
        <div class="modal-stat">
          <label>Application Deadline</label>
          <span>${escHtml(deadlineInfo.label)}</span>
        </div>
        <div class="modal-stat">
          <label>Exam / Event Date</label>
          <span>${job.examDate ? escHtml(formatDate(job.examDate)) : 'TBA'}</span>
        </div>
      </div>
    </div>

    <div class="modal-section">
      <h4>Eligibility Criteria</h4>
      <div class="modal-elig-list">
        ${criteria.map(c => `<div class="modal-elig-item">${escHtml(c)}</div>`).join('')}
      </div>
    </div>

    <div style="display:flex; gap:10px; margin-top:20px;">
      <a
        href="${escHtml(safeUrl(job.officialLink))}"
        target="_blank"
        rel="noopener noreferrer"
        class="modal-apply-btn"
        style="flex: 1;"
        onclick="event.stopPropagation()"
      >
        Apply on Official Website →
      </a>
      <button
        onclick="shareJob(${Number(job.id)})"
        class="modal-apply-btn"
        style="background: var(--surface); color: var(--navy); border: 2px solid var(--navy); width: auto; padding: 0 20px;"
      >
        🔗 Share
      </button>
    </div>
    <p class="modal-disclaimer">
      GovCareer redirects you to the official portal. We do not host application forms.
      Always verify notification details before applying.
    </p>
  `;

  modalBackdrop.hidden         = false;
  document.body.style.overflow = 'hidden';
  modalClose.focus();
}

function closeModal() {
  modalBackdrop.hidden         = true;
  document.body.style.overflow = '';
}

// ─── SEARCH, FILTER & BOOKMARKS ───────────────────────────────────────────────
function applyFilters() {
  const q      = searchInput.value.trim().toLowerCase();
  const dept   = filterDept.value;
  const state  = filterState.value;
  const status = filterStatus.value;

  filteredJobs = allJobs.filter(job => {
    const criteria   = job.eligibility_criteria || [];
    const matchQuery = !q || [
      job.title, job.organization, job.department,
      job.state, job.salary, ...criteria
    ].some(field => (field || '').toLowerCase().includes(q));

    const matchDept   = !dept   || job.department === dept;
    const matchState  = !state  || job.state === state;
    const matchStatus = !status || job.status === status;

    return matchQuery && matchDept && matchState && matchStatus;
  });

  renderCards(filteredJobs);
}

function resetFilters() {
  searchInput.value  = '';
  filterDept.value   = '';
  filterState.value  = '';
  filterStatus.value = '';
  searchClear.classList.remove('visible');
  filteredJobs = [...allJobs];
  renderCards(filteredJobs);
}

function toggleBookmark(id) {
  if (savedJobs.includes(id)) {
    savedJobs = savedJobs.filter(jobId => jobId !== id);
  } else {
    savedJobs.push(id);
  }
  localStorage.setItem('govcareer_bookmarks', JSON.stringify(savedJobs));
  renderCards(filteredJobs);
}

async function shareJob(id) {
  const job = allJobs.find(j => j.id === id);
  if (!job) return;

  const shareData = {
    title: `GovCareer - ${job.title}`,
    text:  `Check out the eligibility details for ${job.organization} - ${job.title} on GovCareer.`,
    url:   safeUrl(job.officialLink) !== '#' ? job.officialLink : window.location.href,
  };

  if (navigator.share) {
    try   { await navigator.share(shareData); }
    catch { console.log('Share canceled or blocked'); }
  } else {
    try {
      await navigator.clipboard.writeText(`${shareData.text} Link: ${shareData.url}`);
      alert('Notification link copied to your clipboard!');
    } catch (err) {
      console.error('Clipboard copy failed', err);
    }
  }
}

// ─── UTILS & STATS ────────────────────────────────────────────────────────────
function debounce(func, wait) {
  let timeout;
  return function executedFunction(...args) {
    const later = () => { clearTimeout(timeout); func(...args); };
    clearTimeout(timeout);
    timeout = setTimeout(later, wait);
  };
}

function updateStats(jobs) {
  const open     = jobs.filter(j => j.status === 'Open').length;
  const expected = jobs.filter(j => j.status === 'Expected').length;
  animateCount(statTotal,    0, jobs.length, 600);
  animateCount(statOpen,     0, open,        700);
  animateCount(statExpected, 0, expected,    800);
}

function animateCount(el, from, to, duration) {
  const start = performance.now();
  function step(now) {
    const progress = Math.min((now - start) / duration, 1);
    el.textContent = Math.floor(progress * (to - from) + from);
    if (progress < 1) requestAnimationFrame(step);
  }
  requestAnimationFrame(step);
}

function statusToClass(status) {
  const map = {
    'Open':         'status-open',
    'Closing Soon': 'status-closing',
    'Expected':     'status-expected',
  };
  return map[status] || 'status-expected';
}

function formatNumber(n) {
  return typeof n === 'number' ? n.toLocaleString('en-IN') : n;
}

function formatDate(dateStr) {
  const d = new Date(dateStr);
  return d.toLocaleDateString('en-IN', { day: 'numeric', month: 'short', year: 'numeric' });
}

function formatDeadline(dateStr) {
  if (!dateStr) return { label: 'TBA', daysLeft: null };
  const d     = new Date(dateStr);
  const today = new Date();
  const diff  = Math.ceil((d - today) / (1000 * 60 * 60 * 24));
  return { label: formatDate(dateStr), daysLeft: diff };
}

// ─── INLINE SVG ICONS ────────────────────────────────────────────────────────
// Static markup — no user data, no escaping needed.
const icons = {
  users:    `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="14" height="14"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></svg>`,
  money:    `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="14" height="14"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>`,
  location: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="14" height="14"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>`,
};

// ─── EVENTS ───────────────────────────────────────────────────────────────────
function bindEvents() {
  const debouncedSearch = debounce(applyFilters, 250);

  searchInput.addEventListener('input', () => {
    searchClear.classList.toggle('visible', searchInput.value.length > 0);
    debouncedSearch();
  });

  searchClear.addEventListener('click', () => {
    searchInput.value = '';
    searchClear.classList.remove('visible');
    applyFilters();
    searchInput.focus();
  });

  filterDept.addEventListener('change',   applyFilters);
  filterState.addEventListener('change',  applyFilters);
  filterStatus.addEventListener('change', applyFilters);
  filterReset.addEventListener('click',   resetFilters);

  modalClose.addEventListener('click', closeModal);
  modalBackdrop.addEventListener('click', e => {
    if (e.target === modalBackdrop) closeModal();
  });

  document.addEventListener('keydown', e => {
    if (e.key === 'Escape' && !modalBackdrop.hidden) closeModal();
  });

  hamburger.addEventListener('click', () => {
    const isOpen = navLinks.classList.toggle('open');
    hamburger.setAttribute('aria-expanded', isOpen);
  });

  navLinks.querySelectorAll('a').forEach(link => {
    link.addEventListener('click', () => {
      navLinks.classList.remove('open');
      hamburger.setAttribute('aria-expanded', false);
    });
  });
}
