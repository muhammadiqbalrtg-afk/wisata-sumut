import 'package:flutter/material.dart';
import '../main.dart'; // supaya bisa navigasi balik ke HomePage

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton; // 🔹 Tambahan parameter opsional

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = false, // default: false (menu drawer)
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: showBackButton
          // 🔹 Jika showBackButton = true, tampilkan tombol kembali
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const MyApp()),
                );
              },
            )
          // 🔹 Jika false, tampilkan tombol menu seperti biasa
          : Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Colors.white,
      actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
        IconButton(onPressed: () {}, icon: const Icon(Icons.person_2)),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}