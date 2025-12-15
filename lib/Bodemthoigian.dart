import 'dart:async';
import 'package:flutter/material.dart';

class CountTimeApp extends StatefulWidget {
  const CountTimeApp({super.key});

  @override
  State<CountTimeApp> createState() => _CountTimeAppState();
}

class _CountTimeAppState extends State<CountTimeApp> {
  final TextEditingController _controller = TextEditingController(text: '300');
  Timer? _timer;
  int _remainingSeconds = 300;
  bool _isRunning = false;

  @override
  void dispose() {
    _timer?.cancel(); // hủy Timer khi thoát để tránh rò rỉ bộ nhớ
    _controller.dispose();
    super.dispose();
  }

  void _startTimer() {
    if (_isRunning) return;

    setState(() {
      _remainingSeconds = int.tryParse(_controller.text) ?? 0;
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
        setState(() => _isRunning = false);

        // Hiển thị thông báo khi hết giờ
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("⏰ Hết thời gian!"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _remainingSeconds = int.tryParse(_controller.text) ?? 0;
    });
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 252, 252),
      appBar: AppBar(
        title: const Text(
          "Bộ đếm thời gian",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Nhập số giây cần đếm:", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 10),

            // Ô nhập số giây
            SizedBox(
              width: 200,
              child: TextField(
                controller: _controller,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Hiển thị thời gian đếm ngược
            Text(
              _formatTime(_remainingSeconds),
              style: const TextStyle(
                fontSize: 48,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Hàng chứa 2 nút
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _isRunning ? null : _startTimer,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text("Bắt đầu"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade400,
                    disabledBackgroundColor: Colors.grey.shade300,
                    foregroundColor: Colors.black,
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: _resetTimer,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Đặt lại"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black87,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
