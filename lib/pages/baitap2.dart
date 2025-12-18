import 'package:flutter/material.dart';

class BaiTap2Page extends StatelessWidget {
  const BaiTap2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> courses = [
      {
        'title': 'XML và ứng dụng - Nhóm 1',
        'code': '2025-2026.1.TIN4583.001',
        'sv': '58 học viên',
        'bg': Colors.blueGrey
      },
      {
        'title': 'Lập trình ứng dụng cho các t…',
        'code': '2025-2026.1.TIN4403.006',
        'sv': '55 học viên',
        'bg': Colors.orange
      },
      {
        'title': 'Lập trình ứng dụng cho các t…',
        'code': '2025-2026.1.TIN4403.005',
        'sv': '52 học viên',
        'bg': Colors.indigo
      },
      {
        'title': 'Lập trình ứng dụng cho các t…',
        'code': '2025-2026.1.TIN4403.004',
        'sv': '50 học viên',
        'bg': Colors.blue
      },
      {
        'title': 'Lập trình ứng dụng cho các t…',
        'code': '2025-2026.1.TIN4403.003',
        'sv': '52 học viên',
        'bg': Colors.grey
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập 2'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final item = courses[index];
          return _CourseCard(
            title: item['title'],
            code: item['code'],
            students: item['sv'],
            background: item['bg'],
          );
        },
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final String title;
  final String code;
  final String students;
  final Color background;

  const _CourseCard({
    required this.title,
    required this.code,
    required this.students,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      height: 140,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            code,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
          const Spacer(),
          Text(
            students,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
