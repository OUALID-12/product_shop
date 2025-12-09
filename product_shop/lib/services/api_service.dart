import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  // Use 10.0.2.2 for Android Emulator to access localhost of the host machine.
  // If running on web or physical device, this IP needs to change.
  static const baseUrl = 'http://10.0.2.2:8080/api';

  Future<List<Product>> getAllProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((j) => Product.fromJson(j)).toList();
    }
    throw Exception('Erreur chargement');
  }

  Future<Product> getProductById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'));
    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    }
    throw Exception('Produit non trouvé');
  }
}
