<?php
// année au chargement (vient de index.php, sinon 2026)
$current = $year ?? 2026;
?>
<!-- bouton pour plier / déplier -->
<button id="toggle-sidebar" class="toggle-sidebar" aria-controls="sidebar" aria-expanded="true">
    <span aria-hidden="true">▥</span> Ascenseur
</button>

<aside id="sidebar" class="sidebar" aria-label="Navigation par année">

    <!-- panneau des boutons -->
    <nav class="elevator-panel" aria-label="Choisir une année">
        <span class="screw screw--left"></span>
        <span class="screw screw--right"></span>

        <div class="years-grid">
            <?php for ($y = 2046; $y >= 2006; $y--): ?>
                <button class="year-btn<?= $y === $current ? ' is-active' : '' ?>"
                        data-year="<?= $y ?>"
                        aria-pressed="<?= $y === $current ? 'true' : 'false' ?>">
                    <span class="year-label"><?= $y ?></span>
                </button>
            <?php endfor; ?>
        </div>
    </nav>

    <!-- le tube dans lequel l'ascenseur défile -->
    <div class="shaft" aria-hidden="true">
        <div class="shaft-walls" id="shaft-walls"></div>

        <!-- l'ascenseur, collé en bas du tube -->
        <div class="elevator">
            <div class="elevator-top">
                <span class="elevator-arrow" id="elevator-arrow">•</span>
                <span class="elevator-display" id="floor-label"><?= $current ?></span>
            </div>

            <!-- face avant dorée, pleine -->
            <div class="elevator-frame" id="elevator-frame">
                <span class="elevator-door elevator-door--left"></span>
                <span class="elevator-door elevator-door--right"></span>
            </div>
        </div>
    </div>

    <!-- annonce pour les lecteurs d'écran -->
    <p id="elevator-status" class="sr-only" aria-live="polite"></p>
</aside>

<!-- le guide vit sur la page, à côté de l'ascenseur -->
<svg class="guide" id="guide" viewBox="0 0 40 80" aria-hidden="true">
    <circle cx="20" cy="12" r="8" />
    <line x1="20" y1="20" x2="20" y2="50" />
    <line x1="20" y1="28" x2="8"  y2="42" />
    <line x1="20" y1="28" x2="32" y2="42" />
    <line x1="20" y1="50" x2="10" y2="76" />
    <line x1="20" y1="50" x2="30" y2="76" />
</svg>