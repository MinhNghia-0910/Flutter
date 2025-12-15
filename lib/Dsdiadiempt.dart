import 'package:flutter/material.dart';

class HotelListPage extends StatelessWidget {
  const HotelListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hotels = [
      {
        'name': 'aNhill Boutique',
        'rating': 9.5,
        'reviews': 95,
        'reviewText': 'Xuất sắc',
        'location': 'Huế · Cách bạn 0,6km',
        'price': 109,
        'image': 'assets/images/hotel1.jpg',
        'type': '1 suite riêng tư: 1 giường',
        'breakfast': true,
        'description': null,
        'stars': 5,
      },
      {
        'name': 'An Nam Hue Boutique',
        'rating': 9.2,
        'reviews': 34,
        'reviewText': 'Tuyệt hảo',
        'location': 'Cư Chinh · Cách bạn 0,9km',
        'price': 20,
        'image': 'assets/images/hotel2.jpg',
        'type': '1 phòng khách sạn: 1 giường',
        'breakfast': true,
        'description': null,
        'stars': 5,
      },
      {
        'name': 'Huế Jade Hill Villa',
        'rating': 8.0,
        'reviews': 1,
        'reviewText': 'Rất tốt',
        'location': 'Cư Chinh · Cách bạn 1,3km',
        'price': 285,
        'image': 'assets/images/hotel3.jpg',
        'type':
            '1 biệt thự nguyên căn – 1.000 m²: 4 giường · 3 phòng ngủ · 1 phòng khách · 3 phòng tắm',
        'breakfast': false,
        'description': 'Được quản lý bởi một host cá nhân',
        'notes': 'Chi còn 1 căn với giá này trên Booking.com',
        'noPayment': true,
        'stars': 5,
      },
      {
        'name': 'Êm Villa',
        'rating': null,
        'reviews': null,
        'reviewText': null,
        'location': 'Location TBD',
        'price': null,
        'image': 'assets/images/hotel4.jpg',
        'type': 'Villa description',
        'breakfast': true,
        'description': 'Được quản lý bởi một host cá nhân',
        'stars': 5,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          Column(
            children: [
              Container(height: 80, color: Colors.blue.shade900),
              Expanded(child: Container(color: Colors.grey.shade100)),
            ],
          ),
          Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 40, left: 16, right: 16),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade400, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Colors.black87,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Xung quanh vị trí hiện tại',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '23 thg 10 – 24 thg 10',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 48,
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    IconText(icon: Icons.sort, text: 'Sắp xếp'),
                    IconText(icon: Icons.filter_list, text: 'Lọc'),
                    IconText(icon: Icons.map, text: 'Bản đồ'),
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '757 chỗ nghỉ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: hotels.length,
                  itemBuilder: (context, index) {
                    final hotel = hotels[index];
                    return HotelCard(hotel: hotel);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class IconText extends StatelessWidget {
  final IconData icon;
  final String text;

  const IconText({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black87),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 14, color: Colors.black87)),
      ],
    );
  }
}

class HotelCard extends StatelessWidget {
  final Map<String, dynamic> hotel;

  const HotelCard({super.key, required this.hotel});

  String _buildStarRating(int stars) {
    return '⭐' * stars;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                child: Image.network(
                  hotel['image'],
                  height: 220,
                  width: 140,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 220,
                    width: 140,
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                      size: 48,
                    ),
                  ),
                ),
              ),
              if (hotel['breakfast'])
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.shade700,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Bao bữa sáng',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          hotel['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                          color: Colors.black54,
                          size: 20,
                        ),
                        onPressed: () {},
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  if (hotel['stars'] != null)
                    Text(
                      _buildStarRating(hotel['stars']),
                      style: const TextStyle(fontSize: 12, letterSpacing: 2),
                    ),
                  const SizedBox(height: 6),
                  if (hotel['rating'] != null)
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade700,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            hotel['rating'].toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${hotel['reviewText']} · ${hotel['reviews']} đánh giá',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 4),
                  Text(
                    hotel['location'],
                    style: const TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    hotel['type'],
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (hotel['description'] != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      hotel['description'],
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  if (hotel['price'] != null) ...[
                    Text(
                      'US\$${hotel['price']}',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Đã bao gồm thuế và phí',
                      style: TextStyle(color: Colors.black54, fontSize: 11),
                    ),
                  ],
                  if (hotel['notes'] != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      hotel['notes'],
                      style: const TextStyle(color: Colors.red, fontSize: 11),
                    ),
                  ],
                  if (hotel['noPayment'] == true) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          size: 14,
                          color: Colors.black87,
                        ),
                        const SizedBox(width: 4),
                        const Expanded(
                          child: Text(
                            'Không cần thanh toán trước',
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
