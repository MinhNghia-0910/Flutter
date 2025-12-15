import 'package:flutter/material.dart';
import 'package:bailam/Bodemthoigian.dart';
import 'package:bailam/ChangeColorApp.dart';
import 'package:bailam/Danhsachlophoc.dart';
import 'package:bailam/Dsdiadiem.dart';
import 'package:bailam/Dsdiadiempt.dart';
import 'package:bailam/FormDangNhap.dart';
import 'package:bailam/FormDangki.dart';
import 'package:bailam/NewsApi.dart';
import 'package:bailam/ProductApi.dart';
import 'package:bailam/loginandprofile.dart';
import 'package:bailam/tanggiamso.dart';
import 'package:bailam/myhomepage.dart';
import 'package:bailam/codelab_page.dart';

void main() {
  runApp(const MyApp());
}

/// ================= APP CHÍNH =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài Tập Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
      ),
      home: const MenuPage(),
    );
  }
}

/// ================= MODEL =================
class Exercise {
  final String title;
  final String description;
  final IconData icon;
  final Widget destination;

  Exercise({
    required this.title,
    required this.description,
    required this.icon,
    required this.destination,
  });
}

/// ================= MENU PAGE =================
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exercise> exercises = [
      Exercise(
        title: 'Bài 1: MyHome',
        description: 'Trang Home cơ bản',
        icon: Icons.home,
        destination: const MyHomePage(),
      ),
      Exercise(
        title: 'Bài 2: Codelab',
        description: 'Giao diện CodeLab',
        icon: Icons.code,
        destination: const CodeLabPage(),
      ),
      Exercise(
        title: 'Bài 3: Lớp học',
        description: 'Danh sách lớp học',
        icon: Icons.school,
        destination: const ClassListScreen(),
      ),
      Exercise(
        title: 'Bài 4: Địa điểm',
        description: 'Danh sách địa điểm',
        icon: Icons.place,
        destination: const WelcomePage(),
      ),
      Exercise(
        title: 'Bài 5: Địa điểm nâng cao',
        description: 'Danh sách phức tạp',
        icon: Icons.map,
        destination: const HotelListPage(),
      ),
      Exercise(
        title: 'Bài 6: Đếm ngược',
        description: 'Countdown Timer',
        icon: Icons.timer,
        destination: const CountTimeApp(),
      ),
      Exercise(
        title: 'Bài 7: Đổi màu',
        description: 'Ứng dụng đổi màu',
        icon: Icons.color_lens,
        destination: const ChangeColorsApp(),
      ),
      Exercise(
        title: 'Bài 8: Tăng giảm',
        description: 'Tăng giảm số & đổi màu',
        icon: Icons.exposure,
        destination: const CounterNumberApp(),
      ),
      Exercise(
        title: 'Bài 9: Đăng ký',
        description: 'Form đăng ký',
        icon: Icons.app_registration,
        destination: const FormDangKy(),
      ),
      Exercise(
        title: 'Bài 10: Đăng nhập',
        description: 'Form đăng nhập',
        icon: Icons.login,
        destination: const FormDangnhaptk(),
      ),
      Exercise(
        title: 'Bài 11: API Sản phẩm',
        description: 'Danh sách sản phẩm',
        icon: Icons.shopping_bag,
        destination: const MyProductWidget(),
      ),
      Exercise(
        title: 'Bài 12: API Tin tức',
        description: 'Trang đọc báo',
        icon: Icons.newspaper,
        destination: const NewsApi(),
      ),
      Exercise(
        title: 'Bài 13: Profile',
        description: 'Login & Profile',
        icon: Icons.person,
        destination: const LoginScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'DANH SÁCH BÀI TẬP',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color.fromARGB(255, 243, 33, 201), Color.fromARGB(255, 246, 100, 246)],
            ),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final item = exercises[index];
          return _ExerciseCard(item: item);
        },
      ),
    );
  }
}

/// ================= CARD ITEM =================
class _ExerciseCard extends StatelessWidget {
  final Exercise item;

  const _ExerciseCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => item.destination),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade500,
                        Colors.blue.shade300,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(item.icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 18,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
