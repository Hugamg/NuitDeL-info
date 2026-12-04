/* =========================================================
   LE GUIDE : un seul et unique bonhomme pour tout le musée
   Il vit au-dessus de la page (position fixe) : il peut donc être
   dans la cabine de l'ascenseur, marcher sur l'étage ou dans la salle
   sans jamais être remplacé par un autre.
   Les autres scripts lui donnent des ordres :
     Guide.place(x)       le pose sans animation (x = centre, en px depuis la gauche de l'écran)
     Guide.walkTo(x)      le fait marcher jusqu'à x (renvoie une promesse)
     Guide.say(html)      affiche sa bulle / Guide.hush() la cache
     Guide.clipBetween()  le cache derrière les portes de l'ascenseur
   À charger AVANT elevator.js, floor.js et salle.js.
   ========================================================= */
window.Guide = (() => {
    const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
    const SPEED  = 300;   // vitesse de marche en px/s
    const SLOW   = 110;   // pas lents : sortie de l'ascenseur, entrée dans une salle
    const HALF   = 30;    // demi-largeur du bonhomme

    const el = document.createElement('div');
    el.className = 'mguide is-hidden';
    el.id = 'mguide';
    el.innerHTML =
        '<div class="bubble mguide__bulle" aria-live="polite"></div>' +
        '<svg class="mguide__perso" viewBox="0 0 40 88" aria-hidden="true">' +
        '<g stroke="currentColor" stroke-width="4" stroke-linecap="round" fill="none">' +
        '<circle cx="20" cy="10" r="8"/><path d="M20 18v30"/>' +
        '<path class="a1" d="M20 26 10 42"/><path class="a2" d="M20 26l10 16"/>' +
        '<path class="l1" d="M20 48 12 86"/><path class="l2" d="M20 48l8 38"/>' +
        '</g></svg>';
    document.body.appendChild(el);
    const bulle = el.querySelector('.mguide__bulle');

    let x = -100, bottom = 0, walkTimer = null;

    function apply(t) {
        el.style.transitionDuration = t + 's, .6s';   // 1re valeur : la marche, 2e : le fondu
        el.style.transform = `translate(${x - HALF}px, ${-bottom}px)`;
        el.classList.toggle('is-flip', x + 230 > innerWidth);   // près du bord droit : bulle à gauche
    }

    const G = {
        reduce,
        SLOW,
        inCabin: false,   // vrai quand il attend dans la cabine de l'ascenseur
        locked: false,    // vrai quand l'ascenseur l'a appelé : les pages ne le commandent plus
        get x() { return x; },
        get visible() { return !el.classList.contains('is-hidden'); },

        place(nx, nb = 0) { clearTimeout(walkTimer); el.classList.remove('is-walking'); x = nx; bottom = nb; apply(0); },

        walkTo(nx, opts = {}) {
            const nb = opts.bottom ?? bottom;
            const d  = Math.abs(nx - x);
            const t  = reduce ? 0 : (opts.duration ?? Math.min(0.25 + d / (opts.speed ?? SPEED), 4));
            if (d < 2 && nb === bottom) return Promise.resolve();
            if (d >= 2) el.classList.toggle('is-left', nx < x);
            el.classList.add('is-walking');
            x = nx; bottom = nb; apply(t);
            clearTimeout(walkTimer);
            return new Promise((done) => {
                walkTimer = setTimeout(() => { el.classList.remove('is-walking'); done(); }, t * 1000);
            });
        },

        say(html) { bulle.innerHTML = html; el.classList.add('is-talking'); },
        hush()    { el.classList.remove('is-talking'); },
        show()    { el.classList.remove('is-hidden', 'is-gone'); },
        fadeOut() { el.classList.add('is-gone'); return new Promise(r => setTimeout(r, reduce ? 0 : 600)); },
        hide()    { el.classList.add('is-hidden'); },
        face(left) { el.classList.toggle('is-left', !!left); },

        // ne laisse voir que la partie entre deux bords (les portes de la cabine)
        clipBetween(left, right) {
            const r = el.getBoundingClientRect();
            const l = Math.max(0, left - r.left), rr = Math.max(0, r.right - right);
            el.style.clipPath = (l + rr >= r.width) ? 'inset(0 50% 0 50%)' : `inset(0 ${rr}px 0 ${l}px)`;
        },
        clearClip() { el.style.clipPath = ''; },
    };
    return G;
})();
