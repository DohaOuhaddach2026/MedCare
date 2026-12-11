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
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/patients")
public class PatientsServlet extends HttpServlet {
    private final RendezVousDAO dao = new RendezVousDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String onglet = "traites".equals(req.getParameter("onglet")) ? "traites" : "encours";
            String q = req.getParameter("q") != null ? req.getParameter("q").trim().toLowerCase() : "";

            List<RendezVousItem> consultations = dao.listerTous().stream()
                .filter(r -> r.isAccepte() || r.isTraite())
                .collect(Collectors.toList());

            long nbEncours = consultations.stream().filter(r -> !r.isTraite()).count();
            long nbTraites = consultations.stream().filter(RendezVousItem::isTraite).count();

            List<RendezVousItem> vue = consultations.stream()
                .filter(r -> r.isTraite() == "traites".equals(onglet))
                .filter(r -> q.isEmpty()
                    || r.getNomComplet().toLowerCase().contains(q)
                    || r.getCin().toLowerCase().contains(q))
                .collect(Collectors.toList());

            req.setAttribute("onglet", onglet);
            req.setAttribute("q", req.getParameter("q") != null ? req.getParameter("q") : "");
            req.setAttribute("nbEncours", nbEncours);
            req.setAttribute("nbTraites", nbTraites);
            req.setAttribute("patients", vue);
            req.getRequestDispatcher("/WEB-INF/jsp/patients.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int idRdv = Integer.parseInt(req.getParameter("idRdv"));
            boolean traite = "traite".equals(req.getParameter("action"));
            dao.marquerTraite(idRdv, traite);
            String onglet = traite ? "encours" : "traites";
            resp.sendRedirect(req.getContextPath() + "/patients?onglet=" + onglet);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}