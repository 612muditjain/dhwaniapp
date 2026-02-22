import 'package:flutter/material.dart';


class ExpertProfileScreen extends StatelessWidget {
  const ExpertProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? expert = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    
    final String name = expert?['name'] ?? 'Expert Profile';
    final String image = expert?['profile_image'] ?? 'https://i.pravatar.cc/300?img=12';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20), onPressed: () => Navigator.pop(context)),
        title: const Text("Expert's Profile"),
        actions: [
          IconButton(
            icon: Row(
              children: const [
                Icon(Icons.account_balance_wallet, size: 18, color: Colors.black),
                SizedBox(width: 4),
                Text('₹34', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
                Icon(Icons.add_circle_outline, size: 14, color: Colors.black),
              ],
            ),
            onPressed: () {},
          ),
          IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Image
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
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                  CircleAvatar(
                    radius: 64,
                    backgroundImage: NetworkImage(image),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(width: 6),
                const Icon(Icons.verified, color: Colors.green, size: 20),
              ],
            ),
            const Text('SENIOR RELATIONSHIP SPECIALIST', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w600)),
            const SizedBox(height: 24),
            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatBox('12+', 'YEARS'),
                _buildStatBox('205', 'SESSIONS'),
                _buildStatBox('4.9+', 'RATING', isRating: true),
              ],
            ),
            const SizedBox(height: 32),
            // About Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFDED0D7),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('About $name', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                  const Divider(height: 24, color: Colors.grey),
                  const Text(
                    'I specialize in helping couples navigate complex emotional landscapes. My approach is rooted in empathy and evidence-based practices to help you find clarity and connection.\n\nWhether you’re dealing with communication breakdown or significant life changes, I provide a safe space to heal.',
                    style: TextStyle(color: Colors.black87, fontSize: 14, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('EXPERTISE', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildExpertiseChip('Anxiety'),
                _buildExpertiseChip('Couples Therapy'),
                _buildExpertiseChip('Depression'),
                _buildExpertiseChip('Trauma'),
                _buildExpertiseChip('Self Esteem'),
                _buildExpertiseChip('Grief'),
              ],
            ),
            const SizedBox(height: 32),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('CONNECT', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            _buildConnectOption(Icons.chat_bubble, 'Chat', 'Replies in 5 mins.', '₹2.50', '/min', color: const Color(0xFFD59F59)),
            _buildConnectOption(Icons.headset, 'Audio Call', 'Available', '₹3.50', '/min', color: const Color(0xFFC465A7), isAvailable: true),
            _buildConnectOption(Icons.videocam, 'Video Session', 'Most Popular', '₹5.00', '/min', color: const Color(0xFF4CB36F)),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String value, String label, {bool isRating = false}) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF8E6B7E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              if (isRating) ...[
                const SizedBox(width: 4),
                const Icon(Icons.star, color: Color(0xFFFFCC00), size: 18),
              ]
            ],
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Color(0xFFD9C2D0), fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildExpertiseChip(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF91E88), Color(0xFFFFCC00)]),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildConnectOption(IconData icon, String title, String subtitle, String price, String unit, {required Color color, bool isAvailable = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF8E6B7E),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withValues(alpha:0.3), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (isAvailable) ...[
                      Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                      const SizedBox(width: 4),
                    ],
                    Text(subtitle, style: TextStyle(color: isAvailable ? Colors.green : const Color(0xFFD9C2D0), fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              Text(unit, style: const TextStyle(color: Color(0xFFD9C2D0), fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

}
