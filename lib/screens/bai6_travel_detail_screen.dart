import 'package:flutter/material.dart';

class Bai6TravelDetailScreen extends StatelessWidget {
  const Bai6TravelDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu có thể thay đổi tùy bài
    final String title = "Núi Phú Sĩ";
    final String subTitle = "Ngọn núi cao nhất Nhật Bản";
    final String imageUrl =
        "https://plus.unsplash.com/premium_photo-1661963745503-8b3a86b8c2b1?q=80&w=1631&auto=format&fit=crop&ixlib=rb-4.1.0";
    final String description =
        "Núi Phú Sĩ (富士山, Fuji-san) là ngọn núi cao nhất Nhật Bản (3.776 m), "
        "nằm giữa tỉnh Yamanashi và Shizuoka, cách Tokyo khoảng 100 km. "
        "Đây là núi lửa đã ngừng phun trào từ năm 1707, có hình chóp nón cân đối, "
        "phủ tuyết trắng trên đỉnh vào mùa đông. Núi Phú Sĩ không chỉ là biểu tượng "
        "thiêng liêng trong văn hóa, nghệ thuật Nhật Bản mà còn là điểm du lịch nổi tiếng, "
        "thu hút hàng triệu du khách và người leo núi mỗi năm.";

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text("Chi tiết địa điểm"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. Ảnh lớn chiếm 1/4 màn hình
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(30)),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // 2. Tiêu đề + đánh giá
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        subTitle,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.amber, size: 32),
                      SizedBox(width: 4),
                      Text(
                        "4.8",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 3. 3 nút hành động: CALL - ROUTE - SHARE
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(Icons.phone, "CALL", Colors.blue),
                _buildActionButton(Icons.near_me, "ROUTE", Colors.blue),
                _buildActionButton(Icons.share, "SHARE", Colors.blue),
              ],
            ),
          ),

          // 4. Phần mô tả dài (có thể cuộn)
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: SingleChildScrollView(
                child: Text(
                  description,
                  style: const TextStyle(fontSize: 16, height: 1.6),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget phụ để tái sử dụng 3 nút
  Widget _buildActionButton(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 32, color: color),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}