<%
    // Proteksi halaman
    if (session.getAttribute("role") == null ||
        !"pelanggan".equals(session.getAttribute("role"))) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<%@ page import="java.sql.*" %>
<%@ page import="config.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Buat Reservasi</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../style.css">
</head>
<body class="bg-light">

<div class="container mt-4">

    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4>Buat Reservasi</h4>
        <a href="dashboard.jsp" class="btn btn-secondary btn-sm">Kembali</a>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow">
                <div class="card-body">
                    <form action="../TambahReservasiServlet" method="post">

                        <div class="mb-3">
                            <label class="form-label">Pilih Menu</label>
                            <div class="row">
                                <%
                                    try (Connection conn = DatabaseConnection.getConnection();
                                         Statement stmt = conn.createStatement();
                                         ResultSet rs = stmt.executeQuery("SELECT id, nama_menu, harga FROM menu")) {
                                        while (rs.next()) {
                                %>
                                <div class="col-md-3 mb-3">
                                    <div class="card">
                                        <div class="card-body">
                                            <h6 class="card-title"><%= rs.getString("nama_menu") %></h6>
                                            <p class="card-text">Rp <%= rs.getDouble("harga") %></p>
                                            <input type="radio" name="menu" value="<%= rs.getInt("id") %>" required>
                                        </div>
                                    </div>
                                </div>
                                <%
                                        }
                                    } catch (Exception e) {
                                        e.printStackTrace();
                                    }
                                %>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Pilih Meja (Klik pada meja di bawah)</label>
                            <div id="table-layout" class="border p-3" style="position: relative; height: 500px; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); border-radius: 15px; overflow: hidden;">
                                <!-- Area VIP -->
                                <div style="position: absolute; top: 10px; left: 10px; background: rgba(255,215,0,0.8); padding: 5px 10px; border-radius: 10px; font-size: 14px; font-weight: bold; color: #333;">Area VIP</div>
                                <!-- Area Reguler -->
                                <div style="position: absolute; top: 10px; right: 10px; background: rgba(0,123,255,0.8); padding: 5px 10px; border-radius: 10px; font-size: 14px; font-weight: bold; color: white;">Area Reguler</div>
                                <!-- Garis pemisah -->
                                <div style="position: absolute; top: 50%; left: 0; right: 0; height: 2px; background: #ddd; transform: translateY(-50%);"></div>
                                <%
                                    try (Connection conn = DatabaseConnection.getConnection();
                                         Statement stmt = conn.createStatement();
                                         ResultSet rs = stmt.executeQuery("SELECT nomor_meja, jenis, biaya_tambahan FROM meja")) {
                                        while (rs.next()) {
                                            int nomor = rs.getInt("nomor_meja");
                                            String jenis = rs.getString("jenis");
                                            double biaya = rs.getDouble("biaya_tambahan");
                                            int kapasitas = jenis.contains("VIP") ? 4 : 2;
                                            String style = "";
                                            String areaClass = jenis.contains("VIP") ? "vip" : "regular";
                                            if (nomor == 1) style = "top: 80px; left: 100px;"; // VIP atas
                                            else if (nomor == 2) style = "top: 300px; right: 100px;"; // Reguler bawah
                                            else if (nomor == 3) style = "top: 200px; left: 250px;"; // VIP tengah
                                            else if (nomor == 4) style = "top: 400px; right: 250px;"; // Reguler bawah
                                            String statusClass = (nomor == 2) ? "occupied" : "available";
                                %>
                                <div class="table-seat <%= areaClass %> <%= statusClass %>" 
                                     style="position: absolute; width: 90px; height: 90px; border-radius: 15px; box-shadow: 0 4px 8px rgba(0,0,0,0.2); display: flex; flex-direction: column; justify-content: center; align-items: center; font-size: 11px; font-weight: bold; <%= style %>"
                                     data-nomor="<%= nomor %>" data-jenis="<%= jenis %>" data-biaya="<%= biaya %>" data-kapasitas="<%= kapasitas %>">
                                    <div>Meja <%= nomor %></div>
                                    <div><%= jenis %></div>
                                    <div>Kap: <%= kapasitas %></div>
                                </div>
                                <%
                                        }
                                    } catch (Exception e) {
                                        e.printStackTrace();
                                    }
                                %>
                            </div>
                            <input type="hidden" name="meja" id="selected-meja" required>
                            <small class="text-muted">Meja yang dipilih: <span id="selected-info">Belum ada</span></small>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Jumlah Orang</label>
                            <input name="jumlah" type="number" class="form-control" placeholder="Jumlah Orang" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Waktu Reservasi</label>
                            <input name="waktu" type="datetime-local" class="form-control" required>
                        </div>

                        <button class="btn btn-success w-100">Reservasi</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    let selectedSeat = null;

    document.querySelectorAll('.table-seat').forEach(seat => {
        seat.addEventListener('click', function() {
            if (this.classList.contains('occupied') || this.classList.contains('disabled')) return;

            // Hapus selected dari semua
            document.querySelectorAll('.table-seat').forEach(s => s.classList.remove('selected'));
            // Tambah selected ke yang diklik
            this.classList.add('selected');
            selectedSeat = this;
            // Set hidden input
            document.getElementById('selected-meja').value = this.dataset.nomor;
            // Update info
            const biaya = parseFloat(this.dataset.biaya) > 0 ? ' (+Rp ' + this.dataset.biaya + ')' : '';
            document.getElementById('selected-info').textContent = this.dataset.jenis + ' Meja ' + this.dataset.nomor + biaya;
        });
    });

    // Handle jumlah orang untuk kapasitas
    document.querySelector('input[name="jumlah"]').addEventListener('input', function() {
        const jumlah = parseInt(this.value) || 0;
        document.querySelectorAll('.table-seat').forEach(seat => {
            const kapasitas = parseInt(seat.dataset.kapasitas);
            if (seat.classList.contains('occupied')) return;
            if (jumlah > kapasitas) {
                seat.classList.add('capacity-issue');
                seat.classList.remove('available');
            } else {
                seat.classList.remove('capacity-issue');
                if (!seat.classList.contains('selected')) {
                    seat.classList.add('available');
                }
            }
        });
    });
</script>

</body>
</html>
