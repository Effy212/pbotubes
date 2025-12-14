<!DOCTYPE html>
<html lang="id">
<head>
    <title>Daftar - Restoran Kami</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-4">
            <div class="signup-card p-4">
                <div class="text-center mb-4">
                    <i class="fas fa-user-plus fa-3x text-success mb-3"></i>
                    <h3 class="fw-bold">Daftar Akun</h3>
                    <p class="text-muted">Buat akun baru untuk reservasi</p>
                </div>

                <form method="post" action="RegisterServlet">
                    <div class="mb-3">
                        <label for="nama" class="form-label">
                            <i class="fas fa-user me-2"></i>Nama Lengkap
                        </label>
                        <input type="text" name="nama" id="nama" class="form-control" placeholder="Masukkan nama lengkap" required>
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">
                            <i class="fas fa-envelope me-2"></i>Email
                        </label>
                        <input type="email" name="email" id="email" class="form-control" placeholder="Masukkan email" required>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">
                            <i class="fas fa-lock me-2"></i>Password
                        </label>
                        <input type="password" name="password" id="password" class="form-control" placeholder="Masukkan password" required>
                    </div>

                    <div class="mb-4">
                        <label for="kontak" class="form-label">
                            <i class="fas fa-phone me-2"></i>Kontak
                        </label>
                        <input type="text" name="kontak" id="kontak" class="form-control" placeholder="Masukkan nomor telepon" required>
                    </div>

                    <button type="submit" class="btn btn-success btn-custom w-100 mb-3">
                        <i class="fas fa-user-plus me-2"></i>Daftar
                    </button>

                    <div class="text-center">
                        <a href="login.jsp" class="text-decoration-none">
                            <i class="fas fa-sign-in-alt me-1"></i>Sudah punya akun? Login
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>
