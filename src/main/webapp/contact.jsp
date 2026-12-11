<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>MedCare - Contact</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #dcefe5;
    color: #244d3d;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

/* HEADER */

header {
    background: #f7f1e5;
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 10px rgba(0,0,0,0.06);
}

.logo {
    display: flex;
    align-items: center;
    gap: 10px;
    color: #245c43;
    font-size: 29px;
    font-weight: bold;
}

.logo svg {
    width: 43px;
    height: 43px;
}

nav {
    display: flex;
    align-items: center;
    gap: 30px;
}

nav a {
    text-decoration: none;
    color: #245c43;
    font-size: 20px;
    font-weight: bold;
    transition: 0.3s;
}

nav a:hover {
    color: #80a98e;
}

nav .logout {
    background: #285d43;
    color: white;
    padding: 10px 17px;
    border-radius: 9px;
}

nav .logout:hover {
    background: #477e61;
    color: white;
}

/* CONTACT */

.container {
    max-width: 750px;
    width: 100%;
    margin: 55px auto;
    padding: 0 20px;
    flex: 1;
}

.contact-card {
    background: white;
    padding: 40px;
    border-radius: 28px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.08);
    border-top: 7px solid #477e61;
}

h1 {
    text-align: center;
    font-size: 30px;
    color: #245c43;
    margin-bottom: 30px;
}

.info {
    padding: 20px;
    background: #f5f8f4;
    border-radius: 14px;
    margin-bottom: 18px;
}

.info h2 {
    color: #285d43;
    font-size: 18px;
    margin-bottom: 12px;
}

.info p {
    color: #555;
    font-size: 16px;
    line-height: 1.9;
}

.info a {
    color: #285d43;
    text-decoration: none;
}

.ar {
    font-size: 12px;
    color: #888;
    direction: rtl;
    display: block;
    font-weight: normal;
    margin-top: 4px;
}

/* RENDEZ-VOUS */

.appointment {
    background: #f7f1e5;
    border-radius: 16px;
    padding: 25px;
    text-align: center;
    margin-top: 25px;
}

.appointment h2 {
    color: #285d43;
    font-size: 20px;
    margin-bottom: 10px;
}

.appointment p {
    color: #666;
    font-size: 15px;
    margin-bottom: 20px;
    line-height: 1.7;
}

.appointment a {
    display: inline-block;
    background: #285d43;
    color: white;
    text-decoration: none;
    padding: 13px 28px;
    border-radius: 10px;
    font-size: 16px;
    font-weight: bold;
    transition: 0.3s;
}

.appointment a:hover {
    background: #477e61;
}

/* FOOTER */

footer {
    background: #f7f1e5;
    text-align: center;
    padding: 20px;
    color: #285d43;
    font-size: 14px;
    margin-top: auto;
}

@media(max-width:800px) {
    header {
        flex-direction: column;
        gap: 18px;
    }

    nav {
        flex-wrap: wrap;
        justify-content: center;
        gap: 15px;
    }

    nav a {
        font-size: 17px;
    }
}

@media(max-width:650px) {
    .contact-card {
        padding: 25px 18px;
    }
}
</style>
</head>

<body>

<header>

    <div class="logo">
        <svg viewBox="0 0 100 100">
            <path d="M50 88 C40 78 10 55 10 32
                     C10 8 40 3 50 28
                     C60 3 90 8 90 32
                     C90 55 60 78 50 88Z"
                  fill="#245c43"/>
            <path d="M16 49 H35 L43 35 L52 63
                     L62 42 L69 49 H84"
                  fill="none"
                  stroke="white"
                  stroke-width="5"
                  stroke-linecap="round"
                  stroke-linejoin="round"/>
        </svg>

        <span>MedCare</span>
    </div>

    <nav>
        <a href="index.jsp">Accueil</a>
        <a href="contact.jsp">Contact</a>
        <a href="formulaire.jsp">Inscription</a>
        <a href="choix.jsp" class="logout">Déconnexion</a>
    </nav>

</header>


<div class="container">

<div class="contact-card">

    <h1>Contactez-nous</h1>

    <div class="info">
        <h2>Horaires d'ouverture</h2>
        <p>
            Lundi - Vendredi : 09h00 - 17h30<br>
            Samedi - Dimanche : Fermé
        </p>
    </div>

    <div class="info">
        <h2>Médecin généraliste</h2>
        <p>
            Dr Anas Tazi<br>
            Téléphone : +212 5 30 44 01 30<br>
            E-mail : anas.tazi@gmail.com
        </p>
    </div>

    <div class="info">
        <h2>Secrétariat</h2>
        <p>
            Téléphone : +212 5 30 09 29 02<br>
            E-mail : Sara_medcare@gmail.com
        </p>
    </div>

    <div class="appointment">

        <h2>Vous souhaitez prendre un rendez-vous ?</h2>

        <p>
            Prenez rendez-vous facilement avec notre médecin
            en remplissant notre formulaire.
        </p>

        <a href="formulaire.jsp">
            Prendre un rendez-vous
        </a>

    </div>

</div>
</div>

<footer>
    © 2026 MedCare - Cabinet Médicare . Tous droits réservés.
</footer>

</body>
</html>