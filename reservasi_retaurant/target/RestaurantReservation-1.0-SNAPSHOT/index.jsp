<!DOCTYPE html>
<html lang="id">
<head>
    <title>Sistem Reservasi Restoran</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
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
                <a class="nav-link" href="#home">Beranda</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#about">Tentang</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#contact">Kontak</a>
            </li>
        </ul>
    </div>
</nav>

<!-- Hero Section -->
<section id="home" class="hero-section">
    <div class="text-center">
        <h1>Selamat Datang di Restoran Kami</h1>
        <p class="lead">Nikmati pengalaman kuliner terbaik dengan reservasi online yang mudah</p>
    </div>
</section>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5 mb-4">
            <div class="card h-100">
                <div class="card-body text-center p-5">
                    <i class="fas fa-sign-in-alt fa-3x text-primary mb-3"></i>
                    <h5 class="card-title">Sudah Punya Akun?</h5>
                    <p class="card-text text-muted">Masuk untuk mengelola reservasi Anda</p>
                    <a href="login.jsp" class="btn btn-primary btn-custom">
                        <i class="fas fa-sign-in-alt me-2"></i>Login
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-5 mb-4">
            <div class="card h-100">
                <div class="card-body text-center p-5">
                    <i class="fas fa-user-plus fa-3x text-success mb-3"></i>
                    <h5 class="card-title">Pelanggan Baru</h5>
                    <p class="card-text text-muted">Daftar sekarang dan mulai reservasi</p>
                    <a href="signup.jsp" class="btn btn-success btn-custom">
                        <i class="fas fa-user-plus me-2"></i>Daftar
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- About Section -->
    <section id="about" class="mt-5">
        <div class="row">
            <div class="col-md-6">
                <h3>Tentang Kami</h3>
                <p>Restoran kami menyediakan berbagai hidangan lezat dengan suasana yang nyaman. Lakukan reservasi meja secara online untuk pengalaman yang lebih baik.</p>
                <ul class="list-unstyled">
                    <li><i class="fas fa-check text-success me-2"></i>Menu berkualitas tinggi</li>
                    <li><i class="fas fa-check text-success me-2"></i>Pelayanan prima</li>
                    <li><i class="fas fa-check text-success me-2"></i>Reservasi mudah</li>
                </ul>
            </div>
            <div class="col-md-6">
                <img src="https://images.unsplash.com/photo-1555396273-367ea4eb4db5?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80" class="img-fluid rounded" alt="Restoran Interior">
            </div>
        </div>
    </section>
</div>

<!-- Footer -->
<footer id="contact">
    <div class="container text-center">
        <div class="row">
            <div class="col-md-4">
                <h5>Kontak Kami</h5>
                <p><i class="fas fa-phone me-2"></i>+62 123 456 789</p>
                <p><i class="fas fa-envelope me-2"></i>info@restoran.com</p>
                <p><i class="fas fa-map-marker-alt me-2"></i>Jl. Restoran No. 123, Kota</p>
            </div>
            <div class="col-md-4">
                <h5>Jam Operasional</h5>
                <p>Senin - Minggu: 10:00 - 22:00</p>
            </div>
            <div class="col-md-4">
                <h5>Ikuti Kami</h5>
                <a href="#" class="text-white me-3"><i class="fab fa-facebook fa-2x"></i></a>
                <a href="#" class="text-white me-3"><i class="fab fa-instagram fa-2x"></i></a>
                <a href="#" class="text-white"><i class="fab fa-twitter fa-2x"></i></a>
            </div>
        </div>
        <hr>
        <p>&copy; 2025 Restoran Kami. Semua hak dilindungi.</p>
    </div>
</footer>

<script>
    function toggleNavbar() {
        const nav = document.getElementById('navbarNav');
        nav.classList.toggle('show');
    }
</script>
</body>
</html>
