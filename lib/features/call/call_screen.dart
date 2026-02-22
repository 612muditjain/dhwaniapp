import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.sessionSummary),
            child: const Text('Skip', style: TextStyle(color: Colors.grey, fontSize: 16)),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text('12:45', style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold)),
          const Text('SESSION IN PROGRESS', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const Spacer(),
          // Expert Image
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 160,
                  height: 160,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [Color(0xFFF91E88), Color(0xFFFFCC00)]),
                  ),
                ),
                Container(
                  width: 152,
                  height: 152,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                ),
                const CircleAvatar(radius: 72, backgroundImage: NetworkImage('https://i.pravatar.cc/300?img=12')),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Dr. Abhishek Sharma', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('RELATIONSHIP EXPERT', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1)),
          const Spacer(flex: 2),
          const Text('100% Private Audio', style: TextStyle(color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 32),
          // Call Control Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: const Color(0xFFF91E88), width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCallAction(Icons.mic_off, 'MUTE', const Color(0xFFDED0D7)),
                _buildEndCallButton(context),
                _buildCallAction(Icons.volume_up, 'SPEAKER', const Color(0xFFDED0D7)),
              ],
            ),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildCallAction(IconData icon, String label, Color color) {
    return Column(
      children: [
        CircleAvatar(radius: 32, backgroundColor: color, child: Icon(icon, color: Colors.white, size: 28)),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
      ],
    );
  }

  Widget _buildEndCallButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.sessionSummary),
      child: const CircleAvatar(radius: 36, backgroundColor: Colors.red, child: Icon(Icons.call_end, color: Colors.white, size: 36)),
    );
  }
}
