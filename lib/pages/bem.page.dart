import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';  // Import url_launcher

class BemPage extends StatelessWidget {
  const BemPage({super.key});

  // Fungsi untuk membuka URL
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[800],
        title: const Text('Badan Eksekutif Mahasiswa'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/bem_mipa.jpeg',  // Pastikan gambar ini ada di folder assets
              width: 150,
              height: 150,
            ),
            const SizedBox(height: 20),
            const Text(
              'BEM - FMIPA\nUniversitas Pakuan',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildLinkButton('Link Aspirasi', 'https://bit.ly/aspirasifmipa2024'),
            _buildLinkButton('Link Instagram', 'https://www.instagram.com/bemfmipa_unpak?igsh=Z3h6YWNoeGVpbDln&utm_source=qr'),
            _buildLinkButton('Link Youtube', 'https://youtube.com/@officialbemfmipa3571?si=7I9H2Q6V1QNS1WpY'),
            _buildLinkButton('Link Tiktok', 'https://www.tiktok.com/@bemfmipa_unpak?_t=8ruWpxpjH2f&_r=1'),
          ],
        ),
      ),
    );
  }

  // Widget untuk membuat tombol link
  Widget _buildLinkButton(String text, String url) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green[800], // Warna tombol
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          minimumSize: const Size(200, 50), // Panjang tombol hampir penuh
        ),
        onPressed: () => _launchUrl(url),  // Aksi membuka URL
        child: Text(
          text,
          style: const TextStyle(color: Colors.white),  // Warna teks putih
        ),
      ),
    );
  }
}
