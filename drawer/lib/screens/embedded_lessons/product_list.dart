import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../services/api_service.dart';
import '../../widgets/product_item.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({Key? key}) : super(key: key);

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<String> categories = [
    "all",
    "electronics",
    "jewelery",
    "men's clothing",
    "women's clothing",
  ];

  String selectedCategory = "all";
  bool _isLoading = false;
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() => _isLoading = true);
    try {
      final products = await ApiService.getProductsByCategory(selectedCategory);
      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Bài 6: API Product List"),
        backgroundColor: Colors.indigo,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Back về danh sách bài học
            Navigator.pop(context);
          },
        ),
      ),

      body: Column(
        children: [
          // Thông tin API
          Container(
            padding: EdgeInsets.all(12),
            color: Colors.indigo.shade50,
            child: Row(
              children: [
                Icon(Icons.api, color: Colors.indigo, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "",
                    style: TextStyle(
                      color: Colors.indigo.shade800,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          // Category bar
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: categories.map((c) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(
                      c == "all" ? "Tất cả" : c,
                      style: TextStyle(fontSize: 13),
                    ),
                    selected: selectedCategory == c,
                    selectedColor: Colors.indigo,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selectedCategory == c ? Colors.white : Colors.black,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = c;
                      });
                      _loadProducts();
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          SizedBox(height: 10),

          // Product list
          Expanded(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Colors.indigo),
                        SizedBox(height: 10),
                        Text("Đang tải sản phẩm..."),
                      ],
                    ),
                  )
                : _products.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.shopping_cart, size: 50, color: Colors.grey),
                            SizedBox(height: 10),
                            Text("Không có sản phẩm"),
                          ],
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.all(12),
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: _products
                              .map((product) => ProductItem(product: product))
                              .toList(),
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}