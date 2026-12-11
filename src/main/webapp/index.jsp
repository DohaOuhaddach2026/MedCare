<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>MedCare - Accueil</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #dcefe5;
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

        /* MAIN */

        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 50px 20px;
        }

        .welcome-container {
            text-align: center;
            max-width: 850px;
            padding: 45px 30px;
            animation: fadeUpSlow 1s ease;
        }

        .welcome-logo {
            margin-bottom: 25px;
        }

        .welcome-logo svg {
            width: 125px;
            height: 125px;
        }

        h1 {
            color: #245c43;
            font-size: 42px;
            margin-bottom: 20px;
        }

        .description {
            color: #52665b;
            font-size: 18px;
            line-height: 1.8;
            max-width: 700px;
            margin: auto;
            margin-bottom: 35px;
        }

        .discover-btn {
            display: inline-block;
            text-decoration: none;
            background: #285d43;
            color: white;
            padding: 15px 38px;
            border-radius: 10px;
            font-size: 18px;
            font-weight: bold;
            transition: 0.3s;
        }

        .discover-btn:hover {
            background: #477e61;
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(40,93,67,0.2);
        }

        /* FOOTER */

        footer {
            background: #f7f1e5;
            text-align: center;
            padding: 18px;
            color: #245c43;
            font-size: 14px;
        }

        /* ANIMATION */

        @keyframes fadeUpSlow {
            from {
                opacity: 0;
                transform: translateY(30px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* RESPONSIVE */

        @media (max-width: 750px) {

            header {
                flex-direction: column;
                gap: 20px;
            }

            nav {
                flex-wrap: wrap;
                justify-content: center;
                gap: 15px;
            }

            nav a {
                font-size: 16px;
            }

            h1 {
                font-size: 30px;
            }

            .description {
                font-size: 16px;
            }
        }

    </style>
</head>

<body>

    <!-- HEADER -->

    <header>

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

            <span>MedCare</span>

        </div>

        <nav>
            <a href="index.jsp">Accueil</a>
            <a href="contact.jsp">Contact</a>
            <a href="formulaire.jsp">Inscription</a>
            <a href="choix.jsp" class="logout">Déconnexion</a>
        </nav>

    </header>


    <!-- PAGE D'ACCUEIL -->

    <main>

        <div class="welcome-container">

            <div class="welcome-logo">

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

            <h1>Bienvenue chez MedCare</h1>

            <p class="description">
                Votre santé et votre confort sont au cœur de nos priorités.
                Prenez rendez-vous en toute simplicité avec notre équipe médicale.
            </p>

            <a href="decouvrir.jsp" class="discover-btn">
                Découvrir
            </a>

        </div>

    </main>


    <!-- FOOTER -->

    <footer>
        © 2026 MedCare - Cabinet Médicare . Tous droits réservés.
    </footer>

</body>
</html>