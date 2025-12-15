import 'package:flutter/material.dart';

class CounterNumberApp extends StatefulWidget {
  const CounterNumberApp({super.key});

  @override
  State<CounterNumberApp> createState() => _CounterNumberAppState();
}

class _CounterNumberAppState extends State<CounterNumberApp> {
  int _currentValue = 100;
  Color _currentColor = Colors.black;

  final Color decreaseColor = const Color(0xFFC70039); // Đỏ
  final Color resetColor = Colors.black; // Đen
  final Color increaseColor = const Color(0xFF4CAF50); // Xanh lá

  void _decrease() {
    setState(() {
      _currentValue--;
      _currentColor = decreaseColor;
    });
  }

  void _reset() {
    setState(() {
      _currentValue = 100;
      _currentColor = resetColor;
    });
  }

  void _increase() {
    setState(() {
      _currentValue++;
      _currentColor = increaseColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ứng dụng đếm số"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Padding(
      padding: const EdgeInsets.only(top: 50), // ✅ tạo khoảng cách với AppBar
      child: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.start, // Không ép sát giữa màn hình
          children: [
            const Text(
              "Giá trị hiện tại:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 15),
            Text(
              _currentValue.toString(),
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: _currentColor,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Giảm
                ElevatedButton(
                  onPressed: _decrease,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: decreaseColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("- Giảm", style: TextStyle(fontSize: 16)),
                ),
                const SizedBox(width: 40),

                // Nút Đặt lại
                ElevatedButton(
                  onPressed: _reset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: resetColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("Đặt lại", style: TextStyle(fontSize: 16)),
                ),
                const SizedBox(width: 40),

                // Nút Tăng
                ElevatedButton(
                  onPressed: _increase,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: increaseColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("+ Tăng", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
