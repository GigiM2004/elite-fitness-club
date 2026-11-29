(function () {
    'use strict';

    var toggle = document.getElementById('ef-menu-toggle');
    var nav = document.getElementById('ef-primary-menu');

    function closeMenu() {
        if (!toggle || !nav) return;
        toggle.setAttribute('aria-expanded', 'false');
        nav.classList.remove('is-open');
    }

    if (toggle && nav) {
        toggle.addEventListener('click', function () {
            var open = toggle.getAttribute('aria-expanded') === 'true';
            toggle.setAttribute('aria-expanded', open ? 'false' : 'true');
            nav.classList.toggle('is-open', !open);
        });

        document.addEventListener('keydown', function (event) {
            if (event.key === 'Escape') closeMenu();
        });

        document.addEventListener('click', function (event) {
            if (!nav.contains(event.target) && !toggle.contains(event.target)) closeMenu();
        });
    }

    var specialtyFilter = document.querySelector('.ef-specialty-filter');
    if (specialtyFilter && window.efAjax) {
        specialtyFilter.addEventListener('change', function () {
            var grid = document.getElementById('ef-trainer-grid');
            if (!grid) return;
            var body = new FormData();
            body.append('action', 'ef_filter_trainers');
            body.append('nonce', specialtyFilter.getAttribute('data-nonce'));
            body.append('specialty', specialtyFilter.value);
            fetch(efAjax.ajaxUrl, { method: 'POST', body: body })
                .then(function (r) { return r.json(); })
                .then(function (data) {
                    if (!data.success || !data.data || !data.data.trainers) return;
                    grid.textContent = '';
                    data.data.trainers.forEach(function (trainer) {
                        var card = document.createElement('article');
                        card.className = 'ef-card ef-trainer-card';
                        var bodyEl = document.createElement('div');
                        bodyEl.className = 'ef-card-body';
                        var img = document.createElement('img');
                        img.src = trainer.image || '';
                        img.alt = trainer.name;
                        img.loading = 'lazy';
                        card.appendChild(img);
                        var title = document.createElement('h2');
                        title.className = 'ef-card-title';
                        var link = document.createElement('a');
                        link.href = trainer.url;
                        link.textContent = trainer.name;
                        title.appendChild(link);
                        bodyEl.appendChild(title);
                        var meta = document.createElement('p');
                        meta.textContent = trainer.title + ' · ' + trainer.experience + ' yıl deneyim';
                        bodyEl.appendChild(meta);
                        var book = document.createElement('a');
                        book.className = 'ef-button ef-button-primary ef-button-small';
                        book.href = trainer.booking_url;
                        book.textContent = 'Randevu Al';
                        bodyEl.appendChild(book);
                        card.appendChild(bodyEl);
                        grid.appendChild(card);
                    });
                })
                .catch(function () {});
        });
    }

    var classFilter = document.getElementById('ef-class-filter');
    var difficultyFilter = document.getElementById('ef-difficulty-filter');
    if (classFilter || difficultyFilter) {
        function applyClassFilters() {
            var category = classFilter ? classFilter.value : '';
            var difficulty = difficultyFilter ? difficultyFilter.value : '';
            function matches(el) {
                var catOk = !category || el.getAttribute('data-category') === category;
                var diffOk = !difficulty || el.getAttribute('data-difficulty') === difficulty;
                return catOk && diffOk;
            }
            document.querySelectorAll('.ef-class-card').forEach(function (card) {
                card.hidden = !matches(card);
            });
            document.querySelectorAll('.ef-class-compare tbody tr').forEach(function (row) {
                row.hidden = !matches(row);
            });
        }
        if (classFilter) classFilter.addEventListener('change', applyClassFilters);
        if (difficultyFilter) difficultyFilter.addEventListener('change', applyClassFilters);
    }

    var classDate = document.getElementById('ef-class-date');
    var classTime = document.getElementById('ef-class-time');
    if (classDate && classTime) {
        var dayNames = ['Pazar', 'Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi'];
        classDate.addEventListener('change', function () {
            if (!classDate.value) return;
            var day = dayNames[new Date(classDate.value + 'T12:00:00').getDay()];
            Array.prototype.forEach.call(classTime.options, function (option) {
                if (!option.value) return;
                option.hidden = option.getAttribute('data-day') !== day;
            });
            classTime.value = '';
        });
    }

    var bookingForm = document.getElementById('ef-booking-form');
    if (bookingForm && window.efAjax) {
        var bTrainer = document.getElementById('ef-booking-trainer');
        var bDate = document.getElementById('ef-booking-date');
        var bDuration = document.getElementById('ef-booking-duration');
        var bPackage = document.getElementById('ef-booking-package');
        var bTime = document.getElementById('ef-booking-time');

        function loadSlots() {
            if (!bTime) return;
            bTime.textContent = '';
            if (!bTrainer.value || !bDate.value) {
                var opt0 = document.createElement('option');
                opt0.value = '';
                opt0.textContent = 'Önce eğitmen ve tarih seçin';
                bTime.appendChild(opt0);
                return;
            }
            var body = new FormData();
            body.append('action', 'ef_get_slots');
            body.append('nonce', efAjax.nonce);
            body.append('trainer_id', bTrainer.value);
            body.append('date', bDate.value);
            body.append('duration', bDuration.value);
            fetch(efAjax.ajaxUrl, { method: 'POST', body: body })
                .then(function (r) { return r.json(); })
                .then(function (data) {
                    bTime.textContent = '';
                    var slots = data.success && data.data && data.data.slots ? data.data.slots : [];
                    if (!slots.length) {
                        var empty = document.createElement('option');
                        empty.value = '';
                        empty.textContent = 'Bu tarihte müsait saat yok';
                        bTime.appendChild(empty);
                        return;
                    }
                    slots.forEach(function (slot) {
                        var option = document.createElement('option');
                        option.value = slot;
                        option.textContent = slot;
                        bTime.appendChild(option);
                    });
                })
                .catch(function () {});
        }

        if (bTrainer) bTrainer.addEventListener('change', loadSlots);
        if (bDate) bDate.addEventListener('change', loadSlots);
        if (bDuration) bDuration.addEventListener('change', loadSlots);
        if (bPackage) bPackage.addEventListener('change', function () {
            var selected = bPackage.options[bPackage.selectedIndex];
            if (selected && selected.getAttribute('data-duration')) {
                bDuration.value = selected.getAttribute('data-duration');
            }
            loadSlots();
        });
        if (bDate && bDate.value) loadSlots();
    }

    var a11yToggle = document.getElementById('ef-a11y-toggle');
    var a11yPanel = document.getElementById('ef-a11y-panel');
    if (a11yToggle && a11yPanel) {
        var state = { font: 0, contrast: false, grayscale: false };
        try {
            var stored = JSON.parse(localStorage.getItem('efA11y') || 'null');
            if (stored && typeof stored === 'object') {
                state.font = Math.min(2, Math.max(-1, parseInt(stored.font, 10) || 0));
                state.contrast = !!stored.contrast;
                state.grayscale = !!stored.grayscale;
            }
        } catch (e) { /* bozuk veri varsayılana döner */ }

        function applyA11y() {
            var root = document.documentElement;
            root.classList.remove('ef-font-small', 'ef-font-large', 'ef-font-xlarge', 'ef-contrast', 'ef-grayscale');
            if (state.font === -1) root.classList.add('ef-font-small');
            if (state.font === 1) root.classList.add('ef-font-large');
            if (state.font >= 2) root.classList.add('ef-font-xlarge');
            if (state.contrast) root.classList.add('ef-contrast');
            if (state.grayscale) root.classList.add('ef-grayscale');
            localStorage.setItem('efA11y', JSON.stringify(state));
            var panelButtons = a11yPanel.querySelectorAll('[data-a11y]');
            Array.prototype.forEach.call(panelButtons, function (button) {
                var action = button.getAttribute('data-a11y');
                if (action === 'contrast') button.setAttribute('aria-pressed', state.contrast ? 'true' : 'false');
                if (action === 'grayscale') button.setAttribute('aria-pressed', state.grayscale ? 'true' : 'false');
            });
        }

        function closeA11y() {
            a11yPanel.hidden = true;
            a11yToggle.setAttribute('aria-expanded', 'false');
            a11yToggle.setAttribute('aria-label', 'Erişilebilirlik ayarlarını aç veya kapat');
        }

        a11yToggle.addEventListener('click', function () {
            var open = a11yToggle.getAttribute('aria-expanded') === 'true';
            a11yPanel.hidden = open;
            a11yToggle.setAttribute('aria-expanded', open ? 'false' : 'true');
            if (!open) {
                var first = a11yPanel.querySelector('button');
                if (first) first.focus();
            }
        });

        a11yPanel.addEventListener('click', function (event) {
            var button = event.target.closest('[data-a11y]');
            if (!button) return;
            var action = button.getAttribute('data-a11y');
            if (action === 'font-up') state.font = Math.min(2, state.font + 1);
            if (action === 'font-down') state.font = Math.max(-1, state.font - 1);
            if (action === 'contrast') state.contrast = !state.contrast;
            if (action === 'grayscale') state.grayscale = !state.grayscale;
            if (action === 'reset') state = { font: 0, contrast: false, grayscale: false };
            applyA11y();
        });

        document.addEventListener('keydown', function (event) {
            if (event.key === 'Escape' && !a11yPanel.hidden) {
                closeA11y();
                a11yToggle.focus();
            }
        });

        document.addEventListener('click', function (event) {
            if (!a11yPanel.hidden && !a11yPanel.contains(event.target) && !a11yToggle.contains(event.target)) {
                closeA11y();
            }
        });

        applyA11y();
    }

    var calGrid = document.getElementById('ef-calendar-grid');
    if (calGrid && window.efAjax) {
        calGrid.addEventListener('click', function (event) {
            var day = event.target.closest('.ef-cal-day');
            if (!day || day.disabled) return;
            calGrid.querySelectorAll('.ef-cal-day').forEach(function (item) { item.classList.remove('is-active'); });
            day.classList.add('is-active');
            var box = document.getElementById('ef-calendar-slots');
            var section = calGrid.closest('.ef-booking-calendar');
            var bookingUrl = section ? section.getAttribute('data-booking-url') : '';
            box.textContent = 'Müsait saatler kontrol ediliyor…';
            var body = new FormData();
            body.append('action', 'ef_get_slots');
            body.append('nonce', efAjax.nonce);
            body.append('trainer_id', day.getAttribute('data-trainer'));
            body.append('date', day.getAttribute('data-date'));
            body.append('duration', day.getAttribute('data-duration'));
            fetch(efAjax.ajaxUrl, { method: 'POST', body: body })
                .then(function (r) { return r.json(); })
                .then(function (data) {
                    box.textContent = '';
                    var slots = data.success && data.data && data.data.slots ? data.data.slots : [];
                    if (!slots.length) {
                        box.textContent = 'Bu tarihte müsait saat kalmadı.';
                        return;
                    }
                    var title = document.createElement('p');
                    title.className = 'ef-calendar-slots-title';
                    title.textContent = 'Müsait saatler — ' + day.getAttribute('data-date');
                    box.appendChild(title);
                    var row = document.createElement('div');
                    row.className = 'ef-calendar-slots-row';
                    slots.forEach(function (slot) {
                        var link = document.createElement('a');
                        link.className = 'ef-slot-button';
                        link.textContent = slot;
                        link.href = bookingUrl + '&date=' + day.getAttribute('data-date') + '&time=' + slot + '&duration=' + day.getAttribute('data-duration');
                        row.appendChild(link);
                    });
                    box.appendChild(row);
                })
                .catch(function () { box.textContent = 'Saatler yüklenemedi, lütfen tekrar deneyin.'; });
        });
    }

    var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var heroEl = document.querySelector('.ef-hero');
    var heroMedia = document.querySelector('.ef-hero-media');
    var scrollCue = document.querySelector('.ef-scroll-cue');

    if (heroMedia && heroEl && !reduceMotion) {
        var ticking = false;
        function updateParallax() {
            var y = window.pageYOffset || document.documentElement.scrollTop || 0;
            if (y < heroEl.offsetHeight + 200) {
                heroMedia.style.transform = 'translate3d(0,' + Math.min(y * 0.10, 55) + 'px,0)';
            }
            ticking = false;
        }
        window.addEventListener('scroll', function () {
            if (!ticking) {
                window.requestAnimationFrame(updateParallax);
                ticking = true;
            }
        }, { passive: true });
    }

    if (scrollCue && heroEl) {
        scrollCue.addEventListener('click', function () {
            var next = heroEl.parentElement ? heroEl.parentElement.nextElementSibling : null;
            if (next && next.scrollIntoView) {
                next.scrollIntoView({ behavior: reduceMotion ? 'auto' : 'smooth' });
            }
        });
    }

    var reveals = document.querySelectorAll('.ef-reveal');
    if (reveals.length && 'IntersectionObserver' in window) {
        var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add('is-visible');
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.12 });
        reveals.forEach(function (el) { observer.observe(el); });
    } else {
        reveals.forEach(function (el) { el.classList.add('is-visible'); });
    }
})();
