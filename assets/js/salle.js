/* ===== Page SALLE – le guide (guide.js) entre dans la salle et commente ===== */
(() => {
    const say = document.getElementById('salle-say');   // texte préparé par salle.php
    const G = window.Guide;
    if (!say || !G) return;   // ce script est chargé partout : on ne fait rien hors de la page salle

    const spot = () => innerWidth - 90;   // sa place : en bas à droite de la salle

    // il entre par la droite, s'arrête, puis parle
    G.place(innerWidth + 40);
    G.show();
    G.walkTo(spot(), { speed: G.SLOW }).then(() => { if (!G.locked) { G.face(true); G.say(say.innerHTML); } });

    // la fenêtre change de taille : il reste à sa place
    addEventListener('resize', () => { if (!G.locked) G.place(spot()); });
})();
