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
@WebServlet("/HapusReservasiServlet")
public class HapusReservasiServlet extends HttpServlet {

    protected void doGet(HttpServletRequest r, HttpServletResponse s)
            throws IOException {

        try (Connection c = config.DatabaseConnection.getConnection()) {
            PreparedStatement p = c.prepareStatement(
              "DELETE FROM reservasi WHERE id=?");
            p.setInt(1,Integer.parseInt(r.getParameter("id")));
            p.executeUpdate();
            String redirect = r.getParameter("redirect");
            if (redirect != null && !redirect.isEmpty()) {
                s.sendRedirect(redirect);
            } else {
                s.sendRedirect("admin/dashboard.jsp");
            }
        } catch(Exception e){e.printStackTrace();}
    }
}
 

