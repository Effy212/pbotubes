<%
    // Proteksi halaman
    if (session.getAttribute("role") == null ||
        !"pelanggan".equals(session.getAttribute("role"))) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String nama = (String) session.getAttribute("nama");
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Dashboard Pelanggan - Restoran Kami</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="#">
            <i class="fas fa-utensils text-primary"></i> Restoran Kami
        </a>
        <button class="navbar-toggler" type="button" onclick="toggleNavbar()">
            <span class="navbar-toggler-icon">☰</span>
        </button>
        <ul class="navbar-nav" id="navbarNav">
            <li class="nav-item">
                <a class="nav-link active" href="dashboard.jsp">Dashboard</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="reservasi.jsp">Reservasi</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="reservasi_list.jsp">Riwayat</a>
            </li>
            <li class="nav-item">
                <a class="nav-link text-danger" href="../LogoutServlet">
                    <i class="fas fa-sign-out-alt me-1"></i>Logout
                </a>
            </li>
        </ul>
    </div>
</nav>

<!-- Welcome Section -->
<section class="welcome-section mt-5">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h2>Selamat Datang, <%= nama %>!</h2>
                <p class="lead">Kelola reservasi Anda dengan mudah dan nikmati pengalaman kuliner terbaik.</p>
            </div>
            <div class="col-md-4 text-center">
                <i class="fas fa-user-circle fa-5x text-white"></i>
            </div>
        </div>
    </div>
</section>

<div class="container mt-4">

    <!-- Menu Utama -->
    <div class="row">

        <!-- Reservasi -->
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <div class="card-body text-center p-4">
                    <i class="fas fa-calendar-plus fa-3x text-success mb-3"></i>
                    <h5 class="card-title">Buat Reservasi</h5>
                    <p class="card-text text-muted">
                        Pilih menu, meja VIP / Reguler, dan waktu reservasi
                    </p>
                    <a href="reservasi.jsp" class="btn btn-success btn-custom w-100">
                        <i class="fas fa-plus me-2"></i>Buat Reservasi
                    </a>
                </div>
            </div>
        </div>

        <!-- Lihat Reservasi -->
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <div class="card-body text-center p-4">
                    <i class="fas fa-list fa-3x text-info mb-3"></i>
                    <h5 class="card-title">Riwayat Reservasi</h5>
                    <p class="card-text text-muted">
                        Lihat dan kelola reservasi Anda
                    </p>
                    <a href="reservasi_list.jsp" class="btn btn-info btn-custom w-100">
                        <i class="fas fa-eye me-2"></i>Lihat Reservasi
                    </a>
                </div>
            </div>
        </div>

        <!-- Info -->
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <div class="card-body text-center p-4">
                    <i class="fas fa-info-circle fa-3x text-warning mb-3"></i>
                    <h5 class="card-title">Informasi</h5>
                    <p class="card-text text-muted">
                        Meja VIP dikenakan biaya tambahan Rp 50.000
                    </p>
                    <span class="badge bg-warning text-dark fs-6">
                        <i class="fas fa-star me-1"></i>VIP Lebih Mahal
                    </span>
                </div>
            </div>
        </div>

    </div>
</div>

<script>
    function toggleNavbar() {
        const nav = document.getElementById('navbarNav');
        nav.classList.toggle('show');
    }
</script>
</body>
</html>