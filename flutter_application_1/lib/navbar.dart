import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyNavBar extends StatefulWidget {
  final int page;
  const MyNavBar(this.page, {super.key});

  @override
  State<MyNavBar> createState() => _MyNavBarState();
}

class _MyNavBarState extends State<MyNavBar> {
  void onTapNav(int index) {
    if (index == widget.page) return;

    if (index == 0) {
      Navigator.pushNamed(context, 'homepage');
    } else if (index == 1) {
      Navigator.pushNamed(context, '/menu');
    } else if (index == 2) {
      Navigator.pushNamed(context, '/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: widget.page,
      onTap: onTapNav,
      selectedItemColor: const Color.fromARGB(255, 220, 170, 40),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12),
      unselectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Menu'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
