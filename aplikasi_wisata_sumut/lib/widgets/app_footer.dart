import 'package:flutter/material.dart';
import '../main.dart';
import '../pages/danau_toba_page.dart';
import '../pages/maimun_page.dart';
import '../pages/info_page.dart';

class AppFooter extends StatelessWidget {
  final int activeIndex;

  const AppFooter({super.key, required this.activeIndex});

  void _navigate(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DanauTobaPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MaimunPage()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const InfoPage()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: activeIndex,
      selectedItemColor: Colors.indigo,
      unselectedItemColor: Colors.grey,
      onTap: (index) => _navigate(context, index),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
        BottomNavigationBarItem(icon: Icon(Icons.place), label: "Danau Toba"),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance),
          label: "Istana Maimun",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: "Info"),
      ],
    );
  }
}
