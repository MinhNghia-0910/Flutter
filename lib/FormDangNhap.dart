import 'package:flutter/material.dart';

void main() {
  runApp(const FormDangnhaptk());
}

class FormDangnhaptk extends StatelessWidget {
  const FormDangnhaptk({super.key});

  // This widget is the root of your application.
 @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Đăng nhập',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Trang chủ của ứng dụng là ChangeColorApp
      home: const FormDangnhap(),
    );
  }
}
class FormDangnhap extends StatefulWidget {
  const FormDangnhap({super.key});

  @override
  State<FormDangnhap> createState() => _FormDangnhap();
}

class _FormDangnhap extends State<FormDangnhap> {
  final _formKey = GlobalKey<FormState>();
  bool _matKhauHienThi = false;
  void _submitForm() {
    // 1. Kiểm tra xem tất cả các validator trong Form có hợp lệ không
    if (_formKey.currentState!.validate()) {
      
      // 2. Nếu hợp lệ, hiển thị SnackBar Đăng nhập thành công
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng nhập thành công! 🎉'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.green,
        ),
      );
      
      // Ở đây là nơi bạn thêm logic chuyển màn hình hoặc gọi API
    }
  }
@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Đăng nhập',),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        titleTextStyle: TextStyle(color:Colors.white),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                

                // --- Trường Tên người dùng ---
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Tên người dùng',
                    hintText: 'Nhập tên người dùng của bạn',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  // Validator: Kiểm tra không để trống
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '⚠️ Vui lòng nhập họ tên.';
                    }
                    return null; // Hợp lệ
                  },
                ),
                
                const SizedBox(height: 20),

                // --- Trường Mật khẩu ---
                TextFormField(
                  // Sử dụng biến trạng thái để điều khiển ẩn/hiện
                  obscureText: !_matKhauHienThi, 
                  decoration: InputDecoration(
                    labelText: 'Mật khẩu',
                    hintText: 'Nhập mật khẩu của bạn',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                    
                    // Thêm IconButton làm suffixIcon để bật/tắt hiển thị
                    suffixIcon: IconButton(
                      icon: Icon(
                        // Chọn icon phù hợp với trạng thái hiện tại
                        _matKhauHienThi ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () {
                        // Thay đổi trạng thái và cập nhật giao diện
                        setState(() {
                          _matKhauHienThi = !_matKhauHienThi;
                        });
                      },
                    ),
                  ),
                  // Validator: Kiểm tra không để trống và >= 6 ký tự
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '⚠️ Vui lòng nhập mật khẩu.';
                    }
                    if (value.length < 6) {
                      return '⚠️ Mật khẩu phải có ít nhất 6 ký tự.';
                    }
                    return null; // Hợp lệ
                  },
                ),
                
                const SizedBox(height: 30),

                // --- Nút Đăng nhập ---
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Đăng Nhập'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
