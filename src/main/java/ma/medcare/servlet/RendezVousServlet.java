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
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@WebServlet("/rendez-vous")
public class RendezVousServlet extends HttpServlet {
    private final RendezVousDAO dao = new RendezVousDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<RendezVousItem> tous = dao.listerTous();
            List<RendezVousItem> visibles = tous.stream()
                .filter(r -> !r.isTraite())
                .collect(Collectors.toList());

            Map<Integer, String> conflits = new HashMap<>();
            for (RendezVousItem r : visibles) {
                if (!r.isAccepte()) {
                    String occupant = dao.patientOccupantCreneau(
                        r.getIdRdv(), r.getIdMedecin(), r.getDateRdv(), r.getHeureRdv()
                    );
                    if (occupant != null) {
                        conflits.put(r.getIdRdv(), occupant);
                    }
                }
            }

            req.setAttribute("rendezVousList", visibles);
            req.setAttribute("conflits", conflits);
            req.getRequestDispatcher("/WEB-INF/jsp/rendez-vous.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Erreur chargement rendez-vous", e);
        }
    }
}
