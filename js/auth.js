// ============================================================
// auth.js — Gestion de la connexion / déconnexion
// Utilisé par index.html
// ============================================================

$(document).ready(function () {

    // ----------------------------------------------------------
    // Soumission du formulaire de connexion
    // ----------------------------------------------------------
    $('#formLogin').on('submit', function (e) {
        e.preventDefault(); // empêche le rechargement de la page

        var login = $('#login').val().trim();
        var mdp   = $('#mdp').val();

        // On masque l'erreur précédente et on affiche le spinner
        $('#erreurLogin').addClass('d-none');
        $('#spinnerConnexion').removeClass('d-none');
        $('#iconeConnexion').addClass('d-none');
        $('#btnConnexion').prop('disabled', true);

        // Requête AJAX vers le WebService auth.php
        $.ajax({
            url    : 'api/auth.php',
            method : 'POST',
            data   : {
                action : 'login',
                login  : login,
                mdp    : mdp
            },
            dataType: 'json',

            success: function (reponse) {
                if (reponse.succes) {
                    // Connexion réussie → on redirige vers le dashboard
                    window.location.href = 'dashboard.html';
                } else {
                    // Identifiants incorrects → on affiche le message d'erreur
                    afficherErreur(reponse.message);
                }
            },

            error: function () {
                afficherErreur('Erreur de communication avec le serveur.');
            },

            complete: function () {
                // On re-active le bouton dans tous les cas
                $('#spinnerConnexion').addClass('d-none');
                $('#iconeConnexion').removeClass('d-none');
                $('#btnConnexion').prop('disabled', false);
            }
        });
    });

    // ----------------------------------------------------------
    // Fonction utilitaire : afficher un message d'erreur
    // ----------------------------------------------------------
    function afficherErreur(message) {
        $('#texteErreur').text(message);
        $('#erreurLogin').removeClass('d-none');
    }

});

// ============================================================
// Fonction globale : déconnexion (appelée depuis dashboard.html)
// ============================================================
function deconnexion() {
    $.ajax({
        url    : 'api/auth.php',
        method : 'POST',
        data   : { action: 'logout' },
        dataType: 'json',
        success: function () {
            window.location.href = 'index.html';
        }
    });
}

// ============================================================
// Fonction globale : vérifier la session au chargement d'une page
// Redirige vers index.html si pas connecté
// ============================================================
function verifierSession(callbackOk) {
    $.ajax({
        url    : 'api/auth.php',
        method : 'GET',
        data   : { action: 'checkSession' },
        dataType: 'json',
        success: function (reponse) {
            if (reponse.connecte) {
                // Session valide → on appelle le callback avec les infos utilisateur
                if (typeof callbackOk === 'function') {
                    callbackOk(reponse);
                }
            } else {
                // Pas connecté → retour à la page de login
                window.location.href = 'index.html';
            }
        },
        error: function () {
            window.location.href = 'index.html';
        }
    });
}
