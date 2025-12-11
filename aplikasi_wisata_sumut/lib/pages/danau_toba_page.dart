import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // -> Tambahkan import ini
import '../widgets/custom_app_bar.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';


class DanauTobaPage extends StatefulWidget {
  const DanauTobaPage({super.key});

  @override
  State<DanauTobaPage> createState() => _DanauTobaPageState();
}

class _DanauTobaPageState extends State<DanauTobaPage> {
  bool isFavorite = false; // -> Status favorit

  // -> Fungsi buka lokasi di Google Maps
  Future<void> _openMaps() async {
    const url =
        'https://www.google.com/maps?q=Danau+Toba,+Sumatera+Utara,+Indonesia';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak dapat membuka peta';
    }
  }

  // -> Fungsi share (menggunakan dialog sederhana)
  void _shareContent() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Bagikan"),
        content: const Text(
            "Kamu bisa bagikan link Danau Toba ke teman-temanmu:\n\nhttps://id.wikipedia.org/wiki/Danau_Toba"),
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
      appBar: const CustomAppBar(title: "Danau Toba", showBackButton: true),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Image(
              image: NetworkImage(
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRk-oWgD1GwVm4x1hiPlqBTS6_hANGcP0F6Dg&s",
              ),
              fit: BoxFit.cover,
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Danau Toba adalah danau vulkanik terbesar di dunia yang terletak di Sumatera Utara. "
                "Dikelilingi pegunungan dan memiliki Pulau Samosir di tengahnya, Danau Toba menjadi ikon wisata utama Sumut.",
                style: TextStyle(fontSize: 16),
              ),
            ),
            // 🔹 Button Section
            Padding(
              padding: const EdgeInsets.only(top: 8.0, left: 12.0, right: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // -> Tombol Favorit
                  TextButton(
                    onPressed: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isFavorite
                              ? 'Ditambahkan ke Favorit ❤'
                              : 'Dihapus dari Favorit 💔'),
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

                  // -> Tombol Lokasi
                  TextButton(
                    onPressed: _openMaps,
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Icon(CupertinoIcons.pin),
                          Text('Lokasi'),
                        ],
                      ),
                    ),
                  ),

                  //->Tombol Share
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
    bottomNavigationBar: const AppFooter(activeIndex: 0),
    );
  }
}