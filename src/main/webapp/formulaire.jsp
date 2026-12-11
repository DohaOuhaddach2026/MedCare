<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>MedCare - Rendez-vous</title>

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

/* FORM */

.container {
    max-width: 850px;
    width: 100%;
    margin: 45px auto;
    padding: 0 20px;
    flex: 1;
}

.form-card {
    background: white;
    padding: 40px;
    border-radius: 28px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.08);
    border-top: 7px solid #477e61;
}

h1 {
    text-align: center;
    color: #245c43;
    font-size: 30px;
    margin-bottom: 12px;
}

.subtitle {
    text-align: center;
    color: #777;
    margin-bottom: 35px;
}

.field {
    margin-bottom: 23px;
}

label, .section-title {
    display: block;
    font-size: 17px;
    font-weight: bold;
    margin-bottom: 9px;
    color: #285b43;
}

.ar {
    display: block;
    font-size: 12px;
    font-weight: normal;
    color: #888;
    margin-top: 4px;
    direction: rtl;
    text-align: left;
}

input, textarea {
    width: 100%;
    padding: 13px;
    border: 1px solid #d5e2d9;
    border-radius: 10px;
    font-size: 15px;
    outline: none;
    background: #fcfdfc;
}

input:focus, textarea:focus {
    border-color: #477e61;
}

.motifs {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
    margin-top: 15px;
}

.motif {
    display: flex;
    align-items: center;
    gap: 10px;
    background: #f4f8f4;
    padding: 15px;
    border-radius: 12px;
    border: 1px solid transparent;
    cursor: pointer;
    transition: all 0.25s ease;
}

.motif:hover {
    background: #dcefe5;
    border-color: #477e61;
    transform: scale(1.04);
    box-shadow: 0 4px 12px rgba(40, 93, 67, 0.12);
}

.motif:has(input:checked) {
    background: #c6e4d1;
    border: 1px solid #477e61;
}

.motif input {
    width: 18px;
    height: 18px;
    accent-color: #285d43;
    cursor: pointer;
    flex-shrink: 0;
}

.motif label {
    margin: 0;
    font-size: 15px;
    cursor: pointer;
}

.motif .ar {
    font-size: 11px;
}

#precisionContainer {
    display: none;
    margin-top: 18px;
}

.date-time {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

button {
    width: 100%;
    padding: 15px;
    background: #285d43;
    color: white;
    border: none;
    border-radius: 12px;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 15px;
    transition: 0.3s;
}

button:hover {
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
    .motifs, .date-time {
        grid-template-columns: 1fr;
    }

    .form-card {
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

<div class="form-card">

<h1>Demande de rendez-vous</h1>
<p class="subtitle">Veuillez remplir le formulaire ci-dessous.</p>

<form action="DemandeRendezVousServlet" method="post" id="formRdv">

    <div class="field">
        <label>
            Nom
            <span class="ar">الاسم العائلي</span>
        </label>
        <input type="text" name="nom" required>
    </div>

    <div class="field">
        <label>
            Prénom
            <span class="ar">الاسم الشخصي</span>
        </label>
        <input type="text" name="prenom" required>
    </div>

    <div class="field">
        <label>
            CIN
            <span class="ar">رقم البطاقة الوطنية</span>
        </label>
        <input type="text" name="cin" required>
    </div>

    <div class="field">
        <label>
            Téléphone
            <span class="ar">رقم الهاتف</span>
        </label>
        <input type="tel" name="telephone" required>
    </div>

    <div class="field">
        <label>
            Adresse e-mail
            <span class="ar">البريد الإلكتروني</span>
        </label>
        <input type="email" name="email" required>
    </div>

    <div class="field">

        <div class="section-title">
            Motif de consultation
            <span class="ar">سبب الاستشارة الطبية</span>
        </div>

        <div class="motifs">

            <div class="motif">
                <input type="checkbox" name="motifs" value="Maux de tête">
                <label>Maux de tête<span class="ar">الصداع</span></label>
            </div>

            <div class="motif">
                <input type="checkbox" name="motifs" value="Douleurs au cou">
                <label>Douleurs au cou<span class="ar">آلام الرقبة</span></label>
            </div>

            <div class="motif">
                <input type="checkbox" name="motifs" value="Douleurs abdominales">
                <label>Douleurs abdominales<span class="ar">آلام البطن</span></label>
            </div>

            <div class="motif">
                <input type="checkbox" name="motifs" value="Fièvre">
                <label>Fièvre<span class="ar">الحمى</span></label>
            </div>

            <div class="motif">
                <input type="checkbox" name="motifs" value="Fatigue">
                <label>Fatigue<span class="ar">التعب</span></label>
            </div>

            <div class="motif">
                <input type="checkbox" name="motifs" value="Difficultés respiratoires">
                <label>Difficultés respiratoires<span class="ar">صعوبة التنفس</span></label>
            </div>

            <div class="motif">
                <input type="checkbox" name="motifs" value="Douleurs articulaires">
                <label>Douleurs articulaires<span class="ar">آلام المفاصل</span></label>
            </div>

            <div class="motif">
                <input type="checkbox" name="motifs" value="Autre" id="motifAutre">
                <label>Autre<span class="ar">سبب آخر</span></label>
            </div>

        </div>

        <div id="precisionContainer">
            <label>
                Précisions supplémentaires
                <span class="ar">معلومات إضافية</span>
            </label>
            <textarea name="autre_precision" rows="3"
                      id="autrePrecision"></textarea>
        </div>

    </div>

    <div class="date-time">

        <div class="field">
            <label>
                Date souhaitée
                <span class="ar">التاريخ المطلوب</span>
            </label>
            <input type="date" name="date_rdv" id="dateRdv" required>
        </div>

        <div class="field">
            <label>
                Heure souhaitée
                <span class="ar">الوقت المطلوب</span>
            </label>
            <input type="time" name="heure_rdv" id="heureRdv"
                   min="09:00" max="17:30" required>
        </div>

    </div>

    <button type="submit">Envoyer la demande</button>

</form>

</div>
</div>

<footer>
    © 2026 MedCare - Cabinet Médicare . Tous droits réservés.
</footer>

<script>
const motifAutre = document.getElementById("motifAutre");
const precisionContainer = document.getElementById("precisionContainer");
const autrePrecision = document.getElementById("autrePrecision");

motifAutre.addEventListener("change", function() {
    if (this.checked) {
        precisionContainer.style.display = "block";
    } else {
        precisionContainer.style.display = "none";
        autrePrecision.value = "";
    }
});

const dateRdv = document.getElementById("dateRdv");

const today = new Date();
const year = today.getFullYear();
const month = String(today.getMonth() + 1).padStart(2, "0");
const day = String(today.getDate()).padStart(2, "0");

dateRdv.min = `${year}-${month}-${day}`;

// Récupérer la date sélectionnée depuis decouvrir.jsp
const params = new URLSearchParams(window.location.search);
const dateChoisie = params.get("date");

if (dateChoisie) {
    const formatValide = /^\d{4}-\d{2}-\d{2}$/.test(dateChoisie);

    if (formatValide && dateChoisie >= dateRdv.min) {
        dateRdv.value = dateChoisie;
    } else {
        dateRdv.value = "";
    }
}

/* Sélection de toute la carte motif */
document.querySelectorAll(".motif").forEach(function(motif) {
    motif.addEventListener("click", function(e) {
        if (e.target.matches('input[type="checkbox"]')) return;

        e.preventDefault();

        const checkbox = motif.querySelector('input[type="checkbox"]');
        checkbox.checked = !checkbox.checked;

        checkbox.dispatchEvent(new Event("change", {bubbles: true}));
    });
});

/* Vérification de l'heure */
document.getElementById("formRdv").addEventListener("submit", function(e) {
    const heure = document.getElementById("heureRdv").value;

    if (heure < "09:00" || heure > "17:30") {
        e.preventDefault();
        alert("Veuillez choisir une heure entre 09h00 et 17h30.");
    }
});
</script>

</body>
</html>