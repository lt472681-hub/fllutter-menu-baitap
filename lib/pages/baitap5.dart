import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const BaiTap5App());
}

class BaiTap5App extends StatelessWidget {
  const BaiTap5App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BaiTap5Page(),
    );
  }
}

class BaiTap5Page extends StatelessWidget {
  const BaiTap5Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài tập 5')),
      body: ListView(
        children: const [
          Divider(),
          BaiNho1(),
          Divider(),
          BaiNho2(),
          Divider(),
          BaiNho3(),
        ],
      ),
    );
  }
}
// BÀI NHỎ 1 ĐỔI MÀU NỀN
class BaiNho1 extends StatefulWidget {
  const BaiNho1({super.key});

  @override
  State<BaiNho1> createState() => _BaiNho1State();
}

class _BaiNho1State extends State<BaiNho1> {
  Color _bgColor = Colors.white;

  void _changeColor() {
    setState(() {
      _bgColor =
          _bgColor == Colors.white ? Colors.lightBlue.shade100 : Colors.white;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _bgColor,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Change Color App',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('Bấm vào đây để đổi màu'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _changeColor,
            child: const Text('Đổi màu'),
          ),
        ],
      ),
    );
  }
}

// BÀI NHỎ 2 ĐẾM SỐ
class BaiNho2 extends StatefulWidget {
  const BaiNho2({super.key});

  @override
  State<BaiNho2> createState() => _BaiNho2State();
}

class _BaiNho2State extends State<BaiNho2> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Ứng dụng đếm số',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text('Giá trị hiện tại'),
          Text(
            '$count',
            style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () => setState(() => count--),
                icon: const Icon(Icons.remove),
                label: const Text('Giảm'),
              ),
              ElevatedButton.icon(
                onPressed: () => setState(() => count = 0),
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),
              ElevatedButton.icon(
                onPressed: () => setState(() => count++),
                icon: const Icon(Icons.add),
                label: const Text('Tăng'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// BÀI NHỎ 3 ĐẾM NGƯỢC THỜI GIAN
class BaiNho3 extends StatefulWidget {
  const BaiNho3({super.key});

  @override
  State<BaiNho3> createState() => _BaiNho3State();
}

class _BaiNho3State extends State<BaiNho3> {
  int seconds = 0;
  Timer? timer;
  final TextEditingController _controller = TextEditingController();

  void _startTimer() {
    timer?.cancel();
    setState(() {
      seconds = int.tryParse(_controller.text) ?? 0;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        t.cancel();
      }
    });
  }

  void _resetTimer() {
    timer?.cancel();
    setState(() {
      seconds = 0; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Bộ đếm thời gian',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('Nhập số giây cần đếm'),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          Text(
            'Số giây: $seconds',
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: _startTimer,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Bắt đầu'),
              ),
              ElevatedButton.icon(
                onPressed: _resetTimer,
                icon: const Icon(Icons.refresh),
                label: const Text('Đặt lại'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
