import 'package:flutter/material.dart';

class BaiTap1Page extends StatelessWidget {
  const BaiTap1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập 1'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4,
            width: double.infinity,
            child: Image.network(
              'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Hoang mạc Sahara',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Phía bắc Châu Phi',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.red),
                    SizedBox(width: 4),
                    Text('41'),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _ActionItem(icon: Icons.call, label: 'CALL'),
                _ActionItem(icon: Icons.near_me, label: 'ROUTE'),
                _ActionItem(icon: Icons.share, label: 'SHARE'),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Trong suốt kỷ nguyên băng hà, vùng Sahara đã từng ăm ướt hơn ngày nay rất nhiều. Và cũng đã từng có rất nhiều loài động, thực vật sinh sông nơi đây. Tuy nhiên ngày nay,ngoai trử vùng thung lùng sông Nin là có thế trồng được nhiều rau và một số ít nơi khác như vùng cao nguyên phía Bắc, gần Địa Trung Hải là có thế trồng cây oliu còn phăn lớn vùng này không thế canh tác được.',
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.blue,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
