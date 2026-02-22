import 'package:flutter/material.dart';
import '../widgets/buddlly_bottom_nav.dart';
import 'home/home_screen.dart';
import 'experts/experts_list_screen.dart';
import 'chat/chat_screen.dart';
import 'wallet/wallet_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ExpertsListScreen(),
    const ChatScreen(), 
    const Center(child: Text('Date Screen')),
    const WalletScreen(), 
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Using WillPopScope to prevent back button from exiting top-level tabs
    return WillPopScope(
      onWillPop: () async => false, 
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: BuddllyBottomNav(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
        ),
      ),
    );
  }
}
