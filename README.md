# Warbal Mart - POS System

Sistem POS (Point of Sale) untuk Warbal Mart, Brebes, Jawa Tengah.

## Tech Stack
- PHP 7.2 Native (no framework)
- MySQL 5.7
- Apache2
- Vanilla JS

## Setup Docker

```bash
docker-compose up -d
```

- Web: http://localhost:8080
- phpMyAdmin: http://localhost:8081

## Setup XAMPP

1. Salin folder ke `htdocs/warbal-mart/`
2. Import `database.sql` ke phpMyAdmin
3. Edit `config.php` jika perlu (DB settings)
4. Akses: http://localhost/warbal-mart/

## Default Account

| Username | Password |
|----------|----------|
| admin    | password |

## Register Secret

Default secret untuk registrasi akun baru: `Warbal Mart`

## Fitur

- 🛒 **Kasir POS** - Input produk via SKU/nama, cart management, proses transaksi
- 📋 **Riwayat Transaksi** - Lihat semua transaksi, detail, print/download struk
- 📦 **Manajemen Produk** - CRUD produk dengan auto-generate SKU
- 🏷️ **Manajemen Kategori** - CRUD kategori dengan alias 3 karakter
- 👤 **Profil** - View & edit profil kasir
- 👥 **Daftar Kasir** - Lihat & hapus kasir
- 🔐 **Auth** - Login, Register (dengan secret key), Logout

## SKU Format

Format SKU: `ALIAS-NAMA-BERATg`

Contoh: `MIN-AQUA-600G` (Minuman, Aqua, 600 gram)

## Struk / Receipt

Setelah transaksi, tersedia:
- 🖨️ Print struk (browser print dialog)
- ⬇️ Download/print sebagai PDF
