import 'package:flutter/material.dart';
import '../../core/services/api_service.dart';
import '../../core/routes/app_routes.dart';

class InterestSelectionScreen extends StatefulWidget {
  const InterestSelectionScreen({super.key});

  @override
  State<InterestSelectionScreen> createState() => _InterestSelectionScreenState();
}

class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
  final ApiService _apiService = ApiService();
  List<dynamic> _categories = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    try {
      final response = await _apiService.getCategoryList();
      if (response['status'] == 1) {
        setState(() {
          _categories = (response['data'] as List).map((cat) {
            return {...cat, 'selected': false};
          }).toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = response['message'] ?? 'Failed to load categories';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(backgroundImage: NetworkImage('https://i.pravatar.cc/100')),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Good Evening', style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text('Back to Wellness', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: CircleAvatar(
              backgroundColor: const Color(0xFF8E6B7E),
              child: Stack(
                children: [
                  const Icon(Icons.notifications_none, color: Colors.white),
                  Positioned(right: 0, top: 0, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle))),
                ],
              ),
            ),
            onPressed: () {},
          ),
          IconButton(icon: const CircleAvatar(backgroundColor: Color(0xFF8E6B7E), child: Icon(Icons.search, color: Colors.white)), onPressed: () {}),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFFF91E88)))
          : _errorMessage != null
              ? Center(child: Text(_errorMessage!))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('What brings you here today?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Please select all that resonate with you', style: TextStyle(fontSize: 14, color: Colors.black54)),
                      const SizedBox(height: 24),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.25,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          final item = _categories[index];
                          bool isSelected = item['selected'] ?? false;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _categories[index]['selected'] = !isSelected;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.white : const Color(0xFFDBCCD4),
                                borderRadius: BorderRadius.circular(16),
                                border: isSelected ? Border.all(color: const Color(0xFFFFDA04), width: 2) : null,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: isSelected ? Colors.white : const Color(0xFFEBC7D4).withValues(alpha:0.3),
                                      borderRadius: BorderRadius.circular(12),
                                      gradient: isSelected ? const LinearGradient(colors: [Color(0xFFF91E88), Color(0xFFFFCC00)]) : null,
                                    ),
                                    child: Icon(
                                      _getIconForCategory(item['categoryName']),
                                      color: isSelected ? Colors.white : const Color(0xFFED1A8F),
                                      size: 28,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4),
                                    child: Text(
                                      item['categoryName'] ?? 'Category',
                                      textAlign: TextAlign.center,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.main),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFF91E88), Color(0xFFFFCC00)]),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Container(
                            height: 56,
                            alignment: Alignment.center,
                            child: const Text('Continue', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
    );
  }

  IconData _getIconForCategory(String? name) {
    if (name == null) return Icons.favorite;
    final n = name.toLowerCase();
    if (n.contains('pet')) return Icons.pets;
    if (n.contains('marriage') || n.contains('couple')) return Icons.people;
    if (n.contains('spiritual')) return Icons.auto_awesome;
    if (n.contains('career')) return Icons.trending_up;
    if (n.contains('tarot')) return Icons.view_carousel;
    if (n.contains('numerology')) return Icons.filter_6;
    if (n.contains('love')) return Icons.favorite;
    if (n.contains('dating')) return Icons.people_outline;
    return Icons.favorite;
  }
}
