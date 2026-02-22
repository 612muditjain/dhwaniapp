import 'package:flutter/material.dart';

class BuddllyBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;
  const BuddllyBottomNav({super.key, required this.currentIndex, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.withValues(alpha:0.2), width: 0.5)),
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFF91E88),
        unselectedItemColor: const Color(0xFF8E6B7E),
        showUnselectedLabels: true,
        currentIndex: currentIndex,
        onTap: onTap,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        items: [
          _buildNavItem(Icons.home_outlined, 'Home', 0),
          _buildNavItem(Icons.headset, 'Listener', 1),
          _buildNavItem(Icons.sensors, 'Live', 2),
          _buildNavItem(Icons.favorite_outline, 'Date', 3),
          _buildNavItem(Icons.coffee_outlined, 'QD', 4),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = currentIndex == index;
    return BottomNavigationBarItem(
      icon: Column(
        children: [
          Icon(icon),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 4,
              height: 4,
              decoration: const BoxDecoration(color: Color(0xFFF91E88), shape: BoxShape.circle),
            ),
        ],
      ),
      label: label,
    );
  }
}
