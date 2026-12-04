/* ===== Page ÉTAGE (floor) – le guide (guide.js) se déplace entre les salles ===== */
(() => {
    const floor = document.getElementById('floor');
    const G = window.Guide;
    if (!floor || !G) return;   // ce script est chargé partout : on ne fait rien hors de la page étage

    const world = document.getElementById('floor-world');
    const prev  = document.getElementById('floor-prev');
    const next  = document.getElementById('floor-next');
    const signs = [...floor.querySelectorAll('.floor-sign')];
    const doors = [...floor.querySelectorAll('.floor-door')];
    const intro = document.getElementById('floor-say');   // message d'accueil préparé par floor.php

    const YEAR  = +floor.dataset.year;
    const TOTAL = +floor.dataset.total;
    const FUTUR = floor.dataset.futur === '1';
    const n = signs.length;
    const WELCOME_X = 90;    // où il s'arrête pour dire bienvenue (bulle entièrement visible)

    const wait   = ms => new Promise(r => setTimeout(r, G.reduce ? 0 : ms));
    const esc    = s => String(s).replace(/[&<>"']/g, m => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[m]));
    const pieces = k => k + ' pièce' + (k > 1 ? 's' : '');

    let pos = -1;          // salle devant laquelle se trouve le guide (-1 = aucune)
    let wx  = null;        // position du guide sur l'étage (null = pas encore sur l'étage)
    let cam = 0;           // décalage de la « caméra » quand l'étage est plus large que l'écran
    let busy = false;

    /* ---------- positions ---------- */
    const fits = () => { const W = floor.clientWidth || 1200; return W >= 760 && W - 120 >= n * 280; };
    function sx(i) {                                               // position de la salle i sur l'étage
        const W = floor.clientWidth || 1200, mob = W < 760;
        if (fits()) return Math.round(60 + (W - 120) * (i + .5) / n);
        return (mob ? 140 : 300) + i * (mob ? 300 : 340);
    }
    const gx = () => floor.clientWidth < 760 ? 78 : 115;        // le guide se place à droite de la porte
    const worldWidth = () => (n && !fits()) ? Math.max(floor.clientWidth, sx(n - 1) + 400) : floor.clientWidth;
    const camFor = (x) => Math.max(0, Math.min(x - floor.clientWidth / 2, worldWidth() - floor.clientWidth));
    const toScreen = (x, c = cam) => floor.getBoundingClientRect().left + x - c;   // étage -> écran

    function setCam(c, t) {
        cam = c;
        world.style.width = worldWidth() + 'px';
        world.style.setProperty('--wt', t + 's');
        world.style.transform = `translateX(${-c}px)`;
    }

    function layout() {
        signs.forEach((el, i) => el.style.left = sx(i) + 'px');
        doors.forEach((el, i) => el.style.left = sx(i) + 'px');
        if (wx !== null && !busy && !G.locked) { setCam(camFor(wx), 0); G.place(toScreen(wx)); }
        else setCam(cam, 0);
    }

    /* ---------- le guide marche sur l'étage (la caméra le suit au même rythme) ---------- */
    async function walkOnFloor(target, speed = 300) {
        const from = wx ?? target;
        const t = G.reduce ? 0 : Math.min(0.25 + Math.abs(target - from) / speed, 4);
        const c = camFor(target);
        setCam(c, t);
        wx = target;
        await G.walkTo(toScreen(target, c), { duration: t, bottom: 0 });
    }

    /* ---------- ce qu'il dit ---------- */
    function mark() {
        signs.forEach((s, i) => s.classList.toggle('is-here', i === pos));
        if (prev) prev.disabled = pos <= 0;
        if (next) next.disabled = pos >= n - 1;
        if (pos < 0) {
            G.say(intro ? intro.innerHTML
                : `<b>Bienvenue en ${YEAR}</b><br>${FUTUR ? 'Un futur imaginé : ' : ''}${TOTAL} découverte${TOTAL > 1 ? 's' : ''} dans ${n} salle${n > 1 ? 's' : ''}. Suivez-moi ›`);
        } else {
            const s = signs[pos], k = +s.dataset.nb;
            G.say(`<b>${esc(s.dataset.name)}</b><br>${pieces(k)} derrière cette porte. Entrez pour ${k > 1 ? 'les' : 'la'} découvrir !`);
        }
    }

    async function goSign(i) {
        if (busy || G.locked || wx === null || i < 0 || i >= n) return;
        busy = true; pos = i;
        G.hush();
        await walkOnFloor(sx(i) + gx());
        mark();
        busy = false;
    }

    /* ---------- arrivée : il sort de la cabine (ou entre par la gauche si la sidebar est pliée) ---------- */
    let started = false;
    async function enter() {
        if (started) return; started = true;
        busy = true;
        G.inCabin = false;
        if (!G.visible) { G.place(toScreen(-60)); G.show(); }    // sidebar pliée : il arrive du bord gauche
        else await wait(450);                                       // portes ouvertes : il attend un instant dans la cabine
        await walkOnFloor(n ? WELCOME_X : Math.round(floor.clientWidth / 2), G.SLOW);   // puis sort à pas lents
        busy = false;
        mark();
        if (!n) return;                  // étage vide : il reste au milieu avec son message
        await wait(1600);                // le temps de lire « Bienvenue en … »
        if (pos < 0) goSign(0);          // sauf si le visiteur a déjà choisi une salle
    }
    if (document.documentElement.dataset.elevator === 'open') enter();
    else document.addEventListener('elevator:open', enter, { once: true });
    setTimeout(enter, 3000);             // sécurité : si l'ascenseur ne répond pas

    /* ---------- l'ascenseur l'appelle : on arrête tout ---------- */
    document.addEventListener('elevator:call', () => { busy = true; });

    /* ---------- clic sur un cartel ou une porte : il y va, la porte s'ouvre, on entre ---------- */
    world.addEventListener('click', e => {
        const el = e.target.closest('.floor-sign, .floor-door'); if (!el) return;
        e.preventDefault();
        if (G.locked) return;
        const i = +el.dataset.i, href = el.getAttribute('href');
        (async () => {
            if (pos !== i || busy) { await goSign(i); }
            if (pos !== i) return;
            G.locked = true; G.hush();
            doors[i].classList.add('is-open');          // la porte s'ouvre…
            await wait(450);
            G.face(true);                               // …il se tourne vers elle…
            await wait(200);
            wx = sx(i);
            await G.walkTo(toScreen(sx(i)), { speed: G.SLOW });   // …entre à pas lents dans l'embrasure…
            await G.fadeOut();                          // …et disparaît à l'intérieur
            location.href = href;
        })();
    });

    prev?.addEventListener('click', () => goSign(pos - 1));
    next?.addEventListener('click', () => goSign(pos + 1));

    /* clavier : ← → pour changer de salle, Entrée pour entrer */
    document.addEventListener('keydown', e => {
        if (e.target.closest('input, textarea, select')) return;
        if (e.key === 'ArrowRight') { e.preventDefault(); goSign(pos + 1); }
        else if (e.key === 'ArrowLeft') { e.preventDefault(); goSign(pos - 1); }
        else if (e.key === 'Enter' && pos >= 0 && !e.target.closest('button, a')) signs[pos].click();
    });

    new ResizeObserver(layout).observe(floor);
    layout();
    if (prev) prev.disabled = true;
    if (next) next.disabled = n < 2;
})();
