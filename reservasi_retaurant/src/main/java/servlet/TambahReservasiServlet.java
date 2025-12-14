/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author asus
 */
@WebServlet("/TambahReservasiServlet")
public class TambahReservasiServlet extends HttpServlet {

    protected void doPost(HttpServletRequest r, HttpServletResponse s)
            throws IOException {

        int id = (int) r.getSession().getAttribute("id");
        int menu = Integer.parseInt(r.getParameter("menu"));
        int meja = Integer.parseInt(r.getParameter("meja"));

        try (Connection c = config.DatabaseConnection.getConnection()) {

            ResultSet rm = c.createStatement()
              .executeQuery("SELECT harga FROM menu WHERE id="+menu);
            rm.next();
            double hargaMenu = rm.getDouble("harga");

            ResultSet rj = c.createStatement()
              .executeQuery("SELECT biaya_tambahan FROM meja WHERE nomor_meja="+meja);
            rj.next();
            double biayaMeja = rj.getDouble("biaya_tambahan");

            double total = hargaMenu + biayaMeja;

            PreparedStatement p = c.prepareStatement(
              "INSERT INTO reservasi VALUES(null,?,?,?,?,?,?)");
            p.setInt(1,id);
            p.setInt(2,meja);
            p.setInt(3,menu);
            p.setString(4,r.getParameter("waktu"));
            p.setInt(5,Integer.parseInt(r.getParameter("jumlah")));
            p.setDouble(6,total);
            p.executeUpdate();

            s.sendRedirect("pelanggan/dashboard.jsp");

        } catch(Exception e){e.printStackTrace();}
    }
}

