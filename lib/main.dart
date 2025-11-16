import 'package:devtest/screens/account_screen.dart';
import 'package:devtest/screens/discover_screen.dart';
import 'package:devtest/screens/home_screen.dart';
import 'package:devtest/screens/inbox_screen.dart';
import 'package:devtest/screens/mall_screen.dart';
import 'package:devtest/widget/custom_bottom_nav.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CustomBottomNav(
        pages: [
          HomeScreen(),
          MallScreen(),
          DiscoverScreen(),
          InboxScreen(),
          AccountScreen(),
        ],
      ),
    );
  }
}
