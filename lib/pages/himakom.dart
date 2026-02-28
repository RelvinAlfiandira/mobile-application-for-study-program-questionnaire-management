import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HimakomPage extends StatelessWidget {
  const HimakomPage({super.key});

  // Fungsi untuk membuka URL
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[800],
        title: const Text('Himpunan Mahasiswa Ilmu Komputer'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/himakom.jpeg',
              width: 150,
              height: 150,
            ),
            const Text(
              'HIMAKOM - FMIPA\nUniversitas Pakuan',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildLinkButton('Link Aspirasi', 'https://forms.gle/ry4nn5oKkZyeVB4o6'),
            _buildLinkButton('Link Instagram', 'https://www.instagram.com/himakom_unpak?igsh=NzNkZjV5ZDJuNDM4'),
            _buildLinkButton('Link YouTube', 'https://youtube.com/@himakomunpak?si=VyABIejnRjR0SHuK'),
            _buildLinkButton('Link TikTok', 'https://www.tiktok.com/@himakom_unpak?_t=8ruX3mqRKXQ&_r=1'),
          ],
        ),
      ),
    );
  }

  // Widget untuk tombol link
  Widget _buildLinkButton(String text, String url) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () => _launchURL(url),  // Aksi untuk membuka URL
        child: Text(text),
      ),
    );
  }
}
