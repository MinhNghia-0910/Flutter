import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto', // Font chữ cơ bản giống Android
        brightness: Brightness.dark, // Giao diện tối
      ),
      home: const ClassListScreen(),
    );
  }
}

// Model dữ liệu cho một lớp học
class ClassItem {
  final String title;
  final String subTitle;
  final String students;
  final List<Color> gradientColors;
  final IconData bgIcon; // Icon trang trí nền
  final Color iconColor;

  ClassItem({
    required this.title,
    required this.subTitle,
    required this.students,
    required this.gradientColors,
    required this.bgIcon,
    this.iconColor = Colors.white24,
  });
}

class ClassListScreen extends StatelessWidget {
  const ClassListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu giả lập theo hình ảnh bạn cung cấp
    final List<ClassItem> classes = [
      ClassItem(
        title: "XML và ứng dụng - Nhóm 1",
        subTitle: "2025-2026.1.TIN4583.001",
        students: "58 học viên",
        gradientColors: [const Color(0xFF37474F), const Color(0xFF263238)],
        bgIcon: Icons.emoji_events, // Hình huy chương
        iconColor: Colors.amber.withOpacity(0.3),
      ),
      ClassItem(
        title: "Lập trình ứng dụng cho các t...",
        subTitle: "2025-2026.1.TIN4403.006",
        students: "55 học viên",
        gradientColors: [const Color(0xFF455A64), const Color(0xFF37474F)],
        bgIcon: Icons.book, // Hình sách màu cam
        iconColor: Colors.orangeAccent.withOpacity(0.3),
      ),
      ClassItem(
        title: "Lập trình ứng dụng cho các t...",
        subTitle: "2025-2026.1.TIN4403.005",
        students: "52 học viên",
        gradientColors: [const Color(0xFF455A64), const Color(0xFF37474F)],
        bgIcon: Icons.menu_book, 
        iconColor: Colors.redAccent.withOpacity(0.3),
      ),
      ClassItem(
        title: "Lập trình ứng dụng cho các t...",
        subTitle: "2025-2026.1.TIN4403.004",
        students: "50 học viên",
        gradientColors: [const Color(0xFF1976D2), const Color(0xFF0D47A1)], // Màu xanh dương
        bgIcon: Icons.school, // Hình mũ cử nhân
        iconColor: Colors.white24,
      ),
      ClassItem(
        title: "Lập trình ứng dụng cho các t...",
        subTitle: "2025-2026.1.TIN4403.003",
        students: "52 học viên",
        gradientColors: [const Color(0xFF37474F), const Color(0xFF212121)],
        bgIcon: Icons.military_tech,
        iconColor: Colors.amber.withOpacity(0.3),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white, // Nền chung của app
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: classes.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return ClassCard(item: classes[index]);
          },
        ),
      ),
    );
  }
}

class ClassCard extends StatelessWidget {
  final ClassItem item;

  const ClassCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140, // Chiều cao cố định cho mỗi thẻ
      child: Stack(
        children: [
          // Lớp nền và trang trí
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: item.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    // Icon trang trí to nằm góc phải dưới
                    Positioned(
                      right: -20,
                      bottom: -20,
                      child: Transform.rotate(
                        angle: -0.2,
                        child: Icon(
                          item.bgIcon,
                          size: 140,
                          color: item.iconColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Lớp nội dung văn bản
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hàng tiêu đề và nút 3 chấm
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis, // Cắt bớt nếu quá dài (...)
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 4),
                // Mã lớp học
                Text(
                  item.subTitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                
                const Spacer(), // Đẩy phần tử phía dưới xuống đáy
                
                // Số lượng học viên
                Text(
                  item.students,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
