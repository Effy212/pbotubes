/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


/**
 *
 * @author asus
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest r, HttpServletResponse s)
            throws IOException {

        try (Connection c = config.DatabaseConnection.getConnection()) {
            PreparedStatement p = c.prepareStatement(
              "INSERT INTO pelanggan(nama,email,password,kontak) VALUES(?,?,?,?)");
            p.setString(1,r.getParameter("nama"));
            p.setString(2,r.getParameter("email"));
            p.setString(3,r.getParameter("password"));
            p.setString(4,r.getParameter("kontak"));
            p.executeUpdate();
            s.sendRedirect("login.jsp");
        } catch(Exception e){e.printStackTrace();}
    }
}
