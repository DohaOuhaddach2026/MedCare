package ma.medcare.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        email = email == null ? "" : email.trim();
        password = password == null ? "" : password;

        HttpSession session = request.getSession();

        // Connexion Médecin
        if (email.equalsIgnoreCase("anas.tazi@gmail.com")
                && password.equals("medcin 1234")) {

            session.setAttribute("role", "medecin");
            session.setAttribute("email", email);

            response.sendRedirect(
                request.getContextPath() + "/accueil"
            );

        }

        // Connexion Secrétaire
        else if (email.equalsIgnoreCase("Sara_medcare@gmail.com")
                && password.equals("secretaire1234")) {

            session.setAttribute("role", "secretaire");
            session.setAttribute("email", email);

            response.sendRedirect(
                request.getContextPath() + "/accueil"
            );

        }

        // Informations incorrectes
        else {

            request.setAttribute(
                "erreur",
                "Adresse e-mail ou mot de passe incorrect."
            );

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}