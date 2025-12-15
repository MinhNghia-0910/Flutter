import 'dart:math';
import 'package:flutter/material.dart';

// Hàm main() để chạy ứng dụng
void main() {
  runApp(const ChangeColorsApp());
}

// MyApp là widget gốc, chứa MaterialApp
class ChangeColorsApp extends StatelessWidget {
  const ChangeColorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Change Color App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Trang chủ của ứng dụng là ChangeColorApp
      home: const ChangeColorApp(),
    );
  }
}

// 1. Chuyển class của bạn thành StatefulWidget
class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

// 2. Tạo lớp State tương ứng
class _ChangeColorAppState extends State<ChangeColorApp> {
  
  // 3. Đưa tất cả các biến trạng thái vào trong lớp State
  Color bgColor = Colors.purple;
  String bgColorString = "Tím"; // Sửa lại chính tả "Tim" -> "Tím"

  // Danh sách màu và tên màu
  List<Color> listColor = [
    Colors.black,
    Colors.green,
    Colors.blue,
    Colors.pink
  ];

  List<String> listColorString = [
    "Đen",
    "Xanh lá cây",
    "Xanh dương",
    "Hồng"
  ];

  // 4. Đưa hàm logic vào trong lớp State
  void _changeColor() {
    var rand = Random();
    var i = rand.nextInt(listColor.length);
    
    // 5. Sử dụng setState() để thông báo cho Flutter cần "vẽ lại" widget
    setState(() {
      bgColor = listColor[i];
      bgColorString = listColorString[i];
    });
  }

  // Hàm myBody() của bạn, được đặt bên trong State
  Widget myBody() {
    return Container(
      // Lấy màu từ biến bgColor trong State
      decoration: BoxDecoration(
        color: bgColor,
      ),
      // Dùng Center để căn giữa nội dung
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Căn giữa theo chiều dọc
          children: [
            // Thêm một Text để hiển thị tên màu (tận dụng biến bgColorString)
            Text(
              "Màu hiện tại: $bgColorString",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                // Đảm bảo chữ luôn đọc được trên các nền màu khác nhau
                color: bgColor == Colors.black ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 20), // Thêm khoảng cách

            // 6. Sửa lỗi cú pháp Row/children của bạn
            ElevatedButton(
              // 7. Gọi hàm _changeColor() khi nhấn
              // Code gốc của bạn gọi setState để đổi sang màu đỏ,
              // nhưng bạn đã viết hàm _changeColor() để đổi màu ngẫu nhiên.
              // Mình đoán đây là logic bạn muốn.
              onPressed: _changeColor,
              child: const Text("Đổi màu ngẫu nhiên"),
            )
          ],
        ),
      ),
    );
  }

  // Hàm build() chính của State
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 8. Sửa lỗi cú pháp: Appbar -> AppBar, Title -> title
      appBar: AppBar(
        title: const Text("Change Color app"),
        // Cho AppBar đổi màu theo nền luôn cho đẹp
        backgroundColor: bgColor,
      ),
      // Gọi hàm myBody() của bạn làm nội dung
      body: myBody(),
    );
  }
}