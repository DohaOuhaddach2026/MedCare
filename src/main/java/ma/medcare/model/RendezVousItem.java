package ma.medcare.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

public class RendezVousItem {
    private int idRdv;
    private int idPatient;
    private int idMedecin;
    private String nomComplet;
    private String cin;
    private String telephone;
    private String email;
    private LocalDate dateRdv;
    private LocalTime heureRdv;
<<<<<<< HEAD
    private String statutMySql; 
=======
    private String statutMySql; // 'En attente', 'Accepté', 'Refusé', 'Terminé'
>>>>>>> 1a474d09a1ed8d0a1352127e229dd97d0f4a48f9
    private String motif;

    public int getIdRdv() { return idRdv; }
    public void setIdRdv(int idRdv) { this.idRdv = idRdv; }

    public int getIdPatient() { return idPatient; }
    public void setIdPatient(int idPatient) { this.idPatient = idPatient; }

    public int getIdMedecin() { return idMedecin; }
    public void setIdMedecin(int idMedecin) { this.idMedecin = idMedecin; }

    public String getNomComplet() { return nomComplet; }
    public void setNomComplet(String nomComplet) { this.nomComplet = nomComplet; }

    public String getCin() { return cin; }
    public void setCin(String cin) { this.cin = cin; }

    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public LocalDate getDateRdv() { return dateRdv; }
    public void setDateRdv(LocalDate dateRdv) { this.dateRdv = dateRdv; }

    public LocalTime getHeureRdv() { return heureRdv; }
    public void setHeureRdv(LocalTime heureRdv) { this.heureRdv = heureRdv; }

    public String getStatutMySql() { return statutMySql; }
    public void setStatutMySql(String statutMySql) { this.statutMySql = statutMySql; }

    public String getMotif() { return motif; }
    public void setMotif(String motif) { this.motif = motif; }

    public boolean isTraite() {
        return "Terminé".equals(statutMySql);
    }

    public boolean isAccepte() {
        return "Accepté".equals(statutMySql);
    }

    public String getClasseStatut() {
        return isAccepte() ? "acceptee" : "attente";
    }

    public String getDateFormatee() {
        if (dateRdv == null || heureRdv == null) return "";
        return dateRdv.format(DateTimeFormatter.ofPattern("dd/MM"))
             + " "
             + heureRdv.format(DateTimeFormatter.ofPattern("HH:mm"));
    }

    public String getDateIso() {
        return dateRdv != null ? dateRdv.toString() : "";
    }

    public String getHeureCourte() {
        return heureRdv != null ? heureRdv.format(DateTimeFormatter.ofPattern("HH:mm")) : "";
    }

    public LocalDateTime getDateHeure() {
        return LocalDateTime.of(dateRdv, heureRdv);
    }

    public String getInitiales() {
        if (nomComplet == null || nomComplet.isBlank()) return "??";
        String[] parts = nomComplet.trim().split("\\s+");
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < Math.min(2, parts.length); i++) {
            sb.append(Character.toUpperCase(parts[i].charAt(0)));
        }
        return sb.toString();
    }
}