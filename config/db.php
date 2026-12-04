<?php
/* =========================================================
   Connexion à la base de données (PDO)
   Utilisation : $pdo = db();
   Réglages par défaut = Wamp (root sans mot de passe).
   Si config/config.php définit DB_HOST, DB_NAME, DB_USER ou DB_PASS,
   ce sont ces valeurs qui sont utilisées.
   ========================================================= */

if (is_file(__DIR__ . '/config.php')) {
    require_once __DIR__ . '/config.php';
}

function db(): PDO
{
    static $pdo = null;          // une seule connexion par requête
    if ($pdo instanceof PDO) {
        return $pdo;
    }

    $host = defined('DB_HOST') ? DB_HOST : 'localhost';
    $name = defined('DB_NAME') ? DB_NAME : 'chronos2046';
    $user = defined('DB_USER') ? DB_USER : 'root';
    $pass = defined('DB_PASS') ? DB_PASS : 'Ecl!pse@71@';

    try {
        $pdo = new PDO(
            "mysql:host=$host;dbname=$name;charset=utf8mb4",
            $user,
            $pass,
            [
                PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,  // erreurs SQL = exceptions
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,        // tableaux associatifs
                PDO::ATTR_EMULATE_PREPARES   => false,                   // vraies requêtes préparées
            ]
        );
    } catch (PDOException $e) {
        // message simple pour le visiteur, détail dans le log PHP
        error_log('Connexion BDD impossible : ' . $e->getMessage());
        http_response_code(500);
        exit('Base de données indisponible. Vérifie que MySQL est lancé et que la base « ' . $name . ' » existe.');
    }

    return $pdo;
}
