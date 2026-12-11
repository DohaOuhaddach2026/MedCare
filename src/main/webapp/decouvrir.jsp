<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MedCare - Découvrir notre cabinet</title>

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

.brand {
    display: flex;
    align-items: center;
    gap: 10px;
    color: #245c43;
    text-decoration: none;
    font-size: 29px;
    font-weight: bold;
}

.brand svg {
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
.main-container {
    flex: 1;
    width: 100%;
    padding: 45px 20px;
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: white;
    width: 100%;
    max-width: 1120px;
    padding: 42px 46px;
    border-radius: 28px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.08);
    border-top: 7px solid #477e61;
    display: grid;
    grid-template-columns: 1.35fr 0.85fr;
    gap: 42px;
    align-items: start;
}

/* LEFT CONTENT */
.clinic-info h1 {
    color: #245c43;
    font-size: 2.35rem;
    margin-bottom: 4px;
}

.clinic-info h2 {
    color: #285b43;
    font-size: 1.28rem;
    margin-bottom: 12px;
}

.intro {
    color: #244d3d;
    font-size: 0.96rem;
    line-height: 1.7;
    margin-bottom: 22px;
}

.section-block {
    margin-bottom: 20px;
}

.section-title {
    font-size: 1rem;
    font-weight: bold;
    color: #285b43;
    margin-bottom: 9px;
}

.info-list {
    padding-left: 19px;
    color: #244d3d;
    font-size: 0.92rem;
    line-height: 1.7;
}

.info-list li {
    margin-bottom: 7px;
}

.info-list strong {
    color: #245c43;
}

/* CALENDAR */
.calendar-wrapper {
    width: 100%;
    max-width: 340px;
    margin-left: auto;
    padding-top: 8px;
}

.calendar-card {
    background: #285d43;
    color: white;
    border-radius: 16px;
    padding: 18px 16px;
    box-shadow: 0 8px 20px rgba(40,93,67,0.18);
}

.calendar-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 10px;
}

.nav-btn {
    background: transparent;
    border: none;
    color: white;
    font-size: 20px;
    cursor: pointer;
    padding: 4px 9px;
    border-radius: 6px;
}

.nav-btn:hover:not(:disabled) {
    background: rgba(255,255,255,0.15);
}

.nav-btn:disabled {
    opacity: 0.35;
    cursor: not-allowed;
}

.month-title {
    font-size: 16px;
    font-weight: bold;
    text-transform: capitalize;
}

.today-indicator {
    text-align: center;
    font-size: 12px;
    color: #dcefe5;
    margin-bottom: 13px;
}

.weekdays {
    display: grid;
    grid-template-columns: repeat(7, 1fr);
    text-align: center;
    font-size: 12px;
    font-weight: bold;
    margin-bottom: 9px;
}

.days-grid {
    display: grid;
    grid-template-columns: repeat(7, 1fr);
    gap: 4px 2px;
    text-align: center;
}

.day-cell {
    min-height: 39px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 3px 1px;
    border-radius: 7px;
    font-size: 12px;
    font-weight: bold;
}

.day-cell.empty {
    visibility: hidden;
}

.day-cell.past,
.day-cell.weekend {
    color: rgba(255,255,255,0.38);
}

.day-cell.available {
    cursor: pointer;
}

.day-cell.available:hover {
    background: rgba(255,255,255,0.17);
}

.day-cell.selected {
    background: #477e61;
    outline: 2px solid #c6e4d1;
}

.day-cell.full {
    color: rgba(255,255,255,0.85);
}

.day-number {
    margin-bottom: 2px;
}

.status-dot {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    display: inline-block;
}

.status-dot.available {
    background: #c6e4d1;
}

.status-dot.full {
    background: #e08a8a;
}

.status-text {
    font-size: 8px;
    margin-top: 2px;
}

/* LEGEND */
.legend {
    display: flex;
    align-items: center;
    gap: 16px;
    margin: 14px 2px;
    font-size: 13px;
    font-weight: bold;
}

.legend-item {
    display: flex;
    align-items: center;
    gap: 6px;
}

.legend-dot {
    width: 12px;
    height: 12px;
    border-radius: 50%;
}

.legend-dot.available {
    background: #80a98e;
}

.legend-dot.full {
    background: #9b1c26;
}

/* RESERVATION BUTTON */
.btn-reserve {
    width: 100%;
    padding: 13px 16px;
    background: #285d43;
    color: white;
    border: none;
    border-radius: 12px;
    font-size: 14px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.btn-reserve:hover:not(:disabled) {
    background: #477e61;
}

.btn-reserve:disabled {
    opacity: 0.55;
    cursor: not-allowed;
}

.booking-feedback {
    margin-top: 10px;
    font-size: 13px;
    text-align: center;
    color: #245c43;
    font-weight: bold;
    min-height: 20px;
}

/* FOOTER */
footer {
    width: 100%;
    background: #f7f1e5;
    text-align: center;
    padding: 20px;
    color: #285d43;
    font-size: 14px;
    box-shadow: 0 -2px 10px rgba(0,0,0,0.04);
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .card {
        grid-template-columns: 1fr;
        padding: 32px 24px;
        gap: 30px;
    }

    .calendar-wrapper {
        max-width: 100%;
        margin: auto;
    }
}

@media (max-width: 800px) {
    header {
        padding: 16px 24px;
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
}

@media (max-width: 560px) {
    .clinic-info h1 {
        font-size: 2rem;
    }

    .card {
        padding: 25px 18px;
    }
}
</style>
</head>

<body>

<!-- HEADER -->
<header>

    <a href="index.jsp" class="brand">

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

    </a>

    <nav>
        <a href="index.jsp">Accueil</a>
        <a href="contact.jsp">Contact</a>
        <a href="formulaire.jsp">Inscription</a>
        <a href="choix.jsp" class="logout">Déconnexion</a>
    </nav>

</header>


<!-- MAIN CONTENT -->
<main class="main-container">

    <div class="card">

        <!-- INFORMATIONS DU CABINET -->
        <section class="clinic-info">

            <h1>MedCare</h1>

            <h2>Cabinet de Médecine</h2>

            <p class="intro">
                Votre santé, notre priorité. Un accompagnement médical de confiance,
                appuyé par des équipements modernes.
            </p>

            <div class="section-block">

                <h3 class="section-title">
                    Nos Services &amp; Spécialités
                </h3>

                <ul class="info-list">

                    <li>
                        <strong>Médecine Générale &amp; Suivi :</strong>
                        Consultations, bilans de santé complets et prévention.
                    </li>

                    <li>
                        <strong>Suivi des Maladies Chroniques :</strong>
                        Diabète, hypertension, et maladies cardio-vasculaires.
                    </li>

                    <li>
                        <strong>Petite Chirurgie &amp; Urgences :</strong>
                        Prise en charge des plaies, sutures et soins d'urgence.
                    </li>

                    <li>
                        <strong>Pédiatrie &amp; Gériatrie :</strong>
                        Suivi des nourrissons, enfants et accompagnement des seniors.
                    </li>

                </ul>

            </div>


            <div class="section-block">

                <h3 class="section-title">
                    Nos Équipements &amp; Technologie
                </h3>

                <ul class="info-list">

                    <li>
                        <strong>Échographie Générale :</strong>
                        Pour des diagnostics rapides et précis sur place.
                    </li>

                    <li>
                        <strong>Électrocardiogramme (ECG) :</strong>
                        Suivi cardiaque instantané de haute précision.
                    </li>

                    <li>
                        <strong>Analyse &amp; Suivi Rapide :</strong>
                        Lecteur de glycémie, spiromètre et monitoring de pointe.
                    </li>

                    <li>
                        <strong>Matériel Stérile de Pointe :</strong>
                        Autoclave et dispositifs de sécurité aux normes médicales.
                    </li>

                </ul>

            </div>


            <div class="section-block">

                <h3 class="section-title">
                    Pourquoi nous choisir ?
                </h3>

                <ul class="info-list">

                    <li>
                        Une équipe à l'écoute, attentive à votre confort
                        et votre confidentialité.
                    </li>

                    <li>
                        Dossier médical numérique pour un suivi optimal
                        à chaque visite.
                    </li>

                    <li>
                        Un espace moderne et accessible, conçu pour
                        le bien-être de tous.
                    </li>

                </ul>

            </div>

        </section>


        <!-- CALENDRIER -->
        <section class="calendar-wrapper">

            <div class="calendar-card">

                <div class="calendar-header">

                    <button type="button"
                            class="nav-btn"
                            id="prevMonth">
                        &lt;
                    </button>

                    <span class="month-title" id="monthTitle"></span>

                    <button type="button"
                            class="nav-btn"
                            id="nextMonth">
                        &gt;
                    </button>

                </div>

                <p class="today-indicator" id="todayIndicator"></p>

                <div class="weekdays">
                    <span>Lu</span>
                    <span>Ma</span>
                    <span>Me</span>
                    <span>Je</span>
                    <span>Ve</span>
                    <span>Sa</span>
                    <span>Di</span>
                </div>

                <div class="days-grid" id="daysGrid"></div>

            </div>


            <div class="legend">

                <div class="legend-item">
                    <span class="legend-dot available"></span>
                    <span>Disponible</span>
                </div>

                <div class="legend-item">
                    <span class="legend-dot full"></span>
                    <span>Complet</span>
                </div>

            </div>


            <button type="button"
                    class="btn-reserve"
                    id="reserveBtn"
                    disabled>
                Réserver mon créneau
            </button>

            <p class="booking-feedback" id="bookingFeedback"></p>

        </section>

    </div>

</main>


<!-- FOOTER -->
<footer>
    © 2026 MedCare - Cabinet Médicare . Tous droits réservés.
</footer>


<!-- JAVASCRIPT -->
<script>

const monthTitleEl = document.getElementById("monthTitle");
const todayIndicatorEl = document.getElementById("todayIndicator");
const daysGridEl = document.getElementById("daysGrid");

const prevMonthBtn = document.getElementById("prevMonth");
const nextMonthBtn = document.getElementById("nextMonth");

const reserveBtn = document.getElementById("reserveBtn");
const bookingFeedback = document.getElementById("bookingFeedback");


const now = new Date();

const today = new Date(
    now.getFullYear(),
    now.getMonth(),
    now.getDate()
);

let currentYear = today.getFullYear();
let currentMonth = today.getMonth();

let selectedDateStr = null;


todayIndicatorEl.textContent =
    "À partir d'aujourd'hui (" +
    today.toLocaleDateString("fr-FR") + ")";


function isDayFull(dateObj) {

    const diffDays = Math.floor(
        (dateObj - today) / (1000 * 60 * 60 * 24)
    );

    return diffDays >= 0 && diffDays <= 5;
}


function renderCalendar(year, month) {

    daysGridEl.innerHTML = "";

    const monthName = new Date(year, month, 1)
        .toLocaleDateString("fr-FR", {
            month: "long",
            year: "numeric"
        });

    monthTitleEl.textContent = monthName;


    const isCurrentMonth =
        year === today.getFullYear() &&
        month === today.getMonth();

    prevMonthBtn.disabled = isCurrentMonth;


    const firstDayIndex =
        (new Date(year, month, 1).getDay() + 6) % 7;

    const daysInMonth =
        new Date(year, month + 1, 0).getDate();


    // Cellules vides avant le premier jour
    for (let i = 0; i < firstDayIndex; i++) {

        const emptyCell = document.createElement("div");

        emptyCell.className = "day-cell empty";

        daysGridEl.appendChild(emptyCell);
    }


    // Création des jours du mois
    for (let day = 1; day <= daysInMonth; day++) {

        const dateObj = new Date(year, month, day);

        const dayOfWeek = dateObj.getDay();

        const dateISO =
            year + "-" +
            String(month + 1).padStart(2, "0") + "-" +
            String(day).padStart(2, "0");


        const cell = document.createElement("div");

        cell.className = "day-cell";


        const numSpan = document.createElement("span");

        numSpan.className = "day-number";

        numSpan.textContent = day;

        cell.appendChild(numSpan);


        // Jours passés
        if (dateObj < today) {

            cell.classList.add("past");

        }

        // Week-end
        else if (dayOfWeek === 0 || dayOfWeek === 6) {

            cell.classList.add("weekend");

            cell.title = "Cabinet fermé le week-end";

        }

        // Jours complets
        else if (isDayFull(dateObj)) {

            cell.classList.add("full");

            const dot = document.createElement("span");

            dot.className = "status-dot full";

            const label = document.createElement("span");

            label.className = "status-text";

            label.textContent = "Complet";

            cell.appendChild(dot);

            cell.appendChild(label);

        }

        // Jours disponibles
        else {

            cell.classList.add("available");

            if (selectedDateStr === dateISO) {
                cell.classList.add("selected");
            }

            const dot = document.createElement("span");

            dot.className = "status-dot available";

            cell.appendChild(dot);


            cell.addEventListener("click", function() {

                selectedDateStr = dateISO;

                reserveBtn.disabled = false;

                bookingFeedback.textContent = "";

                renderCalendar(currentYear, currentMonth);

            });

        }


        daysGridEl.appendChild(cell);

    }

}


// Mois précédent
prevMonthBtn.addEventListener("click", function() {

    if (currentMonth === 0) {

        currentMonth = 11;

        currentYear--;

    } else {

        currentMonth--;

    }

    renderCalendar(currentYear, currentMonth);

});


// Mois suivant
nextMonthBtn.addEventListener("click", function() {

    if (currentMonth === 11) {

        currentMonth = 0;

        currentYear++;

    } else {

        currentMonth++;

    }

    renderCalendar(currentYear, currentMonth);

});


// Réserver le créneau sélectionné et transmettre la date au formulaire
reserveBtn.addEventListener("click", function() {

    if (!selectedDateStr) {
        bookingFeedback.textContent =
            "Veuillez sélectionner une date.";
        return;
    }

    const contextPath = '<%= request.getContextPath() %>';

    window.location.href =
        contextPath + "/formulaire.jsp?date=" +
        encodeURIComponent(selectedDateStr);

});


// Affichage initial
renderCalendar(currentYear, currentMonth);

</script>

</body>
</html>