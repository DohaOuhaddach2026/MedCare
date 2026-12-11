package ma.medcare.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnexionDB {

    private static final String URL =
        "jdbc:mysql://localhost:3306/MedCare?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC&characterEncoding=utf8";

    private static final String USER = "root";
<<<<<<< HEAD
    private static final String PASSWORD = "";
=======
    private static final String PASSWORD = "0000";
>>>>>>> 1a474d09a1ed8d0a1352127e229dd97d0f4a48f9

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new IllegalStateException("Driver MySQL introuvable", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}