package ma.medcare.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Types;
import java.sql.Date;
import java.sql.Time;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ma.medcare.util.DBConnection;

@WebServlet("/DemandeRendezVousServlet")
public class DemandeRendezVousServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String cin = request.getParameter("cin");
        String telephone = request.getParameter("telephone");
        String email = request.getParameter("email");

        String[] motifs = request.getParameterValues("motifs");

        String autrePrecision = request.getParameter("autre_precision");
        String dateRdv = request.getParameter("date_rdv");
        String heureRdv = request.getParameter("heure_rdv");

        if (motifs == null || motifs.length == 0) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Veuillez choisir au moins un motif.");
            return;
        }

        String sqlPatient =
            "INSERT INTO patient (nom, prenom, cin, telephone, email) " +
            "VALUES (?, ?, ?, ?, ?) " +
            "ON DUPLICATE KEY UPDATE " +
            "id_patient = LAST_INSERT_ID(id_patient), " +
            "nom = VALUES(nom), prenom = VALUES(prenom), " +
            "telephone = VALUES(telephone), email = VALUES(email)";

        String sqlRdv =
            "INSERT INTO rendez_vous " +
            "(id_patient, id_medecin, date_rdv, heure_rdv, date_demande, statut, commentaire) " +
            "VALUES (?, 1, ?, ?, CURRENT_TIMESTAMP, 'En attente', ?)";

        String sqlMotif =
            "INSERT INTO rendez_vous_motif (id_rdv, id_motif, autre_precision) " +
            "VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new Exception("Connexion à la base de données impossible.");
            }

            con.setAutoCommit(false);

            try {
                int idPatient;

                try (PreparedStatement psPatient = con.prepareStatement(
                        sqlPatient, Statement.RETURN_GENERATED_KEYS)) {

                    psPatient.setString(1, nom);
                    psPatient.setString(2, prenom);
                    psPatient.setString(3, cin);
                    psPatient.setString(4, telephone);
                    psPatient.setString(5, email);

                    psPatient.executeUpdate();

                    try (ResultSet rs = psPatient.getGeneratedKeys()) {
                        if (!rs.next()) {
                            throw new Exception("Impossible de récupérer le patient.");
                        }
                        idPatient = rs.getInt(1);
                    }
                }

                int idRdv;

                try (PreparedStatement psRdv = con.prepareStatement(
                        sqlRdv, Statement.RETURN_GENERATED_KEYS)) {

                    psRdv.setInt(1, idPatient);
                    psRdv.setDate(2, Date.valueOf(dateRdv));
                    psRdv.setTime(3, Time.valueOf(heureRdv + ":00"));
                    psRdv.setString(4, autrePrecision);

                    psRdv.executeUpdate();

                    try (ResultSet rs = psRdv.getGeneratedKeys()) {
                        if (!rs.next()) {
                            throw new Exception("Impossible de récupérer le rendez-vous.");
                        }
                        idRdv = rs.getInt(1);
                    }
                }

                String rechercheMotif =
                    "SELECT id_motif FROM motif WHERE libelle = ?";

                try (PreparedStatement psRecherche = con.prepareStatement(rechercheMotif);
                     PreparedStatement psMotif = con.prepareStatement(sqlMotif)) {

                    for (String motif : motifs) {

                        psRecherche.setString(1, motif);

                        try (ResultSet rs = psRecherche.executeQuery()) {

                            if (!rs.next()) {
                                throw new Exception("Motif inconnu : " + motif);
                            }

                            int idMotif = rs.getInt("id_motif");

                            psMotif.setInt(1, idRdv);
                            psMotif.setInt(2, idMotif);

                            if ("Autre".equals(motif)) {
                                psMotif.setString(3, autrePrecision);
                            } else {
                                psMotif.setNull(3, Types.VARCHAR);
                            }

                            psMotif.executeUpdate();
                        }
                    }
                }

                con.commit();

                response.sendRedirect("confirmation.jsp");

            } catch (Exception e) {
                con.rollback();
                throw e;
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println(
                "<h2>Erreur lors de l'enregistrement du rendez-vous.</h2>"
            );
        }
    }
}