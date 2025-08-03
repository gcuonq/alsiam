import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'lib/screens/vocabulary/word_chart_screen.dart';

class ExampleUsage extends StatelessWidget {
  const ExampleUsage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ví dụ sử dụng'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            // Lấy token từ SharedPreferences
            final prefs = await SharedPreferences.getInstance();
            final token = prefs.getString('token') ?? '';
            
            if (token.isNotEmpty) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WordChartScreen(token: token),
                ),
              );
            } else {
              // Hiển thị thông báo nếu chưa đăng nhập
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Vui lòng đăng nhập trước!'),
                ),
              );
            }
          },
          child: const Text('Xem thống kê từ vựng'),
        ),
      ),
    );
  }
}