import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';

class SipisoPage extends StatefulWidget {
  const SipisoPage({super.key});

  @override
  State<SipisoPage> createState() => _SipisoPageState();
}

class _SipisoPageState extends State<SipisoPage> {
  bool isFavorite = false;

  // Buka Google Maps
  Future<void> _openMaps() async {
    const url =
        'https://www.google.com/maps?q=Air+Terjun+Sipiso-piso,+Sumatera+Utara';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak dapat membuka peta';
    }
  }

  // Share sederhana
  void _shareContent() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Bagikan"),
            content: const Text(
              "Kamu bisa bagikan link Air Terjun Sipiso-piso ke teman-temanmu:\n\nhttps://id.wikipedia.org/wiki/Air_Terjun_Sipiso-Piso",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup"),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Air Terjun Sipiso-piso",
        showBackButton: true,
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Image(
              image: NetworkImage(
                "https://upload.wikimedia.org/wikipedia/commons/thumb/f/f8/AIR_TERJUN_SIPISO-PISO_%28SUMUT%29.jpg/640px-AIR_TERJUN_SIPISO-PISO_%28SUMUT%29.jpg",
              ),
              fit: BoxFit.cover,
            ),

            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Air Terjun Sipiso-Piso memiliki ketinggian sekitar 120 meter. "
                "Lokasinya berada di dekat Danau Toba, dan merupakan salah satu air terjun tertinggi serta paling indah di Indonesia.",
                style: TextStyle(fontSize: 16),
              ),
            ),

            // 🔹 Tombol Aksi
            Padding(
              padding: const EdgeInsets.only(top: 8.0, left: 12.0, right: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ✅ Tombol Favorit
                  TextButton(
                    onPressed: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isFavorite
                                ? 'Ditambahkan ke Favorit ❤'
                                : 'Dihapus dari Favorit 💔',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Icon(
                            isFavorite
                                ? CupertinoIcons.heart_fill
                                : CupertinoIcons.heart,
                            color: isFavorite ? Colors.red : null,
                          ),
                          const Text('Favorit'),
                        ],
                      ),
                    ),
                  ),

                  // ✅ Tombol Lokasi
                  TextButton(
                    onPressed: _openMaps,
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [Icon(CupertinoIcons.pin), Text('Lokasi')],
                      ),
                    ),
                  ),

                  // ✅ Tombol Share
                  TextButton(
                    onPressed: _shareContent,
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Icon(CupertinoIcons.paperplane),
                          Text('Share'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ✅ Footer
      bottomNavigationBar: const AppFooter(activeIndex: 0),
    );
  }
}
