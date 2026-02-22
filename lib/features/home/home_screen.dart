import 'package:flutter/material.dart';
import '../../core/services/api_service.dart';
import '../../core/routes/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List<dynamic> _categories = [];
  List<dynamic> _experts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final categoryRes = await _apiService.getCategoryList();
      final expertRes = await _apiService.getExpertList();

      setState(() {
        if (categoryRes['status'] == 1) _categories = categoryRes['data'];
        if (expertRes['status'] == 1) _experts = expertRes['data'];
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: Color(0xFFF91E88))));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(icon: const Icon(Icons.menu, color: Colors.black), onPressed: () => Navigator.pushNamed(context, AppRoutes.profile)),
        title: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.favorite_outline, color: Color(0xFFF91E88)),
              SizedBox(width: 4),
              Text('Buddlly', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 24)),
            ],
          ),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: Colors.black), onPressed: () {}),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        color: const Color(0xFFF91E88),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Talk Now Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF91E88), Color(0xFFFFCC00)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.volume_up, color: Color(0xFFF91E88)),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha:0.3), borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            children: const [
                              Icon(Icons.check_circle, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text('AVAILABLE NOW', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text('Talk Now', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Connect with an empathetic listener in less than 2 minutes', style: TextStyle(color: Colors.white, fontSize: 14)),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFFF91E88),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text('Check You Email', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(width: 8),
                          Icon(Icons.forward_to_inbox, size: 18),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Two Action Cards
              Row(
                children: [
                  Expanded(child: _buildActionCard('Book A Session', 'Enhanced memory', const Color(0xFFF4F8FF), Icons.calendar_month, color: const Color(0xFF4C8CFF))),
                  const SizedBox(width: 16),
                  Expanded(child: _buildActionCard('Book A Session', 'Find your guide', const Color(0xFFFFF1F1), Icons.people, color: const Color(0xFFFF4C4C))),
                ],
              ),
              const SizedBox(height: 32),
              _buildSectionHeader('Explore categories'),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _categories.map((cat) => _buildCategoryChip(cat['categoryName'], Icons.favorite, cat['_id'])).toList(),
                ),
              ),
              const SizedBox(height: 32),
              _buildSectionHeader('Find your counsellor'),
              const SizedBox(height: 16),
              SizedBox(
                height: 220,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _experts.length,
                  itemBuilder: (context, index) {
                    final expert = _experts[index];
                    return _buildCounsellorCard(
                      expert['name'] ?? 'Expert',
                      'RELATIONSHIP COUNSELLOR',
                      expert['profile_image'] ?? 'https://i.pravatar.cc/300',
                      expert,
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
              // Promotional Banner (Brownish)
              _buildPromoBanner(
                'Astrology personalized\nto the exact time &\nplace you were born',
                'Get marriage counselling today',
                const Color(0xFF331D12),
                'https://images.unsplash.com/photo-1514894780037-d20288abc485?q=80&w=2000&auto=format&fit=crop',
              ),
              const SizedBox(height: 32),
              _buildSectionHeader('Spiritual Counselling'),
              const SizedBox(height: 16),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildImageCard('Tarot Reading', 'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?q=80&w=2000&auto=format&fit=crop'),
                    _buildImageCard('Dating Advice', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=500&auto=format&fit=crop'),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Sub-Promotional Banner (Pinkish)
              _buildPromoBanner(
                'Astrology personalized to the\nexact time & place you were\nborn',
                'Find marriage consultant today',
                const Color(0xFFED1A8F),
                'https://images.unsplash.com/photo-1590484803511-7389ea5c1975?q=80&w=2000&auto=format&fit=crop',
                hasDots: true,
              ),
              const SizedBox(height: 32),
              _buildSectionHeader('Career Advice'),
              const SizedBox(height: 16),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildImageCard('Tarot Reading', 'https://images.unsplash.com/photo-1507537243993-c06ae69e9ade?q=80&w=2000&auto=format&fit=crop'),
                    _buildImageCard('Life Coaching', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=2000&auto=format&fit=crop'),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Big Purple Verified Expert Banner
              _buildExpertBanner(),
              const SizedBox(height: 32),
              _buildSectionHeader('Numerology'),
              const SizedBox(height: 16),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildImageCard('Career Advice', 'https://images.unsplash.com/photo-1512486130939-2c4f79935e4f?q=80&w=2000&auto=format&fit=crop'),
                    _buildImageCard('Dating Advice', 'https://images.unsplash.com/photo-1516589174412-07612f3bc191?q=80&w=2000&auto=format&fit=crop'),
                  ],
                ),
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(String title, String subtitle, Color bgColor, IconData icon, {required Color color}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: Icon(icon, color: color, size: 20)),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        TextButton(onPressed: () {}, child: const Text('More +', style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold))),
      ],
    );
  }

  Widget _buildCategoryChip(String title, IconData icon, String id) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.expertsList, arguments: {'categoryId': id});
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(color: const Color(0xFFFFF0F9), borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFED1A8F), size: 18),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildCounsellorCard(String name, String title, String imgUrl, dynamic expert) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.expertProfile, arguments: expert),
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(image: NetworkImage(imgUrl), fit: BoxFit.cover),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha:0.08), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Stack(
          children: [
            Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha:0.8)]))),
            Positioned(
              bottom: 12, left: 12, right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
                      const Icon(Icons.check_circle, color: Colors.green, size: 14),
                    ],
                  ),
                  Text(title, style: const TextStyle(color: Colors.white70, fontSize: 9)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(String title, String imgUrl) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), image: DecorationImage(image: NetworkImage(imgUrl), fit: BoxFit.cover)),
      child: Stack(
        children: [
          Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha:0.6)]))),
          Positioned(bottom: 12, left: 12, child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
        ],
      ),
    );
  }

  Widget _buildPromoBanner(String title, String subtitle, Color overlayColor, String imgUrl, {bool hasDots = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: overlayColor,
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(image: NetworkImage(imgUrl), fit: BoxFit.cover, opacity: 0.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, height: 1.2)),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 11)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, minimumSize: const Size(100, 36), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
            child: const Text('Book Now', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          if (hasDots) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(true), _buildDot(false), _buildDot(false), _buildDot(false),
              ],
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildDot(bool active) {
    return Container(margin: const EdgeInsets.symmetric(horizontal: 2), width: active ? 12 : 6, height: 6, decoration: BoxDecoration(color: active ? Colors.white : Colors.white54, borderRadius: BorderRadius.circular(3)));
  }

  Widget _buildExpertBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF2D1B2D), Color(0xFF1A0F1A)]),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          const Text('Talk to a verified expert\nwhen you’re ready.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text('100% Private • Judgment-Free • Always Here', style: TextStyle(color: Colors.white54, fontSize: 11)),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildExpertAction(Icons.chat_bubble, 'Chat', '₹1.80/min', const Color(0xFFD4AF37)),
              _buildExpertAction(Icons.mic, 'Audio Call', '₹2.50/min', const Color(0xFFED1A8F)),
              _buildExpertAction(Icons.videocam, 'Video Session', '₹5.50/min', const Color(0xFF4CB36F)),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCircleAvatar('https://i.pravatar.cc/100?img=11'),
              _buildCircleAvatar('https://i.pravatar.cc/100?img=12'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExpertAction(IconData icon, String label, String price, Color color) {
    return Column(
      children: [
        Container(width: 54, height: 54, decoration: BoxDecoration(color: Colors.white.withValues(alpha:0.1), borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: color, size: 24)),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
        Text(price, style: const TextStyle(color: Colors.white38, fontSize: 9)),
      ],
    );
  }

  Widget _buildCircleAvatar(String url) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(color: Color(0xFFED1A8F), shape: BoxShape.circle),
      child: CircleAvatar(radius: 20, backgroundImage: NetworkImage(url)),
    );
  }
}
