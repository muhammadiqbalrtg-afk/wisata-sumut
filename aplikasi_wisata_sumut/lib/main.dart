import 'package:flutter/material.dart';
import 'pages/danau_toba_page.dart';
import 'pages/bukit_lawang_page.dart';
import 'pages/maimun_page.dart';
import 'pages/sibayak_page.dart';
import 'pages/sipiso_page.dart';





void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Destinasi Wisata Sumut',
      theme: ThemeData(
        fontFamily: 'Nunito',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // === APP BAR ===
      appBar: AppBar(
        title: const Text(
          'Destinasi Wisata Sumatera Utara',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),

      // === SIDEBAR / DRAWER ===
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration:
                  BoxDecoration(color: Theme.of(context).colorScheme.primary),
              child: const Center(
                child: Text(
                  'Menu Wisata Sumut',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            _drawerItem(context, Icons.water, 'Danau Toba', const DanauTobaPage()),
            _drawerItem(context, Icons.landscape, 'Gunung Sibayak', const SibayakPage()),
            _drawerItem(context, Icons.account_balance, 'Istana Maimun', const MaimunPage()),
            _drawerItem(context, Icons.terrain, 'Bukit Lawang', const BukitLawangPage()),
            _drawerItem(context, Icons.waterfall_chart, 'Air Terjun Sipiso-piso', const SipisoPage()),
          ],
        ),
      ),

      // === BODY ===
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // --- TITLE DI TENGAH ---
            const Center(
              child: Text(
                'Selamat Datang',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Temukan keindahan wisata alam dan budaya di Sumatera Utara melalui aplikasi ini. Jelajahi destinasi populer seperti Danau Toba, Bukit Lawang, Gunung Sibayak, Air Terjun Sipiso-piso, dan Istana Maimun dengan informasi menarik dan foto terbaik.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20),

            // --- CARD DESTINASI WISATA ---
            wisataCard(
              context,
              'Danau Toba',
              'Parapat, Sumatera Utara',
              'https://upload.wikimedia.org/wikipedia/commons/thumb/b/bb/PEMANDANGAN_DANAU_TOBA_DARI_AJIBATA.jpg/640px-PEMANDANGAN_DANAU_TOBA_DARI_AJIBATA.jpg',
              const DanauTobaPage(),
            ),
            wisataCard(
              context,
              'Istana Maimun',
              'Medan, Sumatera Utara',
              'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cb/Balairung_Istana_Maimun_MIrza_Baihaqie.jpg/640px-Balairung_Istana_Maimun_MIrza_Baihaqie.jpg',
              const MaimunPage(),
            ),
            wisataCard(
              context,
              'Gunung Sibayak',
              'Kabupaten Karo, Sumatera Utara',
              'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2b/Sibayak_mountain.jpg/640px-Sibayak_mountain.jpg',
              const SibayakPage(),
            ),
            wisataCard(
              context,
              'Air Terjun Sipiso-piso',
              'Kabupaten Karo, Sumatera Utara',
              'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f8/AIR_TERJUN_SIPISO-PISO_%28SUMUT%29.jpg/640px-AIR_TERJUN_SIPISO-PISO_%28SUMUT%29.jpg',
              const SipisoPage(),
            ),
            wisataCard(
              context,
              'Bukit Lawang',
              'Kabupaten Langkat, Sumatera Utara',
              'https://upload.wikimedia.org/wikipedia/commons/thumb/8/86/Indonesia_-_Bukit_Lawang_%2826552969755%29.jpg/640px-Indonesia_-_Bukit_Lawang_%2826552969755%29.jpg',
              const BukitLawangPage(),
            ),
          ],
        ),
      ),
    );
  }

  // === ITEM UNTUK DRAWER ===
  Widget _drawerItem(BuildContext context, IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: Colors.indigo),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }

  // === CARD UNTUK TIAP WISATA ===
  Widget wisataCard(
    BuildContext context,
    String nama,
    String lokasi,
    String imageUrl,
    Widget page,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  height: 180,
                  color: Colors.grey[200],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  lokasi,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => page),
                      );
                    },
                    child: const Text('Lihat Detail'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}