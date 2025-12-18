import 'package:flutter/material.dart';

class BaiTap6Page extends StatefulWidget {
  const BaiTap6Page({super.key});

  @override
  State<BaiTap6Page> createState() => _BaiTap6PageState();
}

class _BaiTap6PageState extends State<BaiTap6Page> {
  int currentPage = 0; 

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          currentPage == 0
              ? 'Chọn chức năng'
              : currentPage == 1
                  ? 'Form đăng nhập'
                  : 'Form đăng ký tài khoản',
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: currentPage == 0
            ? buildSelectPage()
            : currentPage == 1
                ? buildLoginForm()
                : buildRegisterForm(),
      ),
    );
  }
  Widget buildSelectPage() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                currentPage = 1;
              });
            },
            child: const Text('Đăng nhập'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              setState(() {
                currentPage = 2;
              });
            },
            child: const Text('Đăng ký'),
          ),
        ],
      ),
    );
  }

  Widget buildLoginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.person),
            border: OutlineInputBorder(),
            labelText: 'Nhập tài khoản',
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Vui lòng nhập tài khoản',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 16),
        TextField(
          obscureText: hidePassword,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock),
            suffixIcon: IconButton(
              icon: Icon(
                hidePassword ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: () {
                setState(() {
                  hidePassword = !hidePassword;
                });
              },
            ),
            border: const OutlineInputBorder(),
            labelText: 'Nhập mật khẩu',
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Vui lòng nhập mật khẩu',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Đăng nhập'),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {
            setState(() {
              currentPage = 0;
            });
          },
          child: const Text('Quay lại'),
        ),
      ],
    );
  }

  Widget buildRegisterForm() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buildInput(Icons.person, 'Họ tên'),
          const SizedBox(height: 12),
          buildInput(Icons.email, 'Email'),
          const SizedBox(height: 12),
          TextField(
            obscureText: hidePassword,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(
                  hidePassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    hidePassword = !hidePassword;
                  });
                },
              ),
              border: const OutlineInputBorder(),
              labelText: 'Mật khẩu',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            obscureText: hideConfirmPassword,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(
                  hideConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    hideConfirmPassword = !hideConfirmPassword;
                  });
                },
              ),
              border: const OutlineInputBorder(),
              labelText: 'Xác minh mật khẩu',
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Đăng ký'),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              setState(() {
                currentPage = 0;
              });
            },
            child: const Text('Quay lại'),
          ),
        ],
      ),
    );
  }

  Widget buildInput(IconData icon, String label) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
        labelText: label,
      ),
    );
  }
}
