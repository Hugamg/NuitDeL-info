// ===== Ascenseur : déplace la cabine selon l'année choisie =====
const BASE_YEAR = 2026;                 // étage RDC
const MIN_YEAR = 2006, MAX_YEAR = 2046;

const sidebar = document.getElementById('sidebar');
const toggle  = document.getElementById('toggle-sidebar');
const shaft   = document.querySelector('.shaft');
const cabin   = document.getElementById('cabin');
const label   = document.getElementById('floor-label');
const status  = document.getElementById('elevator-status');
const buttons = document.querySelectorAll('.year-btn');
const arrows  = document.querySelectorAll('.arrow');
const doorL   = document.querySelector('.door--left');
const doorR   = document.querySelector('.door--right');

// année de départ = celle écrite dans le HTML
let current = Number(document.querySelector('.year-btn.is-active')?.dataset.year) || BASE_YEAR;
let moving  = false;

// texte de l'étage : RDC, +4, -10...
const floorLabel = (y) => {
    const f = y - BASE_YEAR;
    return f === 0 ? 'RDC' : (f > 0 ? `+${f}` : `${f}`);
};

// position verticale de la cabine : 2046 en haut, 2006 en bas
const cabinY = (y) => {
    const free = shaft.clientHeight - cabin.offsetHeight;
    return ((MAX_YEAR - y) / (MAX_YEAR - MIN_YEAR)) * free;
};

// met à jour le bouton actif
function setActive(y) {
    buttons.forEach((b) => {
        const on = Number(b.dataset.year) === y;
        b.classList.toggle('is-active', on);
        b.setAttribute('aria-pressed', String(on));
    });
}

// position initiale, sans animation
gsap.set(cabin, { y: cabinY(current) });

// déplacement vers une année
function goTo(year) {
    year = Math.max(MIN_YEAR, Math.min(MAX_YEAR, year));
    if (moving || year === current) return;
    moving = true;

    const from = current;
    const diff = Math.abs(year - from);
    const duration = Math.min(0.6 + diff * 0.05, 2.5);   // plus c'est loin, plus c'est long
    const counter = { v: from };

    setActive(year);

    gsap.timeline({
        onComplete: () => {
            current = year;
            moving = false;
            status.textContent = `Année ${year}, étage ${floorLabel(year)}`;
            // on prévient le reste du site (portes, pages...)
            document.dispatchEvent(new CustomEvent('year:change', { detail: { year } }));
        },
    })
        .to([doorL, doorR], { scaleX: 1, duration: 0.3 })                       // portes se ferment
        .to(cabin, { y: cabinY(year), duration, ease: 'power2.inOut' })          // la cabine bouge
        .to(counter, {
            v: year, duration, ease: 'none',
            onUpdate: () => { label.textContent = floorLabel(Math.round(counter.v)); },
        }, '<')                                                                  // l'écran compte en même temps
        .to([doorL, doorR], { scaleX: 0, duration: 0.3 });                       // portes se rouvrent
}

// clic sur une année
buttons.forEach((b) => b.addEventListener('click', () => goTo(Number(b.dataset.year))));

// flèches monter / descendre
arrows.forEach((a) => a.addEventListener('click', () => goTo(current + Number(a.dataset.step))));

// plier / déplier la sidebar
toggle.addEventListener('click', () => {
    const closed = sidebar.classList.toggle('is-collapsed');
    document.body.classList.toggle('sidebar-closed', closed);
    toggle.setAttribute('aria-expanded', String(!closed));
});

// la cabine reste au bon endroit si la fenêtre change de taille
addEventListener('resize', () => gsap.set(cabin, { y: cabinY(current) }));

// sur mobile, la sidebar est fermée au départ
if (innerWidth <= 768) toggle.click();