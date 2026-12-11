package ma.medcare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.medcare.dao.RendezVousDAO;
import ma.medcare.model.RendezVousItem;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/modifier-date")
public class ModifierDateServlet extends HttpServlet {
    private static final List<String> CRENEAUX = Arrays.asList(
        "09:00", "09:30", "10:00", "10:30", "11:00", "11:30", "12:00",
        "14:00", "14:30", "15:00", "15:30", "16:00", "16:30", "17:00", "17:30"
    );
    private final RendezVousDAO dao = new RendezVousDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            RendezVousItem rdv = dao.trouverParId(id);
            if (rdv == null) {
                resp.sendRedirect(req.getContextPath() + "/rendez-vous");
                return;
            }

            LocalDate auj = LocalDate.now();
            LocalDate dateSelectionnee = rdv.getDateRdv().isBefore(auj) ? auj : rdv.getDateRdv();
            preparerVue(req, rdv, dateSelectionnee, "");
            req.getRequestDispatcher("/WEB-INF/jsp/modifier-date.jsp").forward(req, resp);
        } catch (NumberFormatException | SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            RendezVousItem rdv = dao.trouverParId(id);
            if (rdv == null) {
                resp.sendRedirect(req.getContextPath() + "/rendez-vous");
                return;
            }

            LocalDate nouvelleDate = LocalDate.parse(req.getParameter("date"));
            String heureStr = req.getParameter("heure");
            String email = req.getParameter("email").trim();
            String message = req.getParameter("message").trim();

            if (heureStr == null || heureStr.isBlank()) {
                preparerVue(req, rdv, nouvelleDate, "Veuillez choisir une heure.");
                req.getRequestDispatcher("/WEB-INF/jsp/modifier-date.jsp").forward(req, resp);
                return;
            }

            LocalTime nouvelleHeure = LocalTime.parse(heureStr);
            String occupant = dao.patientOccupantCreneau(id, rdv.getIdMedecin(), nouvelleDate, nouvelleHeure);
            if (occupant != null) {
                preparerVue(req, rdv, nouvelleDate,
                    "Ce créneau est déjà pris par " + occupant + ". Choisissez-en un autre.");
                req.getRequestDispatcher("/WEB-INF/jsp/modifier-date.jsp").forward(req, resp);
                return;
            }

            dao.changerDateEtNotifier(id, nouvelleDate, nouvelleHeure, email, message);
            resp.sendRedirect(req.getContextPath() + "/rendez-vous?msg=change");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void preparerVue(HttpServletRequest req, RendezVousItem rdv,
                             LocalDate dateCible, String erreur) throws SQLException {
        Map<String, String> creneauxOccupes = new LinkedHashMap<>();
        for (String h : CRENEAUX) {
            String occ = dao.patientOccupantCreneau(
                rdv.getIdRdv(), rdv.getIdMedecin(), dateCible, LocalTime.parse(h)
            );
            if (occ != null) {
                creneauxOccupes.put(h, occ);
            }
        }
        req.setAttribute("rdv", rdv);
        req.setAttribute("dateMin", LocalDate.now().toString());
        req.setAttribute("dateCible", dateCible.toString());
        req.setAttribute("creneaux", CRENEAUX);
        req.setAttribute("creneauxOccupes", creneauxOccupes);
        req.setAttribute("erreur", erreur);
    }
}
