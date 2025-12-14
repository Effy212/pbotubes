-- Buat database jika belum ada
CREATE DATABASE IF NOT EXISTS db_reservasi_restoran;

-- Gunakan database
USE db_reservasi_restoran;

-- Tabel admin
CREATE TABLE IF NOT EXISTS admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- Tabel pelanggan
CREATE TABLE IF NOT EXISTS pelanggan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    kontak VARCHAR(255)
);

-- Tabel menu
CREATE TABLE IF NOT EXISTS menu (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_menu VARCHAR(255) NOT NULL,
    harga DOUBLE NOT NULL,
    gambar VARCHAR(255)  -- Path ke gambar menu
);

-- Tabel meja
CREATE TABLE IF NOT EXISTS meja (
    nomor_meja INT PRIMARY KEY,
    jenis VARCHAR(50) NOT NULL,
    biaya_tambahan DOUBLE DEFAULT 0
);

-- Tabel reservasi
CREATE TABLE IF NOT EXISTS reservasi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_pelanggan INT NOT NULL,
    nomor_meja INT NOT NULL,
    id_menu INT NOT NULL,
    waktu DATETIME NOT NULL,
    jumlah INT NOT NULL,
    total DOUBLE NOT NULL,
    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id),
    FOREIGN KEY (nomor_meja) REFERENCES meja(nomor_meja),
    FOREIGN KEY (id_menu) REFERENCES menu(id)
);

-- Insert data sample admin
INSERT INTO admin (email, password) VALUES ('admin@restoran.com', 'admin123') ON DUPLICATE KEY UPDATE email=email;

-- Insert data sample pelanggan
INSERT INTO pelanggan (nama, email, password, kontak) VALUES 
('John Doe', 'john@example.com', 'password123', '08123456789'),
('Jane Smith', 'jane@example.com', 'password123', '08198765432') 
ON DUPLICATE KEY UPDATE nama=nama;

-- Insert data sample menu
INSERT INTO menu (nama_menu, harga, gambar) VALUES 
('Nasi Goreng Seafood', 55000, 'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80'),
('Nasi Goreng Biasa', 35000, 'https://images.unsplash.com/photo-1517244683847-7456b63c5969?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80'),
('Mie Goreng', 40000, 'https://images.unsplash.com/photo-1585032226651-759b68dfd3d6?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80') 
ON DUPLICATE KEY UPDATE nama_menu=nama_menu;

-- Insert data sample meja
INSERT INTO meja (nomor_meja, jenis, biaya_tambahan) VALUES 
(1, 'VIP Indoor', 50000),
(2, 'Reguler Outdoor', 0),
(3, 'VIP Terrace', 75000),
(4, 'Reguler Indoor', 0) 
ON DUPLICATE KEY UPDATE jenis=jenis;