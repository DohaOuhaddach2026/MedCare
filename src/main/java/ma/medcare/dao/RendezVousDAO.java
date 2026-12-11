package ma.medcare.dao;

import ma.medcare.config.ConnexionDB;
import ma.medcare.model.RendezVousItem;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class RendezVousDAO {

    private static final String BASE_SELECT =
        "SELECT r.id_rdv, r.id_patient, r.id_medecin, " +
        "       CONCAT(p.prenom, ' ', p.nom) AS nom_complet, " +
        "       p.cin, p.telephone, p.email, r.date_rdv, r.heure_rdv, r.statut, " +
        "       COALESCE( " +
        "         NULLIF(GROUP_CONCAT(DISTINCT " +
        "           CASE " +
        "             WHEN rvm.autre_precision IS NOT NULL AND TRIM(rvm.autre_precision) <> '' " +
        "               THEN CONCAT(m.libelle, ' : ', TRIM(rvm.autre_precision)) " +
        "             ELSE m.libelle " +
        "           END " +
        "           SEPARATOR ', ' " +
        "         ), ''), " +
        "         'Consultation' " +
        "       ) AS motif " +
        "FROM rendez_vous r " +
        "JOIN patient p ON p.id_patient = r.id_patient " +
        "LEFT JOIN rendez_vous_motif rvm ON rvm.id_rdv = r.id_rdv " +
        "LEFT JOIN motif m ON m.id_motif = rvm.id_motif ";

    public List<RendezVousItem> listerTous() throws SQLException {
        String sql = BASE_SELECT +
            "WHERE r.statut <> 'Refusé' " +
            "GROUP BY r.id_rdv " +
            "ORDER BY r.date_rdv ASC, r.heure_rdv ASC";
        List<RendezVousItem> liste = new ArrayList<>();
        try (Connection cn = ConnexionDB.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(mapRow(rs));
            }
        }
        return liste;
    }

    public RendezVousItem trouverParId(int idRdv) throws SQLException {
        String sql = BASE_SELECT + "WHERE r.id_rdv = ? GROUP BY r.id_rdv";
        try (Connection cn = ConnexionDB.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idRdv);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    
    public String patientOccupantCreneau(int idRdvCourant, int idMedecin, LocalDate date, LocalTime heure)
            throws SQLException {
        String sql =
            "SELECT CONCAT(p.prenom, ' ', p.nom) " +
            "FROM rendez_vous r " +
            "JOIN patient p ON p.id_patient = r.id_patient " +
            "WHERE r.id_rdv <> ? AND r.id_medecin = ? " +
            "  AND r.date_rdv = ? AND r.heure_rdv = ? " +
            "  AND r.statut IN ('Accepté', 'Terminé') LIMIT 1";
        try (Connection cn = ConnexionDB.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idRdvCourant);
            ps.setInt(2, idMedecin);
            ps.setDate(3, Date.valueOf(date));
            ps.setTime(4, Time.valueOf(heure));
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getString(1) : null;
            }
        }
    }

    public void accepterEtNotifier(int idRdv, String emailPatient, String message) throws SQLException {
        String majPatient = "UPDATE patient p JOIN rendez_vous r ON p.id_patient = r.id_patient SET p.email = ? WHERE r.id_rdv = ?";
        String majRdv = "UPDATE rendez_vous SET statut = 'Accepté' WHERE id_rdv = ?";
        String insNotif = "INSERT INTO notification (id_rdv, type_notification, email_destinataire, message, statut_envoi) " +
                          "VALUES (?, 'ACCEPTATION', ?, ?, 'ENVOYEE')";

        try (Connection cn = ConnexionDB.getConnection()) {
            cn.setAutoCommit(false);
            try {
                try (PreparedStatement ps = cn.prepareStatement(majPatient)) {
                    ps.setString(1, emailPatient);
                    ps.setInt(2, idRdv);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = cn.prepareStatement(majRdv)) {
                    ps.setInt(1, idRdv);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = cn.prepareStatement(insNotif)) {
                    ps.setInt(1, idRdv);
                    ps.setString(2, emailPatient);
                    ps.setString(3, message);
                    ps.executeUpdate();
                }
                cn.commit();
            } catch (SQLException e) {
                cn.rollback();
                throw e;
            } finally {
                cn.setAutoCommit(true);
            }
        }
    }

    public void changerDateEtNotifier(int idRdv, LocalDate nouvelleDate, LocalTime nouvelleHeure,
                                     String emailPatient, String message) throws SQLException {
        String majPatient = "UPDATE patient p JOIN rendez_vous r ON p.id_patient = r.id_patient SET p.email = ? WHERE r.id_rdv = ?";
        String majRdv = "UPDATE rendez_vous SET date_rdv = ?, heure_rdv = ?, statut = 'Accepté' WHERE id_rdv = ?";
        String insNotif = "INSERT INTO notification (id_rdv, type_notification, email_destinataire, message, statut_envoi) " +
                          "VALUES (?, 'CHANGEMENT_DATE', ?, ?, 'ENVOYEE')";

        try (Connection cn = ConnexionDB.getConnection()) {
            cn.setAutoCommit(false);
            try {
                try (PreparedStatement ps = cn.prepareStatement(majPatient)) {
                    ps.setString(1, emailPatient);
                    ps.setInt(2, idRdv);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = cn.prepareStatement(majRdv)) {
                    ps.setDate(1, Date.valueOf(nouvelleDate));
                    ps.setTime(2, Time.valueOf(nouvelleHeure));
                    ps.setInt(3, idRdv);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = cn.prepareStatement(insNotif)) {
                    ps.setInt(1, idRdv);
                    ps.setString(2, emailPatient);
                    ps.setString(3, message);
                    ps.executeUpdate();
                }
                cn.commit();
            } catch (SQLException e) {
                cn.rollback();
                throw e;
            } finally {
                cn.setAutoCommit(true);
            }
        }
    }

    public void marquerTraite(int idRdv, boolean traite) throws SQLException {
        String sql = "UPDATE rendez_vous SET statut = ? WHERE id_rdv = ?";
        try (Connection cn = ConnexionDB.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, traite ? "Terminé" : "Accepté");
            ps.setInt(2, idRdv);
            ps.executeUpdate();
        }
    }

    
    public void supprimerPatient(int idPatient) throws SQLException {
        String sql = "DELETE FROM patient WHERE id_patient = ?";
        try (Connection cn = ConnexionDB.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idPatient);
            ps.executeUpdate();
        }
    }

    private RendezVousItem mapRow(ResultSet rs) throws SQLException {
        RendezVousItem item = new RendezVousItem();
        item.setIdRdv(rs.getInt("id_rdv"));
        item.setIdPatient(rs.getInt("id_patient"));
        item.setIdMedecin(rs.getInt("id_medecin"));
        item.setNomComplet(rs.getString("nom_complet"));
        item.setCin(rs.getString("cin"));
        item.setTelephone(rs.getString("telephone"));
        item.setEmail(rs.getString("email"));
        item.setDateRdv(rs.getDate("date_rdv").toLocalDate());
        item.setHeureRdv(rs.getTime("heure_rdv").toLocalTime());
        item.setStatutMySql(rs.getString("statut"));
        item.setMotif(rs.getString("motif"));
        return item;
    }
}