<?php
/* =========================================================
   Page INVENTION (détail d'une avancée) – incluse par index.php
   URL : index.php?page=invention&year=2023&id=12   (id = id_avancee)
   Disponibles ici : $pdo, $year, $isLogged, e()
   ========================================================= */

$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

$a = null;
$pieces = [];
$precedente = $suivante = null;

if ($id) {
    // --- La pièce + sa salle (année, catégorie, couleur) ----------------------
    $stmt = $pdo->prepare(
        'SELECT av.id_avancee, av.titre, av.description, av.image_url, av.image_alt,
                av.date_creation, av.source_url, av.id_section,
                cat.id_categorie, cat.nom AS categorie,
                a.annee, a.etage,
                c.nom AS couleur_nom, c.code_hex, c.description AS couleur_description
           FROM avancee av
           JOIN section s     ON s.id_section     = av.id_section
           JOIN categorie cat ON cat.id_categorie = s.id_categorie
           JOIN annee a       ON a.id_annee       = s.id_annee
           JOIN couleur c     ON c.id_couleur     = a.id_couleur
          WHERE av.id_avancee = :id'
    );
    $stmt->execute(['id' => $id]);
    $a = $stmt->fetch(PDO::FETCH_ASSOC) ?: null;
}

if ($a) {
    // --- Pièce précédente / suivante dans la même salle (même ordre que salle.php)
    $st = $pdo->prepare(
        'SELECT id_avancee FROM avancee
          WHERE id_section = :s
          ORDER BY date_creation DESC, id_avancee'
    );
    $st->execute(['s' => $a['id_section']]);
    $pieces = array_map('intval', $st->fetchAll(PDO::FETCH_COLUMN));
    $i = array_search((int) $a['id_avancee'], $pieces, true);
    if ($i !== false) {
        $precedente = $pieces[$i - 1] ?? null;
        $suivante   = $pieces[$i + 1] ?? null;
    }

    // --- Log de consultation (visiteur connecté uniquement) -------------------
    // ADAPTE la clé de session si ton login stocke l'id autrement.
    $userId = $isLogged ? (int) ($_SESSION['id_utilisateur'] ?? $_SESSION['user_id'] ?? 0) : 0;
    if ($userId > 0) {
        try {
            $pdo->prepare('INSERT INTO log_consultation (id_utilisateur, id_avancee) VALUES (:u, :a)')
                ->execute(['u' => $userId, 'a' => $a['id_avancee']]);
        } catch (PDOException $ex) {
            // un log raté ne doit jamais casser la page
        }
    }
}

// --- Helpers d'affichage ------------------------------------------------------
function urlInventionPiece(int $annee, int $id): string
{
    return '?page=invention&year=' . $annee . '&id=' . $id;
}
function dateFr(?string $d): ?string
{
    if (!$d) return null;
    $t = DateTime::createFromFormat('Y-m-d', substr($d, 0, 10));
    if (!$t) return null;
    $mois = ['janvier','février','mars','avril','mai','juin','juillet','août','septembre','octobre','novembre','décembre'];
    return (int) $t->format('j') . ($t->format('j') === '1' ? 'er' : '') . ' ' . $mois[(int) $t->format('n') - 1] . ' ' . $t->format('Y');
}

$urlEtage = '?page=floor&year=' . $year;

if ($a) {
    $annee    = (int) $a['annee'];
    $badge    = $annee <= 2026 ? 'Fait réel' : 'Futur imaginé';   // même règle que salle.php
    $accent   = preg_match('/^#[0-9a-fA-F]{6}$/', $a['code_hex']) ? $a['code_hex'] : null;
    $urlSalle = '?page=salle&year=' . $annee . '&categorie=' . (int) $a['id_categorie'];
    $dateTxt  = dateFr($a['date_creation']);
    $source   = filter_var($a['source_url'] ?? '', FILTER_VALIDATE_URL);
    if ($source && !preg_match('#^https?://#i', $source)) $source = false;
    $paragraphes = preg_split('/\R{2,}/', trim((string) $a['description'])) ?: [];
}
?>

<?php if (!$a): ?>
    <div class="invention">
        <p class="muted">Cette pièce n'existe pas.</p>
        <a class="btn" href="<?= e($urlEtage) ?>">← Retour à l'étage</a>
    </div>
<?php else: ?>
    <div class="invention" <?= $accent ? 'style="--accent: ' . e($accent) . '"' : '' ?>>

        <nav class="invention__nav" aria-label="Navigation entre les pièces de la salle">
            <?php if ($precedente !== null): ?>
                <a class="btn btn--icon" href="<?= e(urlInventionPiece($annee, $precedente)) ?>" aria-label="Pièce précédente">←</a>
            <?php else: ?>
                <span class="btn btn--icon" aria-disabled="true" aria-label="Pas de pièce précédente">←</span>
            <?php endif; ?>

            <a class="btn btn--icon" href="<?= e($urlSalle) ?>" aria-label="Fermer la fiche et revenir à la salle <?= e($a['categorie']) ?>">×</a>

            <?php if ($suivante !== null): ?>
                <a class="btn btn--icon" href="<?= e(urlInventionPiece($annee, $suivante)) ?>" aria-label="Pièce suivante">→</a>
            <?php else: ?>
                <span class="btn btn--icon" aria-disabled="true" aria-label="Pas de pièce suivante">→</span>
            <?php endif; ?>
        </nav>

        <article class="card invention__card">
            <?php if (!empty($a['image_url'])): ?>
                <figure class="invention__figure">
                    <img src="<?= e($a['image_url']) ?>" alt="<?= e($a['image_alt'] ?? $a['titre']) ?>"
                         onerror="this.closest('figure').remove()">
                </figure>
            <?php endif; ?>

            <div class="invention__body">
                <p class="muted invention__fil">
                    <?= e($annee) ?> · étage <?= e($a['etage']) ?> ·
                    <a href="<?= e($urlSalle) ?>">Salle <?= e($a['categorie']) ?></a>
                </p>

                <div class="invention__meta">
                    <span class="badge"><?= e($badge) ?></span>
                    <?php if ($dateTxt): ?><span class="muted"><?= e($dateTxt) ?></span><?php endif; ?>
                </div>

                <h1><?= e($a['titre']) ?></h1>

                <div class="invention__texte">
                    <?php foreach ($paragraphes as $p): ?>
                        <p><?= nl2br(e($p)) ?></p>
                    <?php endforeach; ?>
                </div>

                <?php if ($source): ?>
                    <a class="btn" href="<?= e($source) ?>" target="_blank" rel="noopener noreferrer">
                        Voir la source<span class="sr-only"> (s'ouvre dans un nouvel onglet)</span> ↗
                    </a>
                <?php endif; ?>
            </div>
        </article>

        <aside class="card invention__couleur" aria-label="Couleur de l'étage">
            <i aria-hidden="true"></i>
            <div>
                <b>Étage <?= e($a['etage']) ?> · <?= e($a['couleur_nom']) ?></b>
                <p class="muted"><?= e($a['couleur_description']) ?></p>
            </div>
        </aside>

        <a class="btn invention__retour" href="<?= e($urlSalle) ?>">← Retour à la salle <?= e($a['categorie']) ?></a>
    </div>
<?php endif; ?>
