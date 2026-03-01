/* ============================================================
   EventHub – Main JavaScript
   ============================================================ */
'use strict';

// ============================================================
//  Helpers
// ============================================================
const $ = (sel, ctx = document) => ctx.querySelector(sel);
const $$ = (sel, ctx = document) => [...ctx.querySelectorAll(sel)];

// ============================================================
//  Navbar: scroll effect + mobile toggle
// ============================================================
(function initNavbar() {
    const navbar    = $('#navbar');
    const toggle    = $('#navToggle');
    const navLinks  = $('#navLinks');

    if (!navbar) return;

    window.addEventListener('scroll', () => {
        navbar.classList.toggle('scrolled', window.scrollY > 20);
    }, { passive: true });

    if (toggle && navLinks) {
        toggle.addEventListener('click', () => {
            toggle.classList.toggle('active');
            navLinks.classList.toggle('open');
        });
        // Close on outside click
        document.addEventListener('click', e => {
            if (!navbar.contains(e.target)) {
                toggle.classList.remove('active');
                navLinks.classList.remove('open');
            }
        });
    }
})();

// ============================================================
//  Auto-dismiss flash messages
// ============================================================
(function initFlash() {
    const flash = $('#flashMessage');
    if (flash) {
        setTimeout(() => flash.remove(), 5000);
    }
})();

// ============================================================
//  Hero Particles
// ============================================================
(function initParticles() {
    const container = $('.hero-particles');
    if (!container) return;

    for (let i = 0; i < 25; i++) {
        const p = document.createElement('div');
        p.className = 'particle';
        p.style.cssText = `
            left: ${Math.random() * 100}%;
            width: ${2 + Math.random() * 4}px;
            height: ${2 + Math.random() * 4}px;
            animation-duration: ${8 + Math.random() * 12}s;
            animation-delay: ${Math.random() * 10}s;
            opacity: ${0.2 + Math.random() * 0.5};
        `;
        container.appendChild(p);
    }
})();

// ============================================================
//  Animated counter (hero stats)
// ============================================================
(function initCounters() {
    const counters = $$('[data-count]');
    if (!counters.length) return;

    const observer = new IntersectionObserver(entries => {
        entries.forEach(entry => {
            if (!entry.isIntersecting) return;
            const el     = entry.target;
            const target = parseInt(el.dataset.count, 10);
            const suffix = el.dataset.suffix || '';
            let current  = 0;
            const step   = Math.ceil(target / 60);
            const timer  = setInterval(() => {
                current = Math.min(current + step, target);
                el.textContent = current.toLocaleString() + suffix;
                if (current >= target) clearInterval(timer);
            }, 25);
            observer.unobserve(el);
        });
    }, { threshold: 0.5 });

    counters.forEach(c => observer.observe(c));
})();

// ============================================================
//  Fade-in on scroll
// ============================================================
(function initFadeIn() {
    const cards = $$('.card, .cat-card, .stat-card, .review-card, .ticket-card');
    if (!cards.length) return;

    const observer = new IntersectionObserver(entries => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.1 });

    cards.forEach((card, i) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(24px)';
        card.style.transition = `opacity .5s ease ${i * 0.05}s, transform .5s ease ${i * 0.05}s`;
        observer.observe(card);
    });
})();

// ============================================================
//  Seats progress bar animation
// ============================================================
(function initSeatsBars() {
    $$('.seats-bar-fill').forEach(bar => {
        bar.style.width = '0';
        setTimeout(() => {
            bar.style.width = bar.dataset.width || '0%';
        }, 300);
    });
})();

// ============================================================
//  Password toggle visibility
// ============================================================
(function initPasswordToggle() {
    $$('.toggle-password').forEach(btn => {
        btn.addEventListener('click', () => {
            const input = btn.previousElementSibling || document.getElementById(btn.dataset.target);
            if (!input) return;
            const isHidden = input.type === 'password';
            input.type = isHidden ? 'text' : 'password';
            btn.classList.toggle('fa-eye', !isHidden);
            btn.classList.toggle('fa-eye-slash', isHidden);
        });
    });
})();

// ============================================================
//  Password strength meter
// ============================================================
(function initPasswordStrength() {
    const pwInput = $('#password');
    const fill    = $('#passwordStrengthFill');
    const text    = $('#passwordStrengthText');
    if (!pwInput || !fill) return;

    pwInput.addEventListener('input', () => {
        const val = pwInput.value;
        let score = 0;
        if (val.length >= 8)  score++;
        if (/[A-Z]/.test(val)) score++;
        if (/[0-9]/.test(val)) score++;
        if (/[^A-Za-z0-9]/.test(val)) score++;

        const levels = [
            { w: '0%',   bg: 'transparent', label: '' },
            { w: '25%',  bg: '#ef476f',     label: 'Weak' },
            { w: '50%',  bg: '#ffd166',     label: 'Fair' },
            { w: '75%',  bg: '#118ab2',     label: 'Good' },
            { w: '100%', bg: '#06d6a0',     label: 'Strong' },
        ];
        const level = levels[score];
        fill.style.width      = level.w;
        fill.style.background = level.bg;
        if (text) text.textContent = val.length ? level.label : '';
    });
})();

// ============================================================
//  Character counter for textareas
// ============================================================
(function initCharCount() {
    $$('textarea[data-max]').forEach(ta => {
        const max     = parseInt(ta.dataset.max, 10);
        const counter = document.createElement('div');
        counter.className = 'form-hint text-right';
        counter.textContent = `0 / ${max}`;
        ta.parentNode.insertBefore(counter, ta.nextSibling);

        ta.addEventListener('input', () => {
            const len = ta.value.length;
            counter.textContent = `${len} / ${max}`;
            counter.style.color = len > max * 0.9 ? 'var(--danger)' : '';
        });
    });
})();

// ============================================================
//  Modal helpers
// ============================================================
window.openModal = function(id) {
    const m = document.getElementById(id);
    if (m) m.classList.add('active');
};
window.closeModal = function(id) {
    const m = document.getElementById(id);
    if (m) m.classList.remove('active');
};
// Close on backdrop click
$$('.modal-backdrop').forEach(backdrop => {
    backdrop.addEventListener('click', e => {
        if (e.target === backdrop) backdrop.classList.remove('active');
    });
});
// Escape key
document.addEventListener('keydown', e => {
    if (e.key === 'Escape') $$('.modal-backdrop.active').forEach(m => m.classList.remove('active'));
});

// ============================================================
//  FORM VALIDATION
//  Attach to any <form data-validate>
// ============================================================
function validateForm(form) {
    let valid = true;

    // Clear previous errors
    $$('.form-error', form).forEach(el => el.remove());
    $$('.is-invalid, .is-valid', form).forEach(el => {
        el.classList.remove('is-invalid', 'is-valid');
    });

    const showError = (input, msg) => {
        input.classList.add('is-invalid');
        const err = document.createElement('div');
        err.className = 'form-error';
        err.innerHTML = `<i class="fas fa-exclamation-circle"></i> ${msg}`;
        input.parentNode.insertBefore(err, input.nextSibling);
        valid = false;
    };

    const setValid = input => input.classList.add('is-valid');

    $$('[required]', form).forEach(input => {
        if (!input.value.trim()) {
            const label = form.querySelector(`label[for="${input.id}"]`)?.textContent.replace('*','').trim()
                          || input.placeholder || 'This field';
            showError(input, `${label} is required.`);
            return;
        }

        // Email
        if (input.type === 'email') {
            const emailRx = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRx.test(input.value.trim())) {
                showError(input, 'Please enter a valid email address.');
                return;
            }
        }

        // Phone
        if (input.type === 'tel') {
            const phoneRx = /^[\+\d\s\-\(\)]{7,20}$/;
            if (!phoneRx.test(input.value.trim())) {
                showError(input, 'Please enter a valid phone number.');
                return;
            }
        }

        // Password min length
        if (input.type === 'password' && input.id === 'password') {
            if (input.value.length < 8) {
                showError(input, 'Password must be at least 8 characters long.');
                return;
            }
        }

        // Confirm password
        if (input.id === 'confirm_password') {
            const pw = form.querySelector('#password');
            if (pw && input.value !== pw.value) {
                showError(input, 'Passwords do not match.');
                return;
            }
        }

        // Min/max number
        if (input.type === 'number') {
            const val = parseFloat(input.value);
            if (input.min && val < parseFloat(input.min)) {
                showError(input, `Minimum value is ${input.min}.`);
                return;
            }
            if (input.max && val > parseFloat(input.max)) {
                showError(input, `Maximum value is ${input.max}.`);
                return;
            }
        }

        setValid(input);
    });

    // Checkbox groups with data-min-check
    $$('[data-min-check]', form).forEach(group => {
        const min     = parseInt(group.dataset.minCheck, 10);
        const checked = $$('input[type="checkbox"]:checked', group).length;
        if (checked < min) {
            const err = document.createElement('div');
            err.className = 'form-error';
            err.innerHTML = `<i class="fas fa-exclamation-circle"></i> Please select at least ${min} option(s).`;
            group.appendChild(err);
            valid = false;
        }
    });

    return valid;
}

// Attach to all [data-validate] forms
$$('form[data-validate]').forEach(form => {
    form.addEventListener('submit', e => {
        if (!validateForm(form)) {
            e.preventDefault();
            // Scroll to first error
            const firstErr = $('.is-invalid', form);
            if (firstErr) firstErr.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }
    });
    // Live validation on blur
    $$('[required]', form).forEach(input => {
        input.addEventListener('blur', () => {
            // Remove specific error and revalidate only this input
            const err = input.parentNode.querySelector('.form-error');
            if (err) err.remove();
            input.classList.remove('is-invalid', 'is-valid');
            if (input.value.trim()) {
                input.classList.add('is-valid');
            } else {
                input.classList.add('is-invalid');
            }
        });
    });
});

// ============================================================
//  Booking form: live total calculation
// ============================================================
(function initBookingCalc() {
    const ticketsInput = $('#tickets');
    const priceInput   = $('#event_price');
    const totalDisplay = $('#total_display');
    const totalInput   = $('#total_amount');

    if (!ticketsInput || !priceInput) return;

    const calc = () => {
        const tickets = parseInt(ticketsInput.value, 10) || 0;
        const price   = parseFloat(priceInput.value)     || 0;
        const total   = (tickets * price).toFixed(2);
        if (totalDisplay) totalDisplay.textContent = '$' + total;
        if (totalInput)   totalInput.value = total;
    };
    ticketsInput.addEventListener('input', calc);
    calc();
})();

// ============================================================
//  Star rating input
// ============================================================
(function initStarRating() {
    const wrap = $('#starRating');
    if (!wrap) return;

    const stars   = $$('.star-btn', wrap);
    const input   = $('#rating_value');

    stars.forEach((star, idx) => {
        star.addEventListener('mouseenter', () => highlightStars(idx));
        star.addEventListener('mouseleave', () => highlightStars((parseInt(input?.value) || 0) - 1));
        star.addEventListener('click', () => {
            if (input) input.value = idx + 1;
            highlightStars(idx);
        });
    });

    function highlightStars(upTo) {
        stars.forEach((s, i) => {
            s.classList.toggle('fa-star', i <= upTo);
            s.classList.toggle('fa-star-o', i > upTo);
            s.style.color = i <= upTo ? '#ffd166' : '#ccc';
        });
    }
    highlightStars(-1);
})();

// ============================================================
//  Search filter (client-side instant filter within table)
// ============================================================
(function initTableSearch() {
    const searchInput = $('#tableSearch');
    const tableBody   = $('#tableBody');
    if (!searchInput || !tableBody) return;

    searchInput.addEventListener('input', () => {
        const q = searchInput.value.toLowerCase();
        $$('tr', tableBody).forEach(row => {
            row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
        });
    });
})();

// ============================================================
//  Category filter (events page)
// ============================================================
(function initCategoryFilter() {
    $$('.cat-filter-btn').forEach(btn => {
        btn.addEventListener('click', () => {
            $$('.cat-filter-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
        });
    });
})();

// ============================================================
//  Confirm delete
// ============================================================
$$('[data-confirm]').forEach(el => {
    el.addEventListener('click', e => {
        const msg = el.dataset.confirm || 'Are you sure you want to delete this?';
        if (!confirm(msg)) e.preventDefault();
    });
});

// ============================================================
//  Smooth scroll for anchor links
// ============================================================
$$('a[href^="#"]').forEach(link => {
    link.addEventListener('click', e => {
        const target = document.querySelector(link.getAttribute('href'));
        if (target) {
            e.preventDefault();
            target.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }
    });
});

// ============================================================
//  Tooltip init (lightweight)
// ============================================================
// handled purely via CSS :hover pseudo-element

// ============================================================
//  Print ticket
// ============================================================
window.printTicket = function(id) {
    const section = document.getElementById(id);
    if (!section) return;
    const win = window.open('', '_blank', 'width=800,height=600');
    win.document.write(`
        <html><head><title>Ticket</title>
        <style>body{font-family:sans-serif;padding:2rem} @media print{body{padding:0}}</style>
        </head><body>${section.outerHTML}<script>window.print();window.close();<\/script></body></html>
    `);
    win.document.close();
};
