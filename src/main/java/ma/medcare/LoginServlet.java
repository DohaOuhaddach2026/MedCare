package ma.medcare;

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
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        email = email == null ? "" : email.trim();
        password = password == null ? "" : password;

        String role = null;

        if (email.equalsIgnoreCase("anas.tazi@gmail.com")
                && password.equals("medcin 1234")) {
            role = "medecin";
        } else if (email.equalsIgnoreCase("Sara_medcare@gmail.com")
                && password.equals("secretaire1234")) {
            role = "secretaire";
        }

        if (role != null) {
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) {
                oldSession.invalidate();
            }

            HttpSession session = request.getSession(true);
            session.setAttribute("role", role);
            session.setAttribute("email", email);

            response.sendRedirect(request.getContextPath() + "/accueil");
            return;
        }

        request.setAttribute("erreur", "Adresse e-mail ou mot de passe incorrect.");
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
}
