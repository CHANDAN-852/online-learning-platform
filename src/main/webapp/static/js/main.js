/**
 * main.js — LearnHub frontend JS
 * Handles: DOM manipulation, event handling, localStorage persistence,
 *          search enhancements, flash message auto-dismiss.
 */

/* =====================================================
   1. localStorage persistence helpers
   ===================================================== */

const LS = {
    get(key, fallback = null) {
        try {
            const v = localStorage.getItem(key);
            return v !== null ? JSON.parse(v) : fallback;
        } catch { return fallback; }
    },
    set(key, value) {
        try { localStorage.setItem(key, JSON.stringify(value)); } catch {}
    },
    remove(key) {
        try { localStorage.removeItem(key); } catch {}
    }
};

/* =====================================================
   2. Flash / Alert auto-dismiss
   ===================================================== */

function initAlerts() {
    document.querySelectorAll('.alert').forEach(el => {
        setTimeout(() => {
            el.style.transition = 'opacity .5s';
            el.style.opacity = '0';
            setTimeout(() => el.remove(), 500);
        }, 4000);
    });
}

/* =====================================================
   3. Navbar scroll shadow
   ===================================================== */

function initNavbar() {
    const nav = document.querySelector('.navbar');
    if (!nav) return;
    window.addEventListener('scroll', () => {
        nav.style.boxShadow = window.scrollY > 10
            ? '0 4px 24px rgba(0,0,0,.45)'
            : 'none';
    }, { passive: true });
}

/* =====================================================
   4. Search — remember last query in localStorage
   ===================================================== */

function initSearch() {
    const form  = document.querySelector('.search-form, .dash-search-form');
    const input = form?.querySelector('input[name="q"]');
    if (!input) return;

    // Restore from LS only if field is empty and no server-provided value
    if (!input.value) {
        const saved = LS.get('lastSearch', '');
        if (saved) input.value = saved;
    }

    form.addEventListener('submit', () => {
        LS.set('lastSearch', input.value);
    });
}

/* =====================================================
   5. Course cards — animate on scroll (IntersectionObserver)
   ===================================================== */

function initCardAnimations() {
    const cards = document.querySelectorAll('.course-card, .dash-card');
    if (!cards.length) return;

    const obs = new IntersectionObserver((entries) => {
        entries.forEach((e, i) => {
            if (e.isIntersecting) {
                setTimeout(() => {
                    e.target.style.opacity    = '1';
                    e.target.style.transform  = 'translateY(0)';
                }, i * 60);
                obs.unobserve(e.target);
            }
        });
    }, { threshold: 0.08 });

    cards.forEach(card => {
        card.style.opacity   = '0';
        card.style.transform = 'translateY(20px)';
        card.style.transition = 'opacity .35s ease, transform .35s ease';
        obs.observe(card);
    });
}

/* =====================================================
   6. Lesson progress — persist completed lessons in LS
   (supplements server-side tracking for instant UI)
   ===================================================== */

function initLessonPersistence() {
    const buttons = document.querySelectorAll('.btn-lesson-done');
    if (!buttons.length) return;

    // Determine course id from URL: /course/{id}
    const match = window.location.pathname.match(/\/course\/([^/]+)/);
    if (!match) return;
    const courseId = match[1];
    const doneSet  = new Set(LS.get('done_' + courseId, []));

    // Restore visual state
    buttons.forEach(btn => {
        const idx = btn.dataset.index;
        if (doneSet.has(idx)) markDone(btn);
    });

    // Listen for clicks (actual HTTP call is in course-detail.jsp inline script)
    buttons.forEach(btn => {
        btn.addEventListener('click', () => {
            const idx = btn.dataset.index;
            doneSet.add(idx);
            LS.set('done_' + courseId, [...doneSet]);
        });
    });
}

function markDone(btn) {
    btn.classList.add('done');
    btn.textContent = '✓ Completed';
    btn.disabled = true;
}

/* =====================================================
   7. Filter pill active state (client-side highlight fix)
   ===================================================== */

function initFilterPills() {
    const pills = document.querySelectorAll('.filter-pill');
    pills.forEach(pill => {
        pill.addEventListener('click', () => {
            pills.forEach(p => p.classList.remove('active'));
            pill.classList.add('active');
        });
    });
}

/* =====================================================
   8. Smooth scroll to top button
   ===================================================== */

function initScrollTop() {
    const btn = document.createElement('button');
    btn.textContent = '↑';
    btn.className   = 'scroll-top-btn';
    btn.style.cssText = `
        position:fixed; bottom:24px; right:24px;
        width:40px; height:40px; border-radius:50%;
        background:var(--accent); color:#fff; border:none;
        font-size:18px; cursor:pointer;
        display:none; z-index:999;
        box-shadow:0 4px 14px rgba(0,0,0,.4);
        transition: opacity .3s;
    `;
    document.body.appendChild(btn);

    window.addEventListener('scroll', () => {
        btn.style.display = window.scrollY > 300 ? 'block' : 'none';
    }, { passive: true });

    btn.addEventListener('click', () => window.scrollTo({ top: 0, behavior: 'smooth' }));
}

/* =====================================================
   9. Init all
   ===================================================== */

document.addEventListener('DOMContentLoaded', () => {
    initAlerts();
    initNavbar();
    initSearch();
    initCardAnimations();
    initLessonPersistence();
    initFilterPills();
    initScrollTop();
});