import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'product.dart';
import 'product_response.dart';

class ProductNotifier extends ChangeNotifier {
  Product? _product;

  Product? get product => _product;

  ProductNotifier() {
    loadProduct();
  }

  void loadProduct() async {
    try {
      final dio = Dio();
      final response = await dio.get(
        'https://api.formation-flutter.fr/v2/getProduct?barcode=5000159484695',
      );
      final productResponse = ProductResponse.fromJson(response.data);
      if (productResponse.response != null) {
        _product = productResponse.response!.toProduct();
        notifyListeners();
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
