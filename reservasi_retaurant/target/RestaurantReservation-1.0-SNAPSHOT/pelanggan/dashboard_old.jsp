<%
    // Proteksi halaman
    if (session.getAttribute("role") == null ||
        !"pelanggan".equals(session.getAttribute("role"))) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard Pelanggan</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../style.css">
</head>
<body class="bg-light">

<div class="container mt-4">

    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4>? Halo, Pelanggan</h4>
        <a href="../logout.jsp" class="btn btn-danger btn-sm">Logout</a>
    </div>

    <!-- Menu Utama -->
    <div class="row">

        <!-- Reservasi -->
        <div class="col-md-4 mb-3">
            <div class="card shadow">
                <div class="card-body text-center">
                    <h5>?? Reservasi Meja</h5>
                    <p class="text-muted">
                        Pilih menu, meja VIP / Reguler, dan waktu reservasi
                    </p>
                    <a href="reservasi.jsp" class="btn btn-success w-100">
                        Buat Reservasi
                    </a>
                </div>
            </div>
        </div>

        <!-- Lihat Reservasi -->
        <div class="col-md-4 mb-3">
            <div class="card shadow">
                <div class="card-body text-center">
                    <h5>?? Lihat Reservasi</h5>
                    <p class="text-muted">
                        Lihat dan kelola reservasi Anda
                    </p>
                    <a href="reservasi_list.jsp" class="btn btn-info w-100">
                        Lihat Reservasi
                    </a>
                </div>
            </div>
        </div>

        <!-- Info -->
        <div class="col-md-4 mb-3">
            <div class="card shadow">
                <div class="card-body text-center">
                    <h5>?? Informasi</h5>
                    <p class="text-muted">
                        Meja VIP dikenakan biaya tambahan Rp 50.000
                    </p>
                    <span class="badge bg-warning text-dark">
                        VIP Lebih Mahal
                    </span>
                </div>
            </div>
        </div>

    </div>
</div>

</body>
</html>
