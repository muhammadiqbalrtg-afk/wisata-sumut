import 'package:flutter/material.dart';
import '../pages/danau_toba_page.dart';
import '../pages/sipiso_page.dart';
import '../pages/bukit_lawang_page.dart';
import '../pages/sibayak_page.dart';
import '../pages/maimun_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Text(
              'Destinasi Wisata Sumut',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(
            title: const Text("Danau Toba"),
            onTap: () => _navigate(context, const DanauTobaPage()),
          ),
          ListTile(
            title: const Text("Air Terjun Sipiso-Piso"),
            onTap: () => _navigate(context, const SipisoPage()),
          ),
          ListTile(
            title: const Text("Bukit Lawang"),
            onTap: () => _navigate(context, const BukitLawangPage()),
          ),
          ListTile(
            title: const Text("Gunung Sibayak"),
            onTap: () => _navigate(context, const SibayakPage()),
          ),
          ListTile(
            title: const Text("Istana Maimun"),
            onTap: () => _navigate(context, const MaimunPage()),
          ),
        ],
      ),
    );
  }

  void _navigate(BuildContext context, Widget page) {
    Navigator.pop(context); // tutup drawer
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }
}
