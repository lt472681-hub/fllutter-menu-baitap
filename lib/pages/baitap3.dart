import 'package:flutter/material.dart';

class BaiTap3Page extends StatelessWidget {
  const BaiTap3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== HEADER =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Welcome,\nCharlie',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: const [
                    Icon(Icons.notifications_none),
                    SizedBox(width: 12),
                    Icon(Icons.star_border),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ===== SEARCH =====
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ===== TITLE =====
            const Text(
              'Saved Places',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // ===== GRID =====
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: const [
                  _PlaceCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
                  ),
                  _PlaceCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1526778548025-fa2f459cd5c1',
                  ),
                  _PlaceCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
                  ),
                  _PlaceCard(
                    imageUrl:
                        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  final String imageUrl;

  const _PlaceCard({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
      ),
    );
  }
}
