import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Thư viện để mở trình duyệt

// ---------------------------------------------------------------------------
// 1. MÔ HÌNH DỮ LIỆU (MODEL)
// ---------------------------------------------------------------------------
class NewsArticle {
  final String title;
  final String description;
  final String thumbnailUrl;
  final String fullContent;
  final String sourceUrl;

  NewsArticle({
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.fullContent,
    required this.sourceUrl,
  });
}

// ---------------------------------------------------------------------------
// 2. GIẢ LẬP API SERVICE
// ---------------------------------------------------------------------------
class MockApiService {
  Future<List<NewsArticle>> fetchNewsArticles() async {
    // Giả lập độ trễ mạng 1.5 giây
    await Future.delayed(const Duration(milliseconds: 1500));

    // Trả về dữ liệu mẫu
    return [
      NewsArticle(
        title: 'Flutter 3.19 vừa ra mắt',
        description: 'Google tiếp tục cập nhật SDK với Gemini AI tích hợp.',
        thumbnailUrl: 'https://storage.googleapis.com/cms-storage-bucket/0dbfcc7a59cd1cf16282.png',
        fullContent: 'Flutter 3.19 mang đến một SDK Dart mới cho Google AI, cho phép tích hợp Gemini vào ứng dụng của bạn. Ngoài ra còn có cải tiến về hiệu suất render trên Android.',
        sourceUrl: 'https://flutter.dev/',
      ),
      NewsArticle(
        title: 'Bí kíp học lập trình Mobile',
        description: 'Lộ trình từ Zero đến Hero cho người mới bắt đầu.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?auto=format&fit=crop&q=80&w=1470',
        fullContent: 'Để bắt đầu, bạn cần nắm vững ngôn ngữ Dart. Sau đó tìm hiểu về Widget tree, State Management (Provider, Bloc) và cách gọi API.',
        sourceUrl: 'https://dart.dev/',
      ),
      NewsArticle(
        title: 'Công nghệ AI năm 2024',
        description: 'Những xu hướng trí tuệ nhân tạo đáng chú ý.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1677442136019-21780ecad995?auto=format&fit=crop&q=80&w=1632',
        fullContent: 'AI tạo sinh (Generative AI) đang thay đổi cách chúng ta làm việc. Từ việc viết code, tạo hình ảnh cho đến phân tích dữ liệu phức tạp.',
        sourceUrl: 'https://openai.com/',
      ),
      NewsArticle(
        title: 'Du lịch Việt Nam hậu đại dịch',
        description: 'Sự phục hồi mạnh mẽ của ngành du lịch trong nước.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&q=80&w=1528',
        fullContent: 'Các địa điểm như Đà Nẵng, Phú Quốc, Hà Nội đang đón lượng khách kỷ lục. Các dịch vụ khách sạn và lữ hành đang hoạt động hết công suất.',
        sourceUrl: 'https://vietnam.travel/',
      ),
    ];
  }
}

// ---------------------------------------------------------------------------
// 3. ỨNG DỤNG CHÍNH (MAIN APP)
// ---------------------------------------------------------------------------
void main() {
  runApp(const NewsApi());
}

class NewsApi extends StatefulWidget {
  const NewsApi({super.key});

  @override
  State<NewsApi> createState() => _NewsApiState();
}

class _NewsApiState extends State<NewsApi> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App Demo',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const NewsListScreen(),
    );
  }
}

// ---------------------------------------------------------------------------
// 4. MÀN HÌNH DANH SÁCH (LIST SCREEN)
// ---------------------------------------------------------------------------
class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  // Biến lưu trữ Future để tránh gọi lại API khi build lại UI
  late Future<List<NewsArticle>> _articlesFuture;

  @override
  void initState() {
    super.initState();
    // 1. Gọi API lấy danh sách tin tức
    _articlesFuture = MockApiService().fetchNewsArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin Tức Mới Nhất'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      // Sử dụng FutureBuilder để xử lý trạng thái API (Đang tải, Lỗi, Có dữ liệu)
      body: FutureBuilder<List<NewsArticle>>(
        future: _articlesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Đã xảy ra lỗi: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Không có tin tức nào'));
          }

          final articles = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: articles.length,
            separatorBuilder: (ctx, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final article = articles[index];
              // 2. Hiển thị thumbnail, tiêu đề, mô tả ngắn
              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  // 3. Khi nhấn vào bài viết chuyển sang màn hình chi tiết
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ArticleDetailScreen(article: article),
                      ),
                    );
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Thumbnail
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                        child: Image.network(
                          article.thumbnailUrl,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 120,
                              height: 120,
                              color: Colors.grey[300],
                              child: const Icon(Icons.broken_image, color: Colors.grey),
                            );
                          },
                        ),
                      ),
                      // Nội dung text bên phải
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                article.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                article.description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 5. MÀN HÌNH CHI TIẾT (DETAIL SCREEN)
// ---------------------------------------------------------------------------
class ArticleDetailScreen extends StatelessWidget {
  final NewsArticle article;

  const ArticleDetailScreen({super.key, required this.article});

  // Hàm mở link gốc
  Future<void> _launchURL(BuildContext context) async {
    final Uri url = Uri.parse(article.sourceUrl);
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw 'Không thể mở link';
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi: Không thể mở trình duyệt ($e)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết bài viết'),
      ),
      // 4. Màn hình chi tiết hiển thị đầy đủ thông tin
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh bìa lớn
            SizedBox(
              width: double.infinity,
              height: 250,
              child: Image.network(
                article.thumbnailUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: Colors.grey, child: const Icon(Icons.broken_image, size: 50)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tiêu đề
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Mô tả (in đậm nhẹ)
                  Text(
                    article.description,
                    style: const TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54,
                    ),
                  ),
                  const Divider(height: 30, thickness: 1),
                  // Nội dung chi tiết
                  Text(
                    article.fullContent,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5, // Giãn dòng cho dễ đọc
                    ),
                  ),
                  const SizedBox(height: 30),
                  // 5. Nút mở link gốc
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () => _launchURL(context),
                      icon: const Icon(Icons.open_in_browser),
                      label: const Text('Đọc bài viết gốc trên Trình duyệt'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}