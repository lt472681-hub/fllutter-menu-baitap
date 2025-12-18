import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class NewsItem {
  final String title;
  final String image;
  final String description;
  final String url;

  NewsItem({
    required this.title,
    required this.image,
    required this.description,
    required this.url,
  });

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      title: json['title'] ?? 'Không có tiêu đề',
      image: json['image'] ?? '',
      description: json['description'] ?? 'Không có mô tả',
      url: json['url'] ?? '',
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BaiTap8Page(),
    );
  }
}

class BaiTap8Page extends StatefulWidget {
  const BaiTap8Page({super.key});

  @override
  State<BaiTap8Page> createState() => _BaiTap8PageState();
}

class _BaiTap8PageState extends State<BaiTap8Page> {
  late Future<List<NewsItem>> futureNews;

  @override
  void initState() {
    super.initState();
    futureNews = fetchNews();
  }

  Future<List<NewsItem>> fetchNews() async {
    const apiUrl =
        'https://gnews.io/api/v4/top-headlines?category=general&lang=vi&country=vn&apikey=d42a6ac494669732941e837ad3c76c2d';

    final response = await http.get(Uri.parse(apiUrl));
    final data = json.decode(response.body);
    final List articles = data['articles'];

    return articles.map((e) => NewsItem.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách tin tức')),
      body: FutureBuilder<List<NewsItem>>(
        future: futureNews,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          }

          final news = snapshot.data!;
          return ListView.builder(
            itemCount: news.length,
            itemBuilder: (context, index) {
              final item = news[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(
                    item.image,
                    width: 80,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.image),
                  ),
                  title: Text(item.title),
                  subtitle: Text(item.description),
                  onTap: () async {
                    final uri = Uri.parse(item.url);
                    if (await canLaunchUrl(uri)) {
                      launchUrl(uri,
                          mode: LaunchMode.externalApplication);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
