import 'package:flutter/material.dart';

class BaiTap4Page extends StatelessWidget {
  const BaiTap4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xung quanh vị trí hiện tại'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          PlaceItem(
            imageUrl:
                'https://images.unsplash.com/photo-1566073771259-6a8506099945',
            name: 'Anhill Boutique',
            rating: 9.5,
            location: 'Huế · Cách bạn 0.6km',
            price: 'US\$109',
          ),
          PlaceItem(
            imageUrl:
                'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b',
            name: 'An Nam Hue Boutique',
            rating: 9.2,
            location: 'Cựu Chính · Cách bạn 0.9km',
            price: 'US\$20',
          ),
          PlaceItem(
            imageUrl:
                'https://images.unsplash.com/photo-1505691938895-1758d7feb511',
            name: 'Huế Jade Hill Villa',
            rating: 8.0,
            location: 'Cựu Chính · Cách bạn 1.3km',
            price: 'US\$285',
          ),
        ],
      ),
    );
  }
}

class PlaceItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double rating;
  final String location;
  final String price;

  const PlaceItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.rating,
    required this.location,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        rating.toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    location,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.favorite_border),
          ],
        ),
      ),
    );
  }
}
