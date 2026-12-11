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
import java.time.format.DateTimeFormatter;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.stream.Collectors;

@WebServlet("/accueil")
public class AccueilServlet extends HttpServlet {
    private final RendezVousDAO dao = new RendezVousDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<RendezVousItem> tous = dao.listerTous();
            Set<String> cins = new HashSet<>();
            long nbAttente = 0, nbConsulter = 0, nbTraites = 0;

            for (RendezVousItem r : tous) {
                cins.add(r.getCin());
                if ("En attente".equals(r.getStatutMySql())) nbAttente++;
                else if (r.isAccepte()) nbConsulter++;
                else if (r.isTraite()) nbTraites++;
            }

            List<RendezVousItem> prochains = tous.stream()
                .filter(r -> !r.isTraite())
                .limit(5)
                .collect(Collectors.toList());

            String dateFormatee = LocalDate.now()
                .format(DateTimeFormatter.ofPattern("EEEE d MMMM yyyy", Locale.FRENCH));
            String dateCap = dateFormatee.substring(0, 1).toUpperCase(Locale.FRENCH)
                           + dateFormatee.substring(1);

            req.setAttribute("dateDuJour", dateCap);
            req.setAttribute("nbPatients", cins.size());
            req.setAttribute("nbAttente", nbAttente);
            req.setAttribute("nbConsulter", nbConsulter);
            req.setAttribute("nbTraites", nbTraites);
            req.setAttribute("prochains", prochains);

            req.getRequestDispatcher("/WEB-INF/jsp/accueil.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Erreur chargement accueil", e);
        }
    }
}
