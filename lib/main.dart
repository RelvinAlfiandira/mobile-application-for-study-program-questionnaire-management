import 'package:flutter/material.dart';
import 'pages/bem.page.dart';
import 'pages/himakom.dart';
import 'pages/prodi.dart';
import 'pages/dosen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Dashboard()),
        );
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/fmipa.jpeg',
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[800],
        title: const Text(
          'Fakultas Matematika dan Ilmu Pengetahuan Alam',
          style: TextStyle(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            _buildDashboardItem(context, 'Badan Eksekutif Mahasiswa - FMIPA',
                'assets/bem_mipa.jpeg', const BemPage()),
            _buildDashboardItem(
                context,
                'Himpunan Mahasiswa Ilmu Komputer - FMIPA',
                'assets/himakom.jpeg',
                const HimakomPage()),
            _buildDashboardItem(context, 'Prodi Ilmu Komputer',
                'assets/mipa.jpeg', const ProdiPage()),
            _buildDashboardItem(context, 'Dosen Ilmu Komputer',
                'assets/mipa.jpeg', const DosenPage()),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardItem(
      BuildContext context, String title, String imagePath, Widget targetPage) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => targetPage),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.green[800],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 60,
              height: 60,
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
