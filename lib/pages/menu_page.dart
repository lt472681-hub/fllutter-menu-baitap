import 'package:flutter/material.dart';
import 'package:menu_baitap/pages/baitap1.dart';
import 'package:menu_baitap/pages/baitap2.dart';
import 'package:menu_baitap/pages/baitap3.dart';
import 'package:menu_baitap/pages/baitap4.dart';
import 'package:menu_baitap/pages/baitap5.dart';
import 'package:menu_baitap/pages/baitap6.dart';
import 'package:menu_baitap/pages/baitap7.dart';
import 'package:menu_baitap/pages/baitap8.dart';
import 'package:menu_baitap/pages/baitap9.dart';

class MenuPage extends StatelessWidget {
  MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor =
        isDark ? const Color(0xFF1A1A2E) : const Color(0xFFF5F7FA);
    final cardColor = isDark ? const Color(0xFF16213E) : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 40, 20, 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4A90E2), Color(0xFF00C6FF)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "MENU BÀI TẬP",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Trần Đình Long – 22T1020214",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _menuCard(
                  context,
                  title: "Bài tập 1",
                  subtitle: "Giao diện mô tả sa mạc",
                  icon: Icons.landscape,
                  color: Colors.orange,
                  cardColor: cardColor,
                  page: const BaiTap1Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 2",
                  subtitle: "Danh sách classroom",
                  icon: Icons.class_,
                  color: Colors.blue,
                  cardColor: cardColor,
                  page: const BaiTap2Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 3",
                  subtitle: "Ảnh du lịch",
                  icon: Icons.image,
                  color: Colors.green,
                  cardColor: cardColor,
                  page: const BaiTap3Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 4",
                  subtitle: "Địa điểm du lịch",
                  icon: Icons.location_on,
                  color: Colors.redAccent,
                  cardColor: cardColor,
                  page: const BaiTap4Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 5",
                  subtitle: "3 bài tập nhỏ",
                  icon: Icons.calculate,
                  color: Colors.purple,
                  cardColor: cardColor,
                  page: const BaiTap5Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 6",
                  subtitle: "Form đăng nhập / đăng ký",
                  icon: Icons.login,
                  color: Colors.teal,
                  cardColor: cardColor,
                  page: const BaiTap6Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 7",
                  subtitle: "Web sản phẩm có API",
                  icon: Icons.shopping_cart,
                  color: Colors.indigo,
                  cardColor: cardColor,
                  page: const BaiTap7Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 8",
                  subtitle: "Web báo – API bài viết",
                  icon: Icons.newspaper,
                  color: Colors.brown,
                  cardColor: cardColor,
                  page: const BaiTap8Page(),
                ),
                _menuCard(
                  context,
                  title: "Bài tập 9",
                  subtitle: "Login & Profile",
                  icon: Icons.person,
                  color: Colors.deepOrange,
                  cardColor: cardColor,
                  page: const BaiTap9App(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color cardColor,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
