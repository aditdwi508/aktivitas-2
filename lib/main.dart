import 'package:flutter/material.dart';

void main() {
  runApp(const KbckApp());
}

class KbckApp extends StatelessWidget {
  const KbckApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab KBCK - Ruang Baca',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey.shade100, 
        fontFamily: 'Roboto', 
      ),
      home: const KategoriScreen(), 
    );
  }
}

// ==========================================
// SCREEN 1: HALAMAN KATEGORI (KIRI)
// ==========================================
class KategoriScreen extends StatelessWidget {
  const KategoriScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Banner Ruang Baca Digital
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    // JALUR SUDAH DIPERBAIKI TAMBAH IMAGES/
                    image: AssetImage('assets/images/banner.jpg'), 
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Ruang Baca Digital:',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Pinjam & Baca Buku secara Gratis',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              _buildCategoryBtn(context, 'Fiksi & Novel'),
              const SizedBox(height: 15),
              _buildCategoryBtn(context, 'Teknologi & IT'),
              const SizedBox(height: 15),
              _buildCategoryBtn(context, 'Sains & Matematika'),
              const SizedBox(height: 15),
              _buildCategoryBtn(context, 'Sejarah Dunia'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryBtn(BuildContext context, String title) {
    return OutlinedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DetailBukuScreen()),
        );
      },
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.grey.shade200,
        minimumSize: const Size(double.infinity, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: const BorderSide(color: Colors.black54, width: 1.5),
      ),
      child: Text(
        title, 
        style: const TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ==========================================
// SCREEN 2: HALAMAN DETAIL BUKU (TENGAH)
// ==========================================
class DetailBukuScreen extends StatelessWidget {
  const DetailBukuScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Detail Buku', style: TextStyle(color: Colors.black87)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Horizontal Scroll Gambar Cover Buku 
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    // JALUR SUDAH DIPERBAIKI TAMBAH IMAGES/
                    _buildCoverImage('assets/images/cover.png'), 
                    const SizedBox(width: 10),
                    _buildCoverImage('assets/images/cover.png'),
                    const SizedBox(width: 10),
                    _buildCoverImage('assets/images/cover.png'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text('Hujan', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const Text('Tere Liye', style: TextStyle(fontSize: 16, color: Colors.black54, fontWeight: FontWeight.w600)),
              const SizedBox(height: 15),

              const Text(
                'Novel fiksi ilmiah bertema persahabatan, cinta, dan melupakan, berlatar masa depan setelah bencana besar.',
                style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  _buildTag('320 Hal'),
                  const SizedBox(width: 15),
                  _buildTag('Bahasa Indo'),
                ],
              ),
              
              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  _showKonfirmasiDialog(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E293B), 
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Pinjam Buku', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoverImage(String assetPath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(assetPath, width: 140, fit: BoxFit.cover), 
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.shade100, 
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
    );
  }

  // ==========================================
  // SCREEN 3: POP-UP KONFIRMASI (KANAN)
  // ==========================================
  void _showKonfirmasiDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          contentPadding: const EdgeInsets.all(20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.bookmark, size: 40, color: Color(0xFF1E293B)),
              const SizedBox(height: 10),
              const Text('Konfirmasi Pinjam', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text(
                'Apakah Anda yakin ingin meminjam buku ini?\nBatas waktu: 7 Hari.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 20),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade100,
                      foregroundColor: Colors.black87,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    child: const Text('Batal', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); 
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Buku "Hujan" berhasil dipinjam!')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E293B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 12),
                    ),
                    child: const Text('Ok', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}