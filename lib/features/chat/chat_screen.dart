import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const CircleAvatar(radius: 18, backgroundImage: NetworkImage('https://i.pravatar.cc/100?img=12')),
            const SizedBox(width: 12),
            const Text('RELATIONSHIP EXPERT', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call, color: Color(0xFFF91E88)),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.call),
          ),
          IconButton(icon: const Icon(Icons.settings, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(color: const Color(0xFFF9675F), borderRadius: BorderRadius.circular(20)),
              child: const Text('Today , 10:24 pm', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildExpertMessage('I hear how difficult this transition has been for you. Remember, it’s okay to feel overwhelmed right now.', '10:25 AM'),
                _buildUserMessage('Thank you. It just feels like I\'m stuck in the same cycle every day and don\'t know where to start. Thank you. It just feels like I\'m stuck in the same cycle every day and don\'t know where to start.', '10:27 AM'),
                _buildExpertMessage('Breaking that cycle starts with one small, compassionate step toward yourself. What\'s one thing you did for yourself today?', '10:28 AM'),
                const SizedBox(height: 16),
                Row(
                  children: const [
                    Text('... ', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 24)),
                    Text('Dr. Ashutosh is typing...', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          // Input Bar
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildExpertMessage(String text, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(radius: 20, backgroundImage: NetworkImage('https://i.pravatar.cc/100?img=12')),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFF91E88), width: 1),
                  ),
                  child: Text(text, style: const TextStyle(fontSize: 14, height: 1.4)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(padding: const EdgeInsets.only(left: 52), child: Text(time, style: const TextStyle(color: Colors.grey, fontSize: 11))),
        ],
      ),
    );
  }

  Widget _buildUserMessage(String text, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFDED0D7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(text, style: const TextStyle(fontSize: 14, height: 1.4)),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(time, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              const SizedBox(width: 4),
              const Text('• Read', style: TextStyle(color: Colors.grey, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: const Color(0xFFFFF0F9), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.add, color: Color(0xFFF91E88), size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), border: Border.all(color: const Color(0xFFF91E88), width: 1)),
              child: Row(
                children: const [
                  Expanded(child: TextField(decoration: InputDecoration(hintText: 'Share your thoughts....', border: InputBorder.none, hintStyle: TextStyle(color: Colors.grey)))),
                  Icon(Icons.mic, color: Color(0xFFF91E88)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFF91E88), Color(0xFFFFCC00)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.send, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
