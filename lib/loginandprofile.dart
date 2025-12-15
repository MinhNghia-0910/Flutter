import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final String phone;
  final int age;
  final String birthDate;
  final String university;
  final String address;
  final String token;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.phone,
    required this.age,
    required this.birthDate,
    required this.university,
    required this.address,
    required this.token,
  });


  factory User.formJson(Map<String, dynamic> json) {
    String fullAddress = '';
    if (json['address'] != null && json['address'] is Map) {
      var addr = json['address'];
      fullAddress =
          '${addr['address'] ?? ''}, ${addr['city'] ?? ''}, ${addr['state'] ?? ''}, ${addr['postalCode'] ?? ''}';
    }

    return User(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      gender: json['gender'] ?? '',
      image: json['image'] ?? '',
      phone: json['phone'] ?? '',
      age: json['age'] ?? 0,
      birthDate: json['birthDate'] ?? '',
      university: json['university'] ?? '',
      address: fullAddress.isNotEmpty ? fullAddress : 'Không có địa chỉ',
      token: json['token'] ?? '',
    );
  }

  String get fullName => '$firstName $lastName';
}

class AuthService {
  // Đăng nhập
  Future<User?> login(String username, String password) async {
    var url = 'https://dummyjson.com/auth/login';
    var dio = Dio();

    try {
      var response = await dio.post(
        url,
        data: {'username': username, 'password': password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.data}');

      if (response.statusCode == 200) {
        print('Dang nhap thanh cong');
        int userId = response.data['id'];
        String token = response.data['accessToken'] ?? response.data['token'] ?? ''; 

        print('User ID: $userId');
        print('Token: $token');
        User? user = await getUserById(userId, token);
        return user;
      } else {
        print('Loi dang nhap');
        return null;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        print('Loi:  ${e.response?.statusCode} - ${e.response?.data}');
      } else {
        print('Loi ket noi: ${e.message}');
      }
      return null;
    } catch (e) {
      print('Loi:  $e');
      return null;
    }
  }

  Future<User?> getUserById(int userId, String token) async {
    var url = 'https://dummyjson.com/users/$userId';
    var dio = Dio();

    try {
      var response = await dio.get(url); 

      print('Get User Status:  ${response.statusCode}');
      print('User Data: ${response.data}');

      if (response.statusCode == 200) {
        print('Lay thong tin user thanh cong');
        var userData = response.data;
        userData['token'] = token;

        User user = User.formJson(userData);
        return user;
      } else {
        print('Loi lay thong tin user');
        return null;
      }
    } catch (e) {
      print('Loi get user: $e');
      return null;
    }
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthService authService = AuthService();
  bool isLoading = false;

  // Hàm đăng nhập
  Future<void> handleLogin() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đầy đủ thông tin')),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    var user = await authService.login(username, password);

    setState(() {
      isLoading = false;
    });

    if (user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ProfileScreen(user: user)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sai tên đăng nhập hoặc mật khẩu')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, size: 80, color: Colors.blue[700]),
              const SizedBox(height: 20),
              // Tiêu đề
              Text(
                'Đăng Nhập',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
              ),
              
              const SizedBox(height: 40),
              // Username field
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  hintText: 'Nhập username',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Password field
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Nhập password',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Nút đăng nhập
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isLoading ? null : handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Đăng Nhập', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const LoginScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final User user;

  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Avatar
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blue, width: 3),
                ),
                child: ClipOval(
                  child: Image.network(
                    user.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.person, size: 60),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Tên
              Text(
                user.fullName,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),

              // Username
              Text(
                '@${user.username}',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 30),

              // Card thông tin
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildInfoRow('Email', user.email),
                    const SizedBox(height: 16),
                    _buildInfoRow('Gender', user.gender),
                    const SizedBox(height: 16),
                    _buildInfoRow('Phone', user.phone),
                    const SizedBox(height: 16),
                    _buildInfoRow('Age', user.age.toString()),
                    const SizedBox(height: 16),
                    _buildInfoRow('Birth Date', user.birthDate),
                    const SizedBox(height: 16),
                    _buildInfoRow('University', user.university),
                    const SizedBox(height: 16),
                    _buildInfoRow('Address', user.address),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}

