import 'package:flutter/material.dart';

class SessionSummaryScreen extends StatelessWidget {
  const SessionSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Session Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [
          TextButton(onPressed: () {}, child: const Text('Skip', style: TextStyle(color: Colors.grey, fontSize: 16))),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Image with Gradient Border
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 140,
                    height: 140,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [Color(0xFFF91E88), Color(0xFFFFCC00)]),
                    ),
                  ),
                  Container(
                    width: 132,
                    height: 132,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                  ),
                  const CircleAvatar(radius: 64, backgroundImage: NetworkImage('https://i.pravatar.cc/300?img=12')),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'How was your session with Dr.\nAbhishek Sharma',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) => const Icon(Icons.star, color: Color(0xFFFFCC00), size: 40)),
            ),
            const SizedBox(height: 12),
            const Text('Tap to rate your experience', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 48),
            const Divider(color: Color(0xFFF1F1F1)),
            const SizedBox(height: 32),
            const Text('SHOW APPRECIATION', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            const Text(
              'Tips are a thoughtful way to say thankyou\nfor the support.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black87, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 32),
            // Tip Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTipBox('₹20', true),
                _buildTipBox('₹40', false),
                _buildTipBox('₹40', false),
                _buildOtherBox(),
              ],
            ),
            const SizedBox(height: 48),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.account_balance_wallet, color: Color(0xFFF91E88), size: 24),
                SizedBox(width: 12),
                Text('Wallet Balance: ', style: TextStyle(color: Colors.black54, fontSize: 14)),
                Text('₹49.76', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 32),
            // Give Tip Button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('Give 20 Tip', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 24)),
                SizedBox(width: 8),
                Icon(Icons.chat_bubble_outline, color: Color(0xFFF91E88), size: 24),
              ],
            ),
            const SizedBox(height: 48),
            const Text(
              'Funds Will Be Deducted From Your\nWallet Balance Automatically',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 24),
            const Text('May Be Later', style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildTipBox(String amount, bool isSelected) {
    return Container(
      width: 70,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFFF0F9) : const Color(0xFFDED0D7),
        borderRadius: BorderRadius.circular(20),
        border: isSelected ? Border.all(color: const Color(0xFFF91E88), width: 1) : null,
      ),
      child: Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _buildOtherBox() {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(color: const Color(0xFFDED0D7), borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.edit_note, color: Colors.white, size: 24),
          Text('Other', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
