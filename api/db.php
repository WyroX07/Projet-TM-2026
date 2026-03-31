<?php
// ============================================================
// Connexion à la base de données via PDO
// À inclure dans tous les fichiers PHP de l'API
// ============================================================

// Paramètres de connexion — à adapter selon l'hébergeur
define('DB_HOST', 'localhost');
define('DB_NAME', 'ludotheque');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_CHARSET', 'utf8mb4');

// Fonction qui retourne une connexion PDO
function getConnexion() {
    $dsn = 'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=' . DB_CHARSET;

    // Options PDO : afficher les erreurs, retourner des tableaux associatifs
    $options = [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES   => false,
    ];

    try {
        $pdo = new PDO($dsn, DB_USER, DB_PASS, $options);
        return $pdo;
    } catch (PDOException $e) {
        // On retourne une erreur JSON propre au lieu d'afficher l'erreur PHP
        header('Content-Type: application/json');
        http_response_code(500);
        echo json_encode(['erreur' => 'Connexion à la base de données impossible.']);
        exit;
    }
}
