package ma.medcare.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.medcare.dao.RendezVousDAO;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/supprimer-rdv")
public class SupprimerRdvServlet extends HttpServlet {
    private final RendezVousDAO dao = new RendezVousDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int idPatient = Integer.parseInt(req.getParameter("idPatient"));
            dao.supprimerPatient(idPatient);
            resp.sendRedirect(req.getContextPath() + "/rendez-vous?msg=supprime");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}