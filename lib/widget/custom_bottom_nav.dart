import 'package:devtest/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomNav extends StatefulWidget {
  final List<Widget> pages;
  final int initialIndex;

  const CustomBottomNav({
    super.key,
    required this.pages,
    this.initialIndex = 0,
  });

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.green,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
        unselectedLabelStyle: TextStyle(fontSize: 11),
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/images/NavIconHome.png",
              width: 24,
              height: 24,
            ),
            activeIcon: Image.asset(
              "assets/images/NavIconHomeGreen.png",
              width: 24,
              height: 24,
            ),
            label: 'HOME',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/images/NavIconMall.png",
              width: 24,
              height: 24,
            ),
            activeIcon: Image.asset(
              "assets/images/NavIconMallGreen.png",
              width: 24,
              height: 24,
            ),
            label: 'MALL',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/images/NavIconDiscover.png",
              width: 24,
              height: 24,
            ),
            activeIcon: Image.asset(
              "assets/images/NavIconDiscover.png",
              width: 24,
              height: 24,
            ),
            label: 'DISCOVER',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/images/NavIconInbox.png",
              width: 24,
              height: 24,
            ),
            activeIcon: Image.asset(
              "assets/images/NavIconInbox.png",
              width: 24,
              height: 24,
            ),
            label: 'INBOX',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/images/NavIconAccount.png",
              width: 24,
              height: 24,
            ),
            activeIcon: Image.asset(
              "assets/images/NavIconInbox.png",
              width: 24,
              height: 24,
            ),
            label: 'ACCOUNT',
          ),
        ],
      ),
    );
  }
}
