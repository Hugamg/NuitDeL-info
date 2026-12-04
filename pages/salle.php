<?php
/* =========================================================
   Page SALLE – incluse par index.php
   URL : index.php?page=salle&year=2045&categorie=6   (categorie = id_categorie)
   Disponibles ici : $pdo, $year, $isLogged, e()
   ========================================================= */

$idCategorie = filter_input(INPUT_GET, 'categorie', FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 1],
]);

$salle    = null;
$avancees = [];
$precedente = $suivante = null;

// --- Salle précédente / suivante (même catégorie, autre année) ----------------
function anneeVoisine(PDO $pdo, int $idCategorie, int $annee, bool $suivante): ?int
{
    $sql = 'SELECT a.annee FROM section s
              JOIN annee a ON a.id_annee = s.id_annee
             WHERE s.id_categorie = :cat AND a.annee ' . ($suivante ? '>' : '<') . ' :annee
             ORDER BY a.annee ' . ($suivante ? 'ASC' : 'DESC') . ' LIMIT 1';
    $st = $pdo->prepare($sql);
    $st->execute(['cat' => $idCategorie, 'annee' => $annee]);
    $v = $st->fetchColumn();
    return $v === false ? null : (int) $v;
}
function urlSalle(int $annee, int $idCategorie): string
{
    return '?page=salle&year=' . $annee . '&categorie=' . $idCategorie;
}

if ($idCategorie) {
    // --- La salle (année + catégorie + couleur) -------------------------------
    $stmt = $pdo->prepare(
        'SELECT a.annee, a.etage, s.id_section, cat.id_categorie, cat.nom AS categorie,
                c.nom AS couleur_nom, c.code_hex, c.description AS couleur_description
           FROM section s
           JOIN annee a       ON a.id_annee       = s.id_annee
           JOIN categorie cat ON cat.id_categorie = s.id_categorie
           JOIN couleur c     ON c.id_couleur     = a.id_couleur
          WHERE a.annee = :annee AND cat.id_categorie = :cat'
    );
    $stmt->execute(['annee' => $year, 'cat' => $idCategorie]);
    $salle = $stmt->fetch(PDO::FETCH_ASSOC) ?: null;
}

if ($salle) {
    // --- Les avancées exposées dans la salle ----------------------------------
    $stmt = $pdo->prepare(
        'SELECT id_avancee, titre, description, image_url, image_alt, date_creation
           FROM avancee
          WHERE id_section = :section
          ORDER BY date_creation DESC, id_avancee'
    );
    $stmt->execute(['section' => $salle['id_section']]);
    $avancees = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $precedente = anneeVoisine($pdo, $idCategorie, $year, false);
    $suivante   = anneeVoisine($pdo, $idCategorie, $year, true);
}

// Pas de colonne « type » en BDD : jusqu'à 2026 = fait réel, après = futur imaginé
$badge  = $year <= 2026 ? 'Fait réel' : 'Futur imaginé';
$accent = ($salle && preg_match('/^#[0-9a-fA-F]{6}$/', $salle['code_hex'])) ? $salle['code_hex'] : null;
$urlEtage = '?page=floor&year=' . $year;   // bouton « fermer » : retour à l'étage
?>

<?php if (!$salle): ?>
    <div class="salle">
        <p class="muted">Cette salle n'existe pas à l'étage <?= e($year) ?>.</p>
        <a class="btn" href="<?= e($urlEtage) ?>">← Retour à l'étage</a>
    </div>
<?php else: ?>
    <div class="salle" <?= $accent ? 'style="--accent: ' . e($accent) . '"' : '' ?>>

        <nav class="salle__nav" aria-label="Navigation de la salle">
            <?php if ($precedente !== null): ?>
                <a class="btn btn--icon" href="<?= e(urlSalle($precedente, $idCategorie)) ?>" aria-label="Année précédente (<?= $precedente ?>)">←</a>
            <?php else: ?>
                <span class="btn btn--icon" aria-disabled="true" aria-label="Pas d'année précédente">←</span>
            <?php endif; ?>

            <a class="btn btn--icon" href="<?= e($urlEtage) ?>" aria-label="Fermer la salle et revenir à l'étage">×</a>

            <?php if ($suivante !== null): ?>
                <a class="btn btn--icon" href="<?= e(urlSalle($suivante, $idCategorie)) ?>" aria-label="Année suivante (<?= $suivante ?>)">→</a>
            <?php else: ?>
                <span class="btn btn--icon" aria-disabled="true" aria-label="Pas d'année suivante">→</span>
            <?php endif; ?>
        </nav>

        <header class="salle__header">
            <p class="muted"><?= e($salle['annee']) ?> · étage <?= e($salle['etage']) ?></p>
            <h2>Salle <?= e($salle['categorie']) ?></h2>
        </header>

        <?php if (!$avancees): ?>
            <p class="muted">Aucune pièce dans cette salle pour le moment.</p>
        <?php endif; ?>

        <ul class="cartes">
            <?php foreach ($avancees as $a): ?>
                <li>
                    <a class="card carte" href="?page=invention&year=<?= e($year) ?>&id=<?= (int) $a['id_avancee'] ?>">
                        <span class="carte__annee"><?= e($salle['annee']) ?></span>
                        <div class="carte__corps">
                            <span class="badge"><?= e($badge) ?></span>
                            <h3><?= e($a['titre']) ?></h3>
                            <p class="carte__texte"><?= e($a['description']) ?></p>
                        </div>
                        <?php if (!empty($a['image_url'])): ?>
                            <img class="carte__image" src="<?= e($a['image_url']) ?>" alt="<?= e($a['image_alt'] ?? $a['titre']) ?>"
                                 loading="lazy" onerror="this.remove()">
                        <?php endif; ?>
                    </a>
                </li>
            <?php endforeach; ?>
        </ul>

        <!-- Le guide : il entre dans la salle et commente -->
        <?php $n = count($avancees); ?>
        <div class="salle-guide">
            <div class="bubble salle-guide__bulle" aria-live="polite">
                <b>Salle <?= e($salle['categorie']) ?></b><br>
                <?php if ($n): ?>
                    <?= $n ?> pièce<?= $n > 1 ? 's' : '' ?> en <?= e($salle['annee']) ?>.
                    Cliquez une pièce pour lire sa fiche complète.
                <?php else: ?>
                    Cette salle est encore vide… Revenez bientôt !
                <?php endif; ?>
            </div>
            <svg class="salle-guide__perso" viewBox="0 0 40 88" aria-hidden="true">
                <g stroke="currentColor" stroke-width="4" stroke-linecap="round" fill="none">
                    <circle cx="20" cy="10" r="8"/><path d="M20 18v30"/>
                    <path class="a1" d="M20 26 10 42"/><path class="a2" d="M20 26l10 16"/>
                    <path class="l1" d="M20 48 12 86"/><path class="l2" d="M20 48l8 38"/>
                </g>
            </svg>
        </div>
    </div>
<?php endif; ?>
