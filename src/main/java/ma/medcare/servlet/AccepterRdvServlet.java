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

@WebServlet("/accepter-rdv")
public class AccepterRdvServlet extends HttpServlet {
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

            String occupant = dao.patientOccupantCreneau(
                rdv.getIdRdv(), rdv.getIdMedecin(), rdv.getDateRdv(), rdv.getHeureRdv()
            );
            if (occupant != null) {
                resp.sendRedirect(req.getContextPath() + "/rendez-vous?err=conflit");
                return;
            }

            String quand = rdv.getDateFormatee().replace(" ", " à ");
            String msgDefaut = "Bonjour " + rdv.getNomComplet()
                + ", la date que vous avez choisie (" + quand + ") est disponible. "
                + "Vous pouvez venir pour votre rendez-vous. Merci d'arriver 10 minutes en avance.";

            req.setAttribute("rdv", rdv);
            req.setAttribute("quand", quand);
            req.setAttribute("messageDefaut", msgDefaut);
            req.getRequestDispatcher("/WEB-INF/jsp/reponse-patient.jsp").forward(req, resp);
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
            String email = req.getParameter("email").trim();
            String message = req.getParameter("message").trim();

            RendezVousItem rdv = dao.trouverParId(id);
            if (rdv == null) {
                resp.sendRedirect(req.getContextPath() + "/rendez-vous");
                return;
            }

            String occupant = dao.patientOccupantCreneau(
                rdv.getIdRdv(), rdv.getIdMedecin(), rdv.getDateRdv(), rdv.getHeureRdv()
            );
            if (occupant != null) {
                req.setAttribute("rdv", rdv);
                req.setAttribute("quand", rdv.getDateFormatee().replace(" ", " à "));
                req.setAttribute("messageDefaut", message);
                req.setAttribute("erreur", "Cette date vient d'être prise par " + occupant + ".");
                req.getRequestDispatcher("/WEB-INF/jsp/reponse-patient.jsp").forward(req, resp);
                return;
            }

            dao.accepterEtNotifier(id, email, message);
            resp.sendRedirect(req.getContextPath() + "/rendez-vous?msg=envoye");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}