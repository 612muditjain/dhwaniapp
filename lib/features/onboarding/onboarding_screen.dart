import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/storage_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      'title': 'Find clarity, connection\n& calm — step by step',
      'subtitle': 'Walk your path with\nconfidence and care.',
      'icon': 'connect_without_contact',
    },
    {
      'title': 'Walk your path with\nconfidence and care',
      'subtitle': 'Your journey to emotional\nwellness begins here',
      'icon': 'self_improvement',
    },
    {
      'title': 'A safe space for everyone\nto talk, heal and grow',
      'subtitle': 'Guidance for love,\nhealing, and self-growth',
      'icon': 'volunteer_activism',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF91E88), Color(0xFFFFCC00)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip Button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  child: TextButton(
                    onPressed: () async {
                      await StorageService.setOnboardingSeen();
                      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                    child: const Text('Skip', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              ),
              // Slides
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _onboardingData.length,
                  itemBuilder: (context, index) {
                    return _buildPageContent(index);
                  },
                ),
              ),
              // Animated Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _onboardingData.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: _currentPage == index ? 35 : 10,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.white : Colors.white38,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 48),
              // Navigation Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: GestureDetector(
                  onTap: () async {
                    if (_currentPage < _onboardingData.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      await StorageService.setOnboardingSeen();
                      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.login);
                    }
                  },
                  child: Container(
                    height: 64,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha:0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _currentPage == _onboardingData.length - 1 ? 'Begin Your Journey' : 'Next Step',
                          style: const TextStyle(
                            color: Color(0xFFF91E88),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.arrow_circle_right_outlined, color: Color(0xFFF91E88), size: 28),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageContent(int index) {
    final data = _onboardingData[index];
    IconData slideIcon;
    switch (data['icon']) {
      case 'connect_without_contact': slideIcon = Icons.connect_without_contact; break;
      case 'self_improvement': slideIcon = Icons.self_improvement; break;
      default: slideIcon = Icons.volunteer_activism;
    }

    return Column(
      children: [
        const SizedBox(height: 20),
        // Mini Logo Header
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.favorite_outline, color: Colors.white, size: 24),
            SizedBox(width: 8),
            Text('Buddlly', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 50),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            data['title']!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Text(
            data['subtitle']!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
          ),
        ),
        const Spacer(),
        // Visual Illustration
        Container(
          height: 250,
          width: 250,
          decoration: BoxDecoration(color: Colors.white.withValues(alpha:0.1), shape: BoxShape.circle),
          child: Icon(slideIcon, size: 160, color: Colors.white70),
        ),
        const Spacer(),
      ],
    );
  }
}
