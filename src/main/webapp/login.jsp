<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>MedCare - Connexion</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', Arial, sans-serif;
    background: #dcefe5;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    color: #244d3d;
}

.main-container {
    flex: 1;
    width: 100%;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 30px 20px;
}

.card {
    background: white;
    width: 100%;
    max-width: 560px;
    padding: 48px;
    border-radius: 20px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.08);
}

.logo {
    display: flex;
    justify-content: center;
    margin-bottom: 20px;
}

.logo svg {
    width: 60px;
    height: 60px;
}

h1 {
    color: #245c43;
    font-size: 27px;
    margin-bottom: 10px;
}

.subtitle {
    color: #666;
    margin-bottom: 30px;
    font-size: 15px;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    font-size: 14px;
    font-weight: bold;
    color: #285d43;
}

input {
    width: 100%;
    padding: 14px;
    border: 1.5px solid #cfd8dc;
    border-radius: 9px;
    font-size: 15px;
    outline: none;
    transition: 0.3s;
}

input:focus {
    border-color: #245c43;
    box-shadow: 0 0 0 3px rgba(36,92,67,0.12);
}

button {
    width: 100%;
    padding: 14px;
    background: #285d43;
    color: white;
    border: none;
    border-radius: 9px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #477e61;
}

.error {
    background: #ffe8e8;
    color: #c62828;
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 18px;
    text-align: center;
    font-size: 14px;
}

.back {
    display: block;
    text-align: center;
    margin-top: 22px;
    color: #285d43;
    text-decoration: none;
}

.back:hover {
    text-decoration: underline;
}

footer {
    width: 100%;
    background: #f7f1e5;
    text-align: center;
    padding: 20px;
    color: #285d43;
    font-size: 14px;
}

@media(max-width:520px) {
    .card {
        padding: 35px 22px;
    }

    h1 {
        font-size: 23px;
    }
}
</style>
</head>

<body>

<main class="main-container">

<div class="card">

    <div class="logo">
        <svg viewBox="0 0 64 64" fill="none"
             xmlns="http://www.w3.org/2000/svg">

            <path d="M32 56.5C32 56.5 8 41.2 8 22.8C8 14.9 14.2 8.5 21.8 8.5C26.3 8.5 30.3 10.7 32 14.1C33.7 10.7 37.7 8.5 42.2 8.5C49.8 8.5 56 14.9 56 22.8C56 41.2 32 56.5 32 56.5Z"
                  fill="#245c43"/>

            <path d="M12 29H23L27 20L33 37L37 26H52"
                  stroke="#ffffff"
                  stroke-width="3.6"
                  stroke-linecap="round"
                  stroke-linejoin="round"/>
        </svg>
    </div>

    <h1>Espace Médecin & Secrétariat</h1>

    <p class="subtitle">
        Connectez-vous pour accéder à votre espace professionnel.
    </p>

    <% if (request.getAttribute("erreur") != null) { %>

        <div class="error">
            <%= request.getAttribute("erreur") %>
        </div>

    <% } %>

    <form action="${pageContext.request.contextPath}/login"
          method="POST">

        <div class="form-group">

            <label for="email">Adresse e-mail</label>

            <input
                type="email"
                id="email"
                name="email"
                placeholder="Votre adresse e-mail"
                autocomplete="username"
                required
            >

        </div>

        <div class="form-group">

            <label for="password">Mot de passe</label>

            <input
                type="password"
                id="password"
                name="password"
                placeholder="Votre mot de passe"
                autocomplete="current-password"
                required
            >

        </div>

        <button type="submit">
            Se connecter
        </button>

    </form>

    <a href="choix.jsp" class="back">
        Retour à la page précédente
    </a>

</div>

</main>

<footer>
    © 2026 MedCare - Cabinet Médicare . Tous droits réservés.
</footer>

</body>
</html>