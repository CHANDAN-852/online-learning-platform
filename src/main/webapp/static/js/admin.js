/**
 * admin.js — LearnHub Admin Panel JS
 * Handles: flash auto-dismiss, table search, confirm dialogs, active nav
 */

document.addEventListener('DOMContentLoaded', () => {

    // ── Auto-dismiss flash messages ──────────────────
    const flash = document.querySelector('.flash-msg, .alert-success');
    if (flash) {
        setTimeout(() => {
            flash.style.transition = 'opacity .5s';
            flash.style.opacity = '0';
            setTimeout(() => flash.remove(), 500);
        }, 3500);
    }

    // ── Active nav link highlight ────────────────────
    const path = window.location.pathname;
    document.querySelectorAll('.nav-links a').forEach(a => {
        if (path.includes(a.getAttribute('href').split('/').pop())) {
            a.classList.add('active');
        }
    });

    // ── Table row hover highlight ────────────────────
    document.querySelectorAll('.admin-table tbody tr').forEach(row => {
        row.addEventListener('mouseenter', () => row.style.background = 'rgba(255,255,255,.03)');
        row.addEventListener('mouseleave', () => row.style.background = '');
    });

    // ── Form character counter for description ───────
    const desc = document.querySelector('textarea[name="description"]');
    if (desc) {
        const counter = document.createElement('span');
        counter.style.cssText = 'font-size:11px;color:var(--muted);display:block;margin-top:4px;text-align:right';
        desc.parentNode.appendChild(counter);
        const update = () => counter.textContent = `${desc.value.length}/800 characters`;
        desc.addEventListener('input', update);
        update();
    }

    // ── Confirm delete with custom message ───────────
    document.querySelectorAll('.btn-delete').forEach(btn => {
        btn.addEventListener('click', (e) => {
            const row = btn.closest('tr');
            const title = row?.querySelector('.td-title')?.textContent || 'this course';
            if (!confirm(`Delete "${title}"?\n\nThis action cannot be undone.`)) {
                e.preventDefault();
            }
        });
    });
});