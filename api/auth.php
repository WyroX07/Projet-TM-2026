<?php
// ============================================================
// WebService : Authentification
// Actions disponibles (paramètre POST 'action') :
//   - login       : connexion avec login + mdp
//   - logout      : déconnexion (destruction session)
//   - checkSession: vérifie si l'utilisateur est connecté
// ============================================================

session_start();
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');

require_once 'db.php';

// On récupère l'action demandée
$action = $_POST['action'] ?? $_GET['action'] ?? '';

// ------------------------------------------------------------
// Action : login
// ------------------------------------------------------------
if ($action === 'login') {
    $login = $_POST['login'] ?? '';
    $mdp   = $_POST['mdp']   ?? '';

    // Vérification que les champs ne sont pas vides
    if (empty($login) || empty($mdp)) {
        echo json_encode(['succes' => false, 'message' => 'Login et mot de passe requis.']);
        exit;
    }

    $pdo = getConnexion();

    // Requête préparée pour éviter les injections SQL
    $req = $pdo->prepare('SELECT * FROM utilisateur WHERE login = ?');
    $req->execute([$login]);
    $utilisateur = $req->fetch();

    // On vérifie le mot de passe haché
    if ($utilisateur && password_verify($mdp, $utilisateur['mdp'])) {
        // On sauvegarde les infos de l'utilisateur en session
        $_SESSION['idUtilisateur'] = $utilisateur['idUtilisateur'];
        $_SESSION['nom']           = $utilisateur['nom'];
        $_SESSION['prenom']        = $utilisateur['prenom'];
        $_SESSION['role']          = $utilisateur['role'];
        $_SESSION['login']         = $utilisateur['login'];

        echo json_encode([
            'succes' => true,
            'role'   => $utilisateur['role'],
            'nom'    => $utilisateur['prenom'] . ' ' . $utilisateur['nom']
        ]);
    } else {
        echo json_encode(['succes' => false, 'message' => 'Login ou mot de passe incorrect.']);
    }
    exit;
}

// ------------------------------------------------------------
// Action : logout
// ------------------------------------------------------------
if ($action === 'logout') {
    session_destroy();
    echo json_encode(['succes' => true]);
    exit;
}

// ------------------------------------------------------------
// Action : checkSession
// Retourne les infos de l'utilisateur connecté
// ------------------------------------------------------------
if ($action === 'checkSession') {
    if (isset($_SESSION['idUtilisateur'])) {
        echo json_encode([
            'connecte' => true,
            'role'     => $_SESSION['role'],
            'nom'      => $_SESSION['prenom'] . ' ' . $_SESSION['nom']
        ]);
    } else {
        echo json_encode(['connecte' => false]);
    }
    exit;
}

// Action inconnue
echo json_encode(['erreur' => 'Action non reconnue.']);
