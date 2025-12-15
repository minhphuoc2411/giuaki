import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Welcome Page',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// -------- TEXT "WELCOME, CHARLIE" ----------
              const Text(
                "Welcome,",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Charlie",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),

              /// -------- THANH SEARCH ----------
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: Colors.black54),
                    hintText: "Search",
                    hintStyle: TextStyle(color: Colors.black45),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              /// -------- TITLE "Saved Places" ----------
              const Text(
                "Saved Places",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 20),

              /// -------- GRID ẢNH ----------
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1,
                  children: [
                    _buildPlaceCard('https://images.unsplash.com/photo-1518837695005-2083093ee35b?w=400'),
                    _buildPlaceCard('https://images.unsplash.com/photo-1513584684374-8bab748fbf90?w=400'),
                    _buildPlaceCard('https://images.unsplash.com/photo-1493246507139-91e8fad9978e?w=400'),
                    _buildPlaceCard('https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=400'),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// ---------- HÀM TẠO ẢNH ----------
  Widget _buildPlaceCard(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey.shade200,
            child: const Icon(Icons.image, size: 40, color: Colors.grey),
          );
        },
      ),
    );
  }
}