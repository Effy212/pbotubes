<%
    // Proteksi halaman
    if (session.getAttribute("role") == null ||
        !"pelanggan".equals(session.getAttribute("role"))) {
        response.sendRedirect("../login.jsp");
        return;
    }
    int idPelanggan = (int) session.getAttribute("id");
%>
<%@ page import="java.sql.*" %>
<%@ page import="config.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Daftar Reservasi</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../style.css">
</head>
<body class="bg-light">

<div class="container mt-4">

    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4>Daftar Reservasi Anda</h4>
        <a href="dashboard.jsp" class="btn btn-secondary btn-sm">Kembali</a>
    </div>

    <table class="table table-striped">
        <thead>
            <tr>
                <th>ID</th>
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
                     PreparedStatement ps = conn.prepareStatement(
                         "SELECT r.id, r.nomor_meja, m.nama_menu, r.waktu, r.jumlah, r.total " +
                         "FROM reservasi r " +
                         "JOIN menu m ON r.id_menu = m.id " +
                         "WHERE r.id_pelanggan = ?");
                     ) {
                    ps.setInt(1, idPelanggan);
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getInt("nomor_meja") %></td>
                <td><%= rs.getString("nama_menu") %></td>
                <td><%= rs.getString("waktu") %></td>
                <td><%= rs.getInt("jumlah") %></td>
                <td>Rp <%= rs.getDouble("total") %></td>
                <td>
                    <a href="../HapusReservasiServlet?id=<%= rs.getInt("id") %>&redirect=pelanggan/dashboard.jsp" class="btn btn-danger btn-sm">Batal</a>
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