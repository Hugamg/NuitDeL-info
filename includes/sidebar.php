<?php
// année au chargement (vient de index.php, sinon 2026)
$current = $year ?? 2026;

// 2026 = RDC, le futur au-dessus, le passé au sous-sol
function floorLabel(int $y): string {
    $f = $y - 2026;
    return $f === 0 ? 'RDC' : ($f > 0 ? "+$f" : (string) $f);
}
?>
<!-- bouton pour plier / déplier -->
<button id="toggle-sidebar" class="toggle-sidebar" aria-controls="sidebar" aria-expanded="true">
    <span aria-hidden="true">▥</span> Ascenseur
</button>

<aside id="sidebar" class="sidebar" aria-label="Navigation par année">

    <!-- panneau de boutons (nom différent de .panel de base.css) -->
    <nav class="elevator-panel" aria-label="Choisir une année">
        <button class="arrow" data-step="1" aria-label="Monter d'une année">
            ▲ <small>Monter</small>
        </button>

        <div class="years-grid">
            <?php for ($y = 2046; $y >= 2006; $y--): ?>
                <button class="year-btn<?= $y === $current ? ' is-active' : '' ?>"
                        data-year="<?= $y ?>"
                        aria-pressed="<?= $y === $current ? 'true' : 'false' ?>">
                    <?= $y ?>
                </button>
            <?php endfor; ?>
        </div>

        <button class="arrow" data-step="-1" aria-label="Descendre d'une année">
            ▼ <small>Descendre</small>
        </button>
    </nav>

    <!-- cage d'ascenseur -->
    <div class="shaft" aria-hidden="true">
        <div class="cabin" id="cabin">
            <div class="cabin-display">
                étage <strong id="floor-label"><?= floorLabel($current) ?></strong>
            </div>

            <div class="cabin-inside">
                <!-- le guide (bonhomme) -->
                <svg class="guide" id="guide" viewBox="0 0 40 80">
                    <circle cx="20" cy="12" r="8" />
                    <line x1="20" y1="20" x2="20" y2="50" />
                    <line x1="20" y1="28" x2="8"  y2="42" />
                    <line x1="20" y1="28" x2="32" y2="42" />
                    <line x1="20" y1="50" x2="10" y2="76" />
                    <line x1="20" y1="50" x2="30" y2="76" />
                </svg>

                <!-- portes de la cabine -->
                <span class="door door--left"></span>
                <span class="door door--right"></span>
            </div>
        </div>
    </div>

    <!-- annonce pour les lecteurs d'écran -->
    <p id="elevator-status" class="sr-only" aria-live="polite"></p>
</aside>