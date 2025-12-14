package servlet;

import config.DatabaseConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        res.setContentType("text/html");

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        System.out.println("LOGIN DIPANGGIL");
        System.out.println("EMAIL = " + email);
        System.out.println("PASS  = " + password);

        try {
            Connection conn = DatabaseConnection.getConnection();

            if (conn == null) {
                res.getWriter().println("KONEKSI DATABASE NULL");
                return;
            }

            // === ADMIN ===
            PreparedStatement psAdmin = conn.prepareStatement(
                "SELECT * FROM admin WHERE email=? AND password=?"
            );
            psAdmin.setString(1, email);
            psAdmin.setString(2, password);

            ResultSet rsAdmin = psAdmin.executeQuery();

            if (rsAdmin.next()) {
                HttpSession session = req.getSession(true);
                session.setAttribute("role", "admin");
                session.setAttribute("email", rsAdmin.getString("email"));

                System.out.println("ADMIN LOGIN BERHASIL");

                res.sendRedirect(req.getContextPath() + "/admin/dashboard.jsp");
                return;
            }

            // === PELANGGAN ===
            PreparedStatement psPelanggan = conn.prepareStatement(
                "SELECT * FROM pelanggan WHERE email=? AND password=?"
            );
            psPelanggan.setString(1, email);
            psPelanggan.setString(2, password);

            ResultSet rsPelanggan = psPelanggan.executeQuery();

            if (rsPelanggan.next()) {
                HttpSession session = req.getSession(true);
                session.setAttribute("role", "pelanggan");
                session.setAttribute("id", rsPelanggan.getInt("id"));
                session.setAttribute("nama", rsPelanggan.getString("nama"));

                System.out.println("PELANGGAN LOGIN BERHASIL");

                res.sendRedirect(req.getContextPath() + "/pelanggan/dashboard.jsp");
                return;
            }

            res.getWriter().println("EMAIL ATAU PASSWORD SALAH");

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}
