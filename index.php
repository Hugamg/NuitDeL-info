<?php
declare(strict_types=1);

session_start();

// connexion BDD : désactivée pour le moment, on la réactivera quand la BDD sera prête
require __DIR__ . '/config/db.php';
$pdo = db();

// page demandée, limitée à une liste autorisée
// 👉 AJOUT PAGE (1/3) : ajouter ici le nom de la nouvelle page
//    ex : 'login', 'register', 'profile'...
//    le fichier correspondant devra s'appeler pages/<nom>.php
$pages = ['home', 'floor', 'salle', 'category', 'invention'];
$page  = $_GET['page'] ?? 'home';
if (!in_array($page, $pages, true)) {
    $page = 'home';
}

// année demandée, entre 2006 et 2046 (2026 par défaut)
$year = filter_input(INPUT_GET, 'year', FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 2006, 'max_range' => 2046],
]) ?: 2026;

$isLogged = isset($_SESSION['user_id']);

// petit raccourci pour échapper l'affichage
function e(mixed $v): string {
    return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8');
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Musée numérique</title>

    <!-- police des titres -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@600&display=swap" rel="stylesheet">

    <!-- base d'abord, puis un fichier par fonctionnalité -->
    <link rel="stylesheet" href="assets/css/base.css">
    <link rel="stylesheet" href="assets/css/sidebar.css">
    <link rel="stylesheet" href="assets/css/floor.css">
    <link rel="stylesheet" href="assets/css/salle.css">
    <link rel="stylesheet" href="assets/css/guide.css">
    <link rel="stylesheet" href="assets/css/invention.css">
</head>
<body>
<div class="layout">

    <!-- sidebar : ascenseur + boutons des années (Dev 1) -->
    <?php include __DIR__ . '/includes/sidebar.php'; ?>

    <!-- barre du haut : retour au musée + roue -->
    <nav class="topbar" aria-label="Navigation principale">
        <a class="btn btn--primary" href="?page=home&year=<?= e($year) ?>">Musée</a>
        <button class="btn" id="open-wheel" <?= $isLogged ? '' : 'aria-disabled="true" title="Connecte-toi pour jouer"' ?>>
            Roulette du temps
        </button>
    </nav>

    <!-- contenu : la page choisie (portes, inventions, détails) -->
    <main id="museum" class="main" data-page="<?= e($page) ?>" data-year="<?= e($year) ?>">
        <?php
        // rien à toucher ici : la page est incluse automatiquement
        // si son nom est dans $pages et que pages/<nom>.php existe
        $file = __DIR__ . "/pages/$page.php";
        if (is_file($file)) {
            include $file;
        } else {
            echo '<p class="muted">Page en construction.</p>';
        }
        ?>
    </main>

</div>

<!-- bibliothèque d'animation -->
<script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>

<!-- un script par fonctionnalité -->
<script src="assets/js/guide.js" defer></script>      <!-- le guide unique : AVANT les autres -->
<script src="assets/js/elevator.js" defer></script>
<script src="assets/js/floor.js" defer></script>
<script src="assets/js/salle.js" defer></script>
<!-- 👉 AJOUT PAGE (3/3) : le JS de la nouvelle page, avec defer
     ex : <script src="assets/js/doors.js" defer></script>
          <script src="assets/js/wheel.js" defer></script>
          <script src="assets/js/nav.js" defer></script> -->

</body>
</html>
