import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/store_product.dart';

class StoreProductService {
  Future<List<StoreProduct>> fetchProducts() async {
    final url = Uri.parse("https://fakestoreapi.com/products");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => StoreProduct.fromJson(json)).toList();
    } else {
      throw Exception("HTTP Error: ${response.statusCode}");
    }
  }
}