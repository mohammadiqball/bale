-- ============================================================
-- Warbal Mart - Database Schema + Seed Data
-- MySQL 5.7 | Engine: InnoDB | Charset: utf8mb4
-- ============================================================

CREATE DATABASE IF NOT EXISTS `warbal_mart_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `warbal_mart_db`;

-- ------------------------------------------------------------
-- Table: kasir
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `kasir` (
  `id`         INT          NOT NULL AUTO_INCREMENT,
  `username`   VARCHAR(100) NOT NULL,
  `email`      VARCHAR(191) NOT NULL,
  `password`   VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kasir_username` (`username`),
  UNIQUE KEY `uq_kasir_email`    (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Table: kategori
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `kategori` (
  `id`         INT          NOT NULL AUTO_INCREMENT,
  `nama`       VARCHAR(100) NOT NULL,
  `alias`      CHAR(3)      NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kategori_alias` (`alias`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Table: produk
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `produk` (
  `id`          INT           NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(191)  NOT NULL,
  `sku`         VARCHAR(100)  NOT NULL,
  `discount`    DECIMAL(5,2)  NOT NULL DEFAULT 0.00,
  `kategori_id` INT           NOT NULL,
  `berat`       INT           NOT NULL DEFAULT 0 COMMENT 'gram',
  `price`       DECIMAL(15,2) NOT NULL,
  `stock`       INT           NOT NULL DEFAULT 0,
  `sold`        INT           NOT NULL DEFAULT 0,
  `created_at`  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_produk_sku` (`sku`),
  KEY `fk_produk_kategori_idx` (`kategori_id`),
  CONSTRAINT `fk_produk_kategori`
    FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------
-- Table: transaksi
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `transaksi` (
  `id`            INT           NOT NULL AUTO_INCREMENT,
  `kode`          VARCHAR(50)   NOT NULL,
  `products`      JSON          NOT NULL,
  `grand_total`   DECIMAL(15,2) NOT NULL,
  `kasir_id`      INT           NOT NULL,
  `amount_paid`   DECIMAL(15,2) NOT NULL,
  `change_amount` DECIMAL(15,2) NOT NULL,
  `created_at`    TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_transaksi_kode` (`kode`),
  KEY `fk_transaksi_kasir_idx` (`kasir_id`),
  CONSTRAINT `fk_transaksi_kasir`
    FOREIGN KEY (`kasir_id`) REFERENCES `kasir` (`id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- SEED: Kasir
-- Semua default password: "password"
-- Hash: password_hash('password', PASSWORD_BCRYPT) via PHP 7.2
-- ============================================================
INSERT INTO `kasir` (`username`, `email`, `password`) VALUES
('admin', 'admin@warbalmart.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('budi',  'budi@warbalmart.com',  '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('sari',  'sari@warbalmart.com',  '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');


-- ============================================================
-- SEED: Kategori
-- alias = 3 huruf kapital, prefix SKU
-- ============================================================
INSERT INTO `kategori` (`nama`, `alias`) VALUES
('Minuman',     'MIN'),
('Makanan',     'MAK'),
('Snack',       'SNK'),
('Rokok',       'ROK'),
('Kebersihan',  'KBR'),
('Frozen Food', 'FRZ'),
('Bumbu Dapur', 'BMB'),
('Perawatan',   'PRW');


-- ============================================================
-- SEED: Produk
-- Format SKU: ALIAS-NAMASINGKAT-BERATg
-- ============================================================

-- MINUMAN (kategori_id = 1)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Aqua Mineral 600ml',            'MIN-AQUA-600G',   0.00, 1,  600,  3000, 120, 340),
('Aqua Mineral 1500ml',           'MIN-AQUA-1500G',  0.00, 1, 1500,  5000,  80, 210),
('Teh Botol Sosro 350ml',         'MIN-TEHB-350G',   0.00, 1,  350,  4000, 100, 280),
('Pocari Sweat 500ml',            'MIN-POCA-500G',   0.00, 1,  500,  8000,  60, 150),
('Coca-Cola 390ml',               'MIN-COLA-390G',   0.00, 1,  390,  6000,  75, 190),
('Sprite 390ml',                  'MIN-SPRT-390G',   0.00, 1,  390,  6000,  70, 160),
('Good Day Cappuccino 250ml',     'MIN-GDCP-250G',   0.00, 1,  250,  5000,  50,  90),
('Mizone Passion Fruit 500ml',    'MIN-MIZN-500G',   5.00, 1,  500,  5500,  45,  80),
('Floridina Orange 350ml',        'MIN-FLOR-350G',   0.00, 1,  350,  4000,  90, 120),
('Kopi ABC Susu Kaleng 200ml',    'MIN-KABC-200G',   0.00, 1,  200,  6500,  40,  70);

-- MAKANAN (kategori_id = 2)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Indomie Goreng 85g',            'MAK-INDG-85G',    0.00, 2,   85,  3500, 200, 520),
('Indomie Soto 75g',              'MAK-INDS-75G',    0.00, 2,   75,  3500, 180, 470),
('Mie Sedaap Goreng 87g',         'MAK-MSDG-87G',    0.00, 2,   87,  3000, 150, 380),
('Pop Mie Ayam 75g',              'MAK-POMA-75G',    0.00, 2,   75,  4500,  80, 210),
('Sarimi Isi 2 Ayam Bawang 140g', 'MAK-SRMB-140G',   0.00, 2,  140,  4000, 100, 230),
('Roma Kelapa 135g',              'MAK-ROMK-135G',   0.00, 2,  135,  8000,  60, 140),
('Sari Roti Tawar 220g',          'MAK-SRTR-220G',   0.00, 2,  220, 12000,  40,  95),
('Ultra Milk Full Cream 250ml',   'MAK-ULFC-250G',   0.00, 2,  250,  5500,  70, 160);

-- SNACK (kategori_id = 3)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Chitato Sapi Panggang 68g',     'SNK-CHTS-68G',    0.00, 3,   68,  9000,  80, 220),
('Chitato Jagung Bakar 68g',      'SNK-CHTJ-68G',    0.00, 3,   68,  9000,  75, 200),
('Piattos Keju 78g',              'SNK-PTKJ-78G',    0.00, 3,   78,  9000,  65, 180),
('Qtela Singkong Original 75g',   'SNK-QTSO-75G',    0.00, 3,   75,  8000,  55, 130),
('Lays Classic Salted 68g',       'SNK-LYSC-68G',   10.00, 3,   68, 11000,  50, 120),
('Cheetos Jagung 60g',            'SNK-CHEJ-60G',    0.00, 3,   60,  7000,  90, 240),
('Oreo Original 119g',            'SNK-OREO-119G',   0.00, 3,  119, 12000,  60, 170),
('Tango Wafer Coklat 176g',       'SNK-TNGC-176G',   0.00, 3,  176, 14000,  45, 110),
('Richeese Nabati 35g',           'SNK-RCHN-35G',    0.00, 3,   35,  3000, 150, 390),
('Momogi Rasa Keju 10g',          'SNK-MMKJ-10G',    0.00, 3,   10,  1000, 200, 510);

-- ROKOK (kategori_id = 4)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Gudang Garam Surya 12 Batang',  'ROK-GGSR-24G',    0.00, 4,   24, 24000, 100, 280),
('Djarum Super 12 Batang',        'ROK-DJSP-24G',    0.00, 4,   24, 22000,  90, 260),
('Marlboro Red 20 Batang',        'ROK-MLBR-40G',    0.00, 4,   40, 38000,  50, 120),
('Sampoerna Mild 16 Batang',      'ROK-SMML-32G',    0.00, 4,   32, 26000,  80, 210),
('LA Lights Menthol 16 Batang',   'ROK-LALM-32G',    0.00, 4,   32, 24000,  70, 190),
('Dji Sam Soe 234 12 Batang',     'ROK-DSS2-24G',    0.00, 4,   24, 28000,  60, 140);

-- KEBERSIHAN (kategori_id = 5)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Lifebuoy Total 10 70g',         'KBR-LFTL-70G',    0.00, 5,   70,  4500,  80, 190),
('Rinso Anti Noda 800g',          'KBR-RSAN-800G',   5.00, 5,  800, 24000,  40,  90),
('Sunlight Jeruk Nipis 800ml',    'KBR-SLJN-800G',   0.00, 5,  800, 16000,  45, 100),
('Pepsodent Herbal 190g',         'KBR-PPHR-190G',   0.00, 5,  190, 13000,  60, 140),
('Rejoice Shampoo 170ml',         'KBR-RJSH-170G',   0.00, 5,  170, 18000,  35,  80),
('Baygon Spray Lavender 600ml',   'KBR-BGLV-600G',  10.00, 5,  600, 38000,  20,  45),
('Softex Comfort 10s',            'KBR-SFCM-50G',    0.00, 5,   50,  9000,  55, 120),
('Tisu Paseo 250 Sheet',          'KBR-TSPS-150G',   0.00, 5,  150,  9500,  70, 160);

-- FROZEN FOOD (kategori_id = 6)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Fiesta Nugget Ayam 500g',       'FRZ-FSNG-500G',   0.00, 6,  500, 36000,  30,  75),
('So Good Chicken Strip 500g',    'FRZ-SGCS-500G',   5.00, 6,  500, 38000,  25,  60),
('Kanzler Frankfurter 500g',      'FRZ-KNFF-500G',   0.00, 6,  500, 32000,  20,  50),
('Cedea Siomay Udang 200g',       'FRZ-CDSU-200G',   0.00, 6,  200, 18000,  35,  80);

-- BUMBU DAPUR (kategori_id = 7)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Royco Ayam 100g',               'BMB-RYCA-100G',   0.00, 7,  100,  5000, 100, 240),
('Masako Sapi 100g',              'BMB-MSKS-100G',   0.00, 7,  100,  5000,  90, 210),
('Sasa Garam Beriodium 250g',     'BMB-SSGB-250G',   0.00, 7,  250,  4000, 120, 300),
('Kecap Bango Manis 135ml',       'BMB-BNGM-220G',   0.00, 7,  220, 10000,  60, 140),
('Saori Saus Tiram 270ml',        'BMB-SOST-270G',   0.00, 7,  270, 12000,  40,  90),
('ABC Saus Sambal Pedas 270ml',   'BMB-ABCS-270G',   0.00, 7,  270,  9000,  80, 190);

-- PERAWATAN (kategori_id = 8)
INSERT INTO `produk` (`name`, `sku`, `discount`, `kategori_id`, `berat`, `price`, `stock`, `sold`) VALUES
('Hansaplast Plester Klasik 10s', 'PRW-HNPL-20G',    0.00, 8,   20,  8000,  50, 110),
('Betadine Solution 30ml',        'PRW-BTDS-30G',     0.00, 8,   30, 22000,  25,  55),
('Panadol Extra 4 Tablet',        'PRW-PNDE-8G',      0.00, 8,    8, 10000,  60, 130),
('Counterpain Cool 30g',          'PRW-CTPC-30G',     0.00, 8,   30, 28000,  20,  40),
('Vicks Vaporub 10g',             'PRW-VKVP-10G',     0.00, 8,   10, 18000,  30,  70),
('Promag Tablet 10s',             'PRW-PRMG-15G',     0.00, 8,   15,  8000,  50, 115);
