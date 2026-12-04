<?php
/* =========================================================
   Page ÉTAGE (floor) – incluse par index.php
   Disponibles ici : $pdo, $year, $isLogged, e()
   URL : index.php?page=floor&year=2045
   ========================================================= */

$floor    = null;   // étage + couleur de l'année
$sections = [];     // salles de l'étage
$dbError  = false;

if ($pdo instanceof PDO) {
    try {
        // l'étage et sa couleur
        $stmt = $pdo->prepare(
            'SELECT a.etage, co.nom AS couleur, co.code_hex, co.description
             FROM annee a
             JOIN couleur co ON co.id_couleur = a.id_couleur
             WHERE a.annee = :year'
        );
        $stmt->execute(['year' => $year]);
        $floor = $stmt->fetch(PDO::FETCH_ASSOC) ?: null;

        // les salles (sections) et leur nombre d'avancées
        $stmt = $pdo->prepare(
            'SELECT s.id_section, c.id_categorie, c.nom, c.icone, COUNT(av.id_avancee) AS nb
             FROM annee a
             JOIN section s       ON s.id_annee = a.id_annee
             JOIN categorie c     ON c.id_categorie = s.id_categorie
             LEFT JOIN avancee av ON av.id_section = s.id_section
             WHERE a.annee = :year
             GROUP BY s.id_section, c.id_categorie, c.nom, c.icone
             ORDER BY s.id_section'
        );
        $stmt->execute(['year' => $year]);
        $sections = $stmt->fetchAll(PDO::FETCH_ASSOC);
    } catch (PDOException $ex) {
        $dbError = true;
    }
} else {
    $dbError = true;
}

$total  = array_sum(array_column($sections, 'nb'));
$isFutur = $year > 2026;
$pieces = fn(int $n): string => $n . ' pièce' . ($n > 1 ? 's' : '');

// couleur sûre pour l'attribut style (format #RRGGBB uniquement)
$hex = ($floor && preg_match('/^#[0-9a-fA-F]{6}$/', $floor['code_hex'])) ? $floor['code_hex'] : null;
?>
<section class="floor" id="floor" aria-label="Étage <?= e($year) ?>"
         data-year="<?= e($year) ?>" data-total="<?= e($total) ?>" data-futur="<?= $isFutur ? '1' : '0' ?>">

    <!-- Pastille : couleur de l'année (table couleur) -->
    <?php if ($floor): ?>
        <aside class="floor-swatch">
            <i style="background: <?= e($hex ?? 'var(--grey)') ?>"></i>
            <div>
                <b>Couleur de <?= e($year) ?> : <?= e($floor['couleur']) ?></b>
                <p><?= e($floor['description']) ?></p>
            </div>
        </aside>
    <?php endif; ?>

    <!-- Flèches salle précédente / suivante -->
    <?php if ($sections): ?>
        <button class="btn btn--round floor-ctl floor-prev" id="floor-prev" type="button" aria-label="Salle précédente">‹</button>
        <button class="btn btn--round floor-ctl floor-next" id="floor-next" type="button" aria-label="Salle suivante">›</button>
    <?php endif; ?>

    <!-- Scène : cartels, portes, guide -->
    <div class="floor-scene">
        <div class="floor-world" id="floor-world">

            <?php foreach ($sections as $i => $s): ?>
                <?php $href = '?page=salle&year=' . $year . '&categorie=' . (int) $s['id_categorie']; ?>
                <a class="floor-sign" href="<?= e($href) ?>" data-i="<?= $i ?>"
                   data-name="<?= e($s['nom']) ?>" data-nb="<?= (int) $s['nb'] ?>"
                   aria-label="Salle <?= e($s['nom']) ?>, <?= $pieces((int) $s['nb']) ?>">
                    <span class="floor-plate">
                        <span class="floor-plate__label">Salle</span>
                        <span class="floor-plate__title"><?= e($s['nom']) ?></span>
                        <small><?= $pieces((int) $s['nb']) ?></small>
                    </span>
                </a>
                <a class="floor-door" href="<?= e($href) ?>" data-i="<?= $i ?>" aria-label="Entrer dans la salle <?= e($s['nom']) ?>">
                    <svg viewBox="0 0 84 132" aria-hidden="true">
                        <defs><linearGradient id="floor-dl<?= $i ?>" x1="0" x2="1"><stop offset="0" stop-color="#dcc08a"/><stop offset="1" stop-color="#F7F5F0"/></linearGradient></defs>
                        <rect x="2" y="2" width="80" height="130" rx="4" fill="url(#floor-dl<?= $i ?>)" stroke="#342B24" stroke-width="4"/>
                        <g class="floor-leaf"><path d="M4 4 L50 14 L50 122 L4 132 Z" fill="#5A4030"/><circle cx="43" cy="71" r="3" fill="#C6A15B"/></g>
                    </svg>
                </a>
            <?php endforeach; ?>

            <!-- Le guide -->
            <div class="floor-guide" id="floor-guide">
                <svg viewBox="0 0 40 88" aria-hidden="true">
                    <g stroke="currentColor" stroke-width="4" stroke-linecap="round" fill="none">
                        <circle cx="20" cy="10" r="8"/><path d="M20 18v30"/>
                        <path class="a1" d="M20 26 10 42"/><path class="a2" d="M20 26l10 16"/>
                        <path class="l1" d="M20 48 12 86"/><path class="l2" d="M20 48l8 38"/>
                    </g>
                </svg>
                <div class="bubble floor-hint" id="floor-hint" aria-live="polite">
                    <?php if ($dbError): ?>
                        <b>Oups…</b><br>Impossible de lire la base de données.
                    <?php elseif (!$sections): ?>
                        <b>Étage <?= e($year) ?></b><br>Aucune salle n'est encore ouverte ici.
                    <?php else: ?>
                        <b>Bienvenue en <?= e($year) ?></b><br>
                        <?= $isFutur ? 'Un futur imaginé : ' : '' ?><?= e($total) ?> découverte<?= $total > 1 ? 's' : '' ?>
                        dans <?= count($sections) ?> salle<?= count($sections) > 1 ? 's' : '' ?>. Suivez-moi ›
                    <?php endif; ?>
                </div>
            </div>

        </div>
    </div>
</section>
