import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProdiPage extends StatelessWidget {
  const ProdiPage({super.key});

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
        title: const Text('Prodi Ilmu Komputer'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/fmipa.jpeg',
              width: 150,
              height: 150,
            ),
            const Text(
              'Prodi Ilmu Komputer\nUniversitas Pakuan',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildLinkButton(
                'Link Penilaian Dosen', 'https://forms.gle/yfhNKE8JsnBAwWxJ8'),
            _buildLinkButton(
                'Link Website Ilmu Komputer', 'https://ilkom.unpak.ac.id/'),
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
        onPressed: () => _launchURL(url), // Aksi untuk membuka URL
        child: Text(text),
      ),
    );
  }
}
