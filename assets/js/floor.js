/* ===== Page ÉTAGE (floor) – le guide se déplace entre les salles ===== */
(() => {
    const floor = document.getElementById('floor');
    if (!floor) return;   // ce script est chargé partout : on ne fait rien hors de la page étage

    const world = document.getElementById('floor-world');
    const guide = document.getElementById('floor-guide');
    const hint  = document.getElementById('floor-hint');
    const prev  = document.getElementById('floor-prev');
    const next  = document.getElementById('floor-next');
    const signs = [...floor.querySelectorAll('.floor-sign')];
    const doors = [...floor.querySelectorAll('.floor-door')];

    const YEAR  = +floor.dataset.year;
    const TOTAL = +floor.dataset.total;
    const FUTUR = floor.dataset.futur === '1';
    const n = signs.length;
    const START_X = -40;   // le guide arrive par la gauche (depuis l'ascenseur)

    const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
    const wait = ms => new Promise(r => setTimeout(r, reduce ? 0 : ms));
    const esc = s => String(s).replace(/[&<>"']/g, m => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[m]));
    const pieces = k => k + ' pièce' + (k > 1 ? 's' : '');

    let pos = -1, x = START_X, busy = false;

    /* étage vide : le guide se place au milieu et annonce qu'il n'y a rien */
    if (!n) {
        guide.style.setProperty('--wt', '0s');
        guide.style.left = Math.round(floor.clientWidth / 2) + 'px';
        return;
    }

    /* toutes les salles tiennent-elles à l'écran ? */
    const fits = () => { const W = floor.clientWidth || 1200; return W >= 760 && W - 200 >= n * 300; };

    /* position horizontale de la salle i */
    function sx(i) {
        const W = floor.clientWidth || 1200, mob = W < 760;
        if (fits()) return Math.round(100 + (W - 200) * (i + .5) / n);   // tout tient : salles réparties
        return (mob ? 140 : 300) + i * (mob ? 300 : 340);                // sinon l'étage défile
    }
    const gx = () => floor.clientWidth < 760 ? 78 : 115;   // le guide se place à droite de la porte

    /* la « caméra » suit le guide si les salles dépassent de l'écran */
    function camera(t) {
        const W = floor.clientWidth, WW = fits() ? W : Math.max(W, sx(n - 1) + 400);
        const cam = Math.max(0, Math.min(x - W / 2, WW - W));
        world.style.width = WW + 'px';
        world.style.setProperty('--wt', t + 's');
        world.style.transform = `translateX(${-cam}px)`;
        hint.classList.toggle('is-flip', x - cam + 230 > W);   // près du bord droit : bulle à gauche du guide
    }

    function layout() {
        signs.forEach((el, i) => el.style.left = sx(i) + 'px');
        doors.forEach((el, i) => el.style.left = sx(i) + 'px');
        if (!busy && pos >= 0) { x = sx(pos) + gx(); guide.style.setProperty('--wt', '0s'); guide.style.left = x + 'px'; }
        camera(0);
    }

    function mark() {
        signs.forEach((s, i) => s.classList.toggle('is-here', i === pos));
        prev.disabled = pos <= 0;
        next.disabled = pos >= n - 1;
        if (pos < 0) {
            hint.innerHTML = `<b>Bienvenue en ${YEAR}</b><br>${FUTUR ? 'Un futur imaginé : ' : ''}${TOTAL} découverte${TOTAL > 1 ? 's' : ''} dans ${n} salle${n > 1 ? 's' : ''}. Suivez-moi ›`;
        } else {
            const s = signs[pos], k = +s.dataset.nb;
            hint.innerHTML = `<b>${esc(s.dataset.name)}</b><br>${pieces(k)} derrière cette porte. Entrez pour ${k > 1 ? 'les' : 'la'} découvrir !`;
        }
    }

    async function walkTo(target) {
        const d = Math.abs(target - x); if (d < 2) return;
        const t = reduce ? 0 : Math.min(.25 + d / 420, 1.6);
        guide.classList.toggle('is-left', target < x);
        guide.classList.add('is-walking');
        guide.style.setProperty('--wt', t + 's');
        x = target; guide.style.left = x + 'px';
        camera(t);
        await wait(t * 1000);
        guide.classList.remove('is-walking');
    }

    async function goSign(i) {
        if (busy || i < 0 || i >= n) return;
        busy = true; pos = i; mark();
        await walkTo(sx(i) + gx());
        busy = false;
    }

    /* clic sur un cartel ou une porte : le guide y va, la porte s'ouvre, puis on entre */
    world.addEventListener('click', e => {
        const el = e.target.closest('.floor-sign, .floor-door'); if (!el) return;
        e.preventDefault();
        const i = +el.dataset.i, href = el.getAttribute('href');
        (async () => {
            await goSign(i);
            if (!reduce) { doors[i].classList.add('is-open'); await wait(350); }
            location.href = href;
        })();
    });

    prev.addEventListener('click', () => goSign(pos - 1));
    next.addEventListener('click', () => goSign(pos + 1));

    /* clavier : ← → pour changer de salle, Entrée pour entrer */
    document.addEventListener('keydown', e => {
        if (e.target.closest('input, textarea, select')) return;
        if (e.key === 'ArrowRight') { e.preventDefault(); goSign(pos + 1); }
        else if (e.key === 'ArrowLeft') { e.preventDefault(); goSign(pos - 1); }
        else if (e.key === 'Enter' && pos >= 0 && !e.target.closest('button, a')) signs[pos].click();
    });

    new ResizeObserver(layout).observe(floor);

    /* départ : le guide sort de l'ascenseur et va vers la première salle */
    guide.style.left = START_X + 'px';
    layout(); mark();
    setTimeout(() => goSign(0), 600);
})();
