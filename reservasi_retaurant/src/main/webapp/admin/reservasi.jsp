<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String role = (String) session.getAttribute("role");

    if (role == null || !role.equals("admin")) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<%@ page import="java.sql.*" %>
<%@ page import="config.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Kelola Reservasi - Admin</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center">
        <h3>Kelola Reservasi</h3>
        <a href="dashboard.jsp" class="btn btn-secondary">Kembali</a>
    </div>

    <hr>

    <table class="table table-striped">
        <thead>
            <tr>
                <th>ID</th>
                <th>Pelanggan</th>
                <th>Meja</th>
                <th>Menu</th>
                <th>Waktu</th>
                <th>Jumlah</th>
                <th>Total</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
            <%
                try (Connection conn = DatabaseConnection.getConnection();
                     Statement stmt = conn.createStatement();
                     ResultSet rs = stmt.executeQuery(
                         "SELECT r.id, p.nama, r.nomor_meja, m.nama_menu, r.waktu, r.jumlah, r.total " +
                         "FROM reservasi r " +
                         "JOIN pelanggan p ON r.id_pelanggan = p.id " +
                         "JOIN menu m ON r.id_menu = m.id")) {

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("nama") %></td>
                <td><%= rs.getInt("nomor_meja") %></td>
                <td><%= rs.getString("nama_menu") %></td>
                <td><%= rs.getString("waktu") %></td>
                <td><%= rs.getInt("jumlah") %></td>
                <td>Rp <%= rs.getDouble("total") %></td>
                <td>
                    <a href="../HapusReservasiServlet?id=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm">Hapus</a>
                </td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>