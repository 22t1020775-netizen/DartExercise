import 'package:flutter/material.dart';
import 'package:dio/dio.dart';


// ======================= API SERVICE =======================
class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://fakestoreapi.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Product>> getProducts() async {
    final response = await _dio.get('/products');
    List list = response.data;
    return list.map((e) => Product.fromJson(e)).toList();
  }
}

// ======================= MODEL =======================
class Product {
  int id;
  String title;
  double price;
  String description;
  Category category;
  String image;
  Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: categoryFromString(json['category']),
      image: json['image'],
      rating: Rating.fromJson(json['rating']),
    );
  }
}

// ===== CATEGORY =====
enum Category {
  electronics,
  jewelery,
  menSClothing,
  womenSClothing,
}

Category categoryFromString(String value) {
  switch (value) {
    case "electronics":
      return Category.electronics;
    case "jewelery":
      return Category.jewelery;
    case "men's clothing":
      return Category.menSClothing;
    case "women's clothing":
      return Category.womenSClothing;
    default:
      return Category.electronics;
  }
}

// ===== RATING =====
class Rating {
  double rate;
  int count;

  Rating({
    required this.rate,
    required this.count,
  });

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      rate: (json['rate'] as num).toDouble(),
      count: json['count'],
    );
  }
}

// ======================= UI SCREEN =======================
class Bai7FakeStoreScreen extends StatefulWidget {
  const Bai7FakeStoreScreen({super.key});

  @override
  State<Bai7FakeStoreScreen> createState() => _Bai7FakeStoreScreenState();
}

class _Bai7FakeStoreScreenState extends State<Bai7FakeStoreScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = _apiService.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 7 - Fake Store API'),
        backgroundColor: Colors.blue.shade700,
      ),
      body: FutureBuilder<List<Product>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          }

          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index];

              return Card(
                margin: const EdgeInsets.all(10),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      p.image,
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    p.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Giá: \$${p.price}'),
                        const SizedBox(height: 2),
                        Text(
                          '⭐ ${p.rating.rate} (${p.rating.count} đánh giá)',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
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
