// ===== Ascenseur : le guide y entre, l'ascenseur monte/descend, il ressort à l'étage =====
(() => {
    const MIN_YEAR = 2006, MAX_YEAR = 2046;
    const FLOOR_H  = 120;                       // hauteur d'une moulure d'étage dans .shaft-walls (sidebar.css)
    const PLINTH   = 6;                         // le guide est posé sur la plinthe dorée de la cabine

    const sidebar = document.getElementById('sidebar');
    if (!sidebar) return;

    const G       = window.Guide;              // le guide unique (guide.js)
    const toggle  = document.getElementById('toggle-sidebar');
    const walls   = document.getElementById('shaft-walls');
    const display = document.getElementById('floor-label');
    const arrow   = document.getElementById('elevator-arrow');
    const status  = document.getElementById('elevator-status');
    const grid    = sidebar.querySelector('.years-grid');
    const buttons = [...sidebar.querySelectorAll('.year-btn')];
    const frame   = sidebar.querySelector('.elevator-frame');
    const doorL   = sidebar.querySelector('.elevator-door--left');
    const doorR   = sidebar.querySelector('.elevator-door--right');
    const main    = document.getElementById('museum');

    const page    = main?.dataset.page || 'home';
    const current = Number(sidebar.querySelector('.year-btn.is-active')?.dataset.year) || Number(main?.dataset.year) || 2026;
    const reduce  = matchMedia('(prefers-reduced-motion: reduce)').matches;
    const anim    = !!window.gsap && !reduce;   // sans GSAP (ou animations coupées) : on change de page directement
    let moving = false;

    // ---- outils ----
    const setWalls  = (y) => { if (walls) walls.style.backgroundPosition = `0 ${(y - MIN_YEAR) * FLOOR_H}px, 0 0, 0 0`; };
    const collapsed = () => sidebar.classList.contains('is-collapsed');
    const cabinX    = () => { const r = frame.getBoundingClientRect(); return r.left + r.width / 2; };   // centre de la cabine à l'écran
    const floorUrl  = (y) => `?page=floor&year=${y}`;

    // cache le guide derrière les portes (seule la partie entre les deux portes reste visible)
    const clipDoors = () => {
        if (G?.inCabin) G.clipBetween(doorL.getBoundingClientRect().right, doorR.getBoundingClientRect().left);
    };

    function setActive(y) {
        buttons.forEach((b) => {
            const on = Number(b.dataset.year) === y;
            b.classList.toggle('is-active', on);
            b.setAttribute('aria-pressed', String(on));
        });
    }

    // fait défiler la grille pour voir l'année active (sans faire bouger la page)
    function showActive() {
        const b = sidebar.querySelector('.year-btn.is-active');
        if (!b || !grid) return;
        const gb = grid.getBoundingClientRect(), bb = b.getBoundingClientRect();
        grid.scrollTop += (bb.top - gb.top) - (grid.clientHeight - bb.height) / 2;
    }

    // ---- plier / déplier (l'état est gardé d'une page à l'autre) ----
    const KEY = 'sidebar-closed';
    function setClosed(closed) {
        sidebar.classList.toggle('is-collapsed', closed);
        document.body.classList.toggle('sidebar-closed', closed);
        toggle?.setAttribute('aria-expanded', String(!closed));
    }
    toggle?.addEventListener('click', () => {
        const closed = !collapsed();
        setClosed(closed);
        try { sessionStorage.setItem(KEY, closed ? '1' : '0'); } catch (e) {}
    });
    let saved = null;
    try { saved = sessionStorage.getItem(KEY); } catch (e) {}
    setClosed(saved !== null ? saved === '1' : innerWidth <= 768);   // sur mobile, fermée au départ

    // ---- clic sur une année : le guide rentre, l'ascenseur part ----
    async function goTo(year) {
        year = Math.max(MIN_YEAR, Math.min(MAX_YEAR, year));
        if (moving) return;

        // même année : depuis une salle, on revient simplement à l'étage
        if (year === current) {
            if (page !== 'floor') location.href = floorUrl(year);
            return;
        }

        moving = true;
        setActive(year);
        if (arrow) arrow.textContent = year > current ? '▲' : '▼';
        if (status) status.textContent = `Direction ${year}…`;
        if (!anim) { location.href = floorUrl(year); return; }

        // 1. le guide rentre dans la cabine (s'il est sur la page)
        if (G) {
            G.locked = true;                                   // l'étage / la salle ne le commandent plus
            document.dispatchEvent(new CustomEvent('elevator:call', { detail: { year } }));
            G.hush();
            if (!collapsed()) {
                if (G.visible) {
                    await G.walkTo(cabinX(), { bottom: PLINTH });
                } else {
                    G.place(cabinX(), PLINTH);                 // page sans guide : il attend déjà dans la cabine
                    G.show();
                }
                G.inCabin = true;
                G.face(false);                                 // il se retourne vers les portes
            } else if (G.visible) {
                await G.walkTo(-80);                           // sidebar pliée : il sort par la gauche
                G.hide();
            }
        }

        // 2. les portes se ferment sur lui, le tube défile, l'écran compte les années
        const duration = Math.min(0.6 + Math.abs(year - current) * 0.05, 2.2);   // plus c'est loin, plus c'est long
        const counter  = { v: current };
        gsap.timeline({ onComplete: () => { location.href = floorUrl(year); } })
            .to(doorL, { xPercent: 0, duration: 0.4, ease: 'power2.in', onUpdate: clipDoors })
            .to(doorR, { xPercent: 0, duration: 0.4, ease: 'power2.in' }, '<')
            .to(counter, {
                v: year, duration, ease: 'power2.inOut',
                onUpdate: () => {
                    setWalls(counter.v);
                    if (display) display.textContent = Math.round(counter.v);
                },
            })
            .to({}, { duration: 0.15 });                       // petite pause à l'arrivée
    }

    // ---- arrivée sur la page : le guide est dans la cabine, les portes s'ouvrent ----
    // floor.js attend l'évènement « elevator:open » pour le faire sortir
    function opened() {
        G?.clearClip();
        document.documentElement.dataset.elevator = 'open';
        document.dispatchEvent(new CustomEvent('elevator:open', { detail: { year: current } }));
    }

    setWalls(current);
    if (display) display.textContent = current;
    if (arrow) arrow.textContent = '•';
    showActive();
    if (status) status.textContent = `Année ${current}`;

    // sur la page étage, le guide arrive avec l'ascenseur (sidebar ouverte)
    if (G && page === 'floor' && frame && !collapsed() && anim) {
        G.place(cabinX(), PLINTH);
        G.inCabin = true;
        G.show();
    }

    if (anim) {
        gsap.set([doorL, doorR], { xPercent: 0 });
        clipDoors();
        gsap.timeline({ delay: 0.3, onComplete: opened })
            .to(doorL, { xPercent: -100, duration: 0.6, ease: 'power2.out', onUpdate: clipDoors })
            .to(doorR, { xPercent: 100,  duration: 0.6, ease: 'power2.out' }, '<');
    } else {
        if (doorL) doorL.style.transform = 'translateX(-100%)';
        if (doorR) doorR.style.transform = 'translateX(100%)';
        opened();
    }

    buttons.forEach((b) => b.addEventListener('click', () => goTo(Number(b.dataset.year))));
})();
