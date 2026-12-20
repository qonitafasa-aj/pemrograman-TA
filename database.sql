
CREATE DATABASE smart_warehouse;

USE smart_warehouse;

CREATE TABLE barang (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_barang VARCHAR(20) NOT NULL UNIQUE,
    nama_barang VARCHAR(100) NOT NULL,
    kategori VARCHAR(50) NOT NULL,
    stok INT NOT NULL DEFAULT 0,
    satuan VARCHAR(20) NOT NULL,
    lokasi VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO barang
(kode_barang, nama_barang, kategori, stok, satuan, lokasi)
VALUES
('BRG001', 'Beras', 'Makanan', 100, 'Kg', 'Rak A1'),
('BRG002', 'Minyak Goreng', 'Makanan', 75, 'Liter', 'Rak A2'),
('BRG003', 'Gula', 'Makanan', 50, 'Kg', 'Rak A3'),
('BRG004', 'Kardus', 'Perlengkapan', 200, 'Pcs', 'Rak B1'),
('BRG005', 'Sabun', 'Kebersihan', 80, 'Pcs', 'Rak B2');
SELECT name FROM sqlite_master
WHERE type = 'table';