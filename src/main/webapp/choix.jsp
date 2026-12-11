<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MedCare - Choix d'accès</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #dcefe5;
            color: #244d3d;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            align-items: center;
        }

        .main-container {
            flex: 1;
            width: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 24px;
        }

        .card {
            background-color: #ffffff;
            width: 100%;
            max-width: 780px;
            padding: 80px 40px;
            border-radius: 28px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
            border-top: 7px solid #477e61;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .logo {
            margin-bottom: 24px;
        }

        .logo svg {
            width: 68px;
            height: 68px;
            display: block;
        }

        h1 {
            color: #245c43;
            font-size: 2.6rem;
            font-weight: bold;
            letter-spacing: -0.02em;
            margin-bottom: 14px;
        }

        .subtitle {
            color: #285b43;
            font-size: 1.05rem;
            font-weight: normal;
            margin-bottom: 42px;
        }

        .button-group {
            display: flex;
            gap: 18px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 195px;
            padding: 15px 32px;
            border-radius: 12px;
            font-size: 0.98rem;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.25s ease;
        }

        .btn-primary {
            background-color: #285d43;
            color: #ffffff;
            border: 1.5px solid #285d43;
        }

        .btn-primary:hover {
            background-color: #477e61;
            border-color: #477e61;
        }

        .btn-outline {
            background-color: #ffffff;
            color: #245c43;
            border: 1.5px solid #285d43;
        }

        .btn-outline:hover {
            background-color: #f4f8f4;
            color: #477e61;
            border-color: #477e61;
        }

        footer {
            width: 100%;
            background-color: #f7f1e5;
            text-align: center;
            padding: 20px;
            color: #285d43;
            font-size: 14px;
            margin-top: auto;
            box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.04);
        }

        @media (max-width: 520px) {
            .card {
                padding: 50px 24px;
            }

            h1 {
                font-size: 2rem;
            }

            .button-group {
                flex-direction: column;
                width: 100%;
            }

            .btn {
                width: 100%;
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

            <h1>MedCare</h1>

            <p class="subtitle">
                Prenez rendez-vous simplement, en quelques clics.
            </p>

            <div class="button-group">

                <a href="index.jsp" class="btn btn-primary">
                    Je suis Patient
                </a>

                <a href="login.jsp" class="btn btn-outline">
                    Je suis Employé
                </a>

            </div>

        </div>

    </main>

    <footer>
        © 2026 MedCare - Cabinet Médicare . Tous droits réservés.
    </footer>

</body>
</html>