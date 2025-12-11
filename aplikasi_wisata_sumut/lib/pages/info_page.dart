import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Tentang Aplikasi",
        // showBackButton dihapus supaya pakai menu hamburger
      ),
      drawer: const AppDrawer(),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Aplikasi Wisata Sumatera Utara",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Aplikasi ini dirancang untuk membantu wisatawan dalam menemukan "
              "berbagai destinasi menarik yang ada di Provinsi Sumatera Utara. "
              "Mulai dari wisata alam, budaya, sejarah, hingga tempat rekreasi populer.",
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 20),

            const Text(
              "Fitur Utama:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "• Informasi destinasi wisata lengkap\n"
              "• Foto dan deskripsi tempat wisata\n"
              "• Lokasi dan rute menuju destinasi\n"
              "• Navigasi menggunakan Google Maps\n"
              "• Tampilan modern dan mudah digunakan",
              style: TextStyle(fontSize: 15, height: 1.6),
            ),

            const SizedBox(height: 20),

            const Text(
              "Tujuan Pengembangan:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Aplikasi ini dibuat sebagai media informasi digital untuk mendukung "
              "sektor pariwisata Sumatera Utara dan memudahkan wisatawan dalam "
              "menjelajah destinasi populer dengan lebih praktis.",
              style: TextStyle(fontSize: 15, height: 1.5),
              textAlign: TextAlign.justify,
            ),

            // ✅ Bagian bawah agar teks tidak hilang
            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Versi 1.0.0\nDikembangkan oleh Provinsi Sumatera Utara",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Pengembang: Muhammad Ritonga",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[700], fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: const AppFooter(activeIndex: 2),
    );
  }
}
