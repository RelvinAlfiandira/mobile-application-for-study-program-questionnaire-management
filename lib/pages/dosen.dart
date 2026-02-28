import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DosenPage extends StatelessWidget {
  const DosenPage({super.key});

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
        title: const Text('Dosen Fakultas MIPA'),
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
              'Dosen Fakultas MIPA\nUniversitas Pakuan',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildLinkButton(
                'Link Penilaian Dosen', 'https://forms.gle/yfhNKE8JsnBAwWxJ8'),
            _buildLinkButton('Link Nomor Dosen',
                'https://drive.google.com/file/d/1vb3utDtsAsIhlM8L0AKrw5SVePVJQZ6D/view?usp=sharing'),
          ],
        ),
      ),
    );
  }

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
        onPressed: () => _launchURL(url),
        child: Text(
          text,
          style: const TextStyle(color: Colors.black),
        ),
      ),
    );
  }
}
