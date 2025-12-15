import 'package:flutter/material.dart';

void main() {
  runApp(const FormDangKy());
}

class FormDangKy extends StatelessWidget {
  const FormDangKy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Đăng ký tài khoản',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const FormDangky(),
    );
  }
}

class FormDangky extends StatefulWidget {
  const FormDangky({super.key});

  @override
  State<FormDangky> createState() => _FormDangKy();
}

class _FormDangKy extends State<FormDangky> {
  final _formKey = GlobalKey<FormState>();
  bool _matKhauHienThi = false;

  // 1. Thêm Controller để lấy giá trị của trường Mật khẩu
  final TextEditingController _passwordController = TextEditingController();

  void _submitForm() {
    // 1. Kiểm tra xem tất cả các validator trong Form có hợp lệ không
    if (_formKey.currentState!.validate()) {
      
      // 2. Nếu hợp lệ, hiển thị SnackBar Đăng ký thành công
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công! 🎉'), // Đổi từ Đăng nhập sang Đăng ký
          duration: Duration(seconds: 2),
          backgroundColor: Colors.green,
        ),
      );
      
      // Ở đây là nơi bạn thêm logic chuyển màn hình hoặc gọi API
    }
  }

  @override
  void dispose() {
    // Luôn luôn giải phóng controller khi State bị hủy để tránh rò rỉ bộ nhớ
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Đăng ký tài khoản',),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        // Cập nhật cách đặt màu chữ trực tiếp qua titleStyle
        titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold), 
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch, // Đổi thành stretch để các trường rộng bằng nhau
              children: <Widget>[
                
                // --- Trường Tên người dùng ---
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Họ tên',
                    hintText: 'Nhập tên người dùng của bạn',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '⚠️ Vui lòng nhập họ tên.';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 20),

                // --- Trường Email (Đã giữ nguyên logic Regex) ---
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Ví dụ: tennguoidung@gmail.com',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '⚠️ Vui lòng nhập email.';
                    }
                    // Regex kiểm tra định dạng chỉ chấp nhận chữ/số + @gmail.com
                    final bool emailValid = RegExp(r'^[a-zA-Z0-9]+@gmail.com$').hasMatch(value);

                    if (!emailValid) {
                        return '⚠️ Định dạng email không hợp lệ (Chỉ chấp nhận chữ cái, số + @gmail.com).';
                    }
                    return null;
                  }
                ),
                
                const SizedBox(height: 20),
                
                // --- Trường Mật khẩu (Liên kết Controller) ---
                TextFormField(
                  controller: _passwordController, // 2. Liên kết Controller
                  obscureText: !_matKhauHienThi, 
                  decoration: InputDecoration(
                    labelText: 'Mật khẩu',
                    hintText: 'Mật khẩu phải từ 6 ký tự trở lên',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _matKhauHienThi ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _matKhauHienThi = !_matKhauHienThi;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '⚠️ Vui lòng nhập mật khẩu.';
                    }
                    if (value.length < 6) {
                      return '⚠️ Mật khẩu phải có ít nhất 6 ký tự.';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 20),

                // --- Trường Xác nhận Mật khẩu (MỚI) ---
                TextFormField(
                  obscureText: !_matKhauHienThi, // Dùng chung trạng thái ẩn/hiện
                  decoration: const InputDecoration(
                    labelText: 'Xác nhận Mật khẩu',
                    hintText: 'Nhập lại mật khẩu để xác nhận',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock_reset),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '⚠️ Vui lòng xác nhận mật khẩu.';
                    }
                    // 3. LOGIC SO SÁNH: So sánh giá trị hiện tại với giá trị trong Controller
                    if (value != _passwordController.text) {
                      return '⚠️ Mật khẩu xác nhận không khớp.';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 30),

                // --- Nút Đăng ký (Đã cập nhật text) ---
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Đăng Ký'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}