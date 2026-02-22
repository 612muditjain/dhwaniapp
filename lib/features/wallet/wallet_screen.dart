import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20), onPressed: () => Navigator.pop(context)),
        title: const Text('Wallet', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,      
        actions: [
          IconButton(icon: const Icon(Icons.ios_share, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text('AVAILABLE BALANCE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1)),
            const Text('₹49.76', style: TextStyle(color: Color(0xFFF91E88), fontSize: 36, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            // Warning Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFFFF0F9), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF91E88).withValues(alpha:0.1))),
              child: Row(
                children: const [
                  CircleAvatar(radius: 18, backgroundColor: Color(0xFFF9675F), child: Icon(Icons.error_outline, color: Colors.white, size: 24)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Low balance. Add funds to avoid session interruption.',
                      style: TextStyle(color: Color(0xFFF9675F), fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Buttons Row
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 54,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFF91E88), Color(0xFFFFCC00)]),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('Add Money', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(width: 8),
                        Icon(Icons.add_circle_outline, color: Colors.white, size: 20),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: 54,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(27), border: Border.all(color: const Color(0xFFF91E88), width: 1.5)),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('Withdraw', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(width: 8),
                        Icon(Icons.account_balance_wallet_outlined, color: Color(0xFFF91E88), size: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Payment Methods
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: const Color(0xFF8E6B7E), borderRadius: BorderRadius.circular(24)),
              child: Column(
                children: [
                  const Text('PAYMENT METHODS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildPaymentItem(Icons.account_balance, 'UPI'),
                      _buildPaymentItem(Icons.credit_card, 'CARDS'),
                      _buildPaymentItem(Icons.language, 'NET BANKING'),
                      _buildPaymentItem(Icons.more_horiz, 'OTHERS'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Session History', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Text('Filter ', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 16)),
                    Icon(Icons.tune, color: Color(0xFFF91E88), size: 20),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            // History List
            Column(
              children: List.generate(6, (index) => _buildHistoryCard()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentItem(IconData icon, String label) {
    return Column(
      children: [
        Container(width: 60, height: 60, decoration: BoxDecoration(color: Colors.white.withValues(alpha:0.15), borderRadius: BorderRadius.circular(20)), child: Icon(icon, color: Colors.white70, size: 28)),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildHistoryCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFFFF0F9), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: const Icon(Icons.chat_bubble, color: Color(0xFFF91E88), size: 24)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Relationship Coaching', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('Dr. Radhika | Oct 24, 2023', style: TextStyle(color: Colors.black54, fontSize: 11)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('-₹250.00', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: const Color(0xFF4CB36F).withValues(alpha:0.2), borderRadius: BorderRadius.circular(8)), child: const Text('Completed', style: TextStyle(color: Color(0xFF4CB36F), fontWeight: FontWeight.bold, fontSize: 9))),
            ],
          ),
        ],
      ),
    );
  }
}
