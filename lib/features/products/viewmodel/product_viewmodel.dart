import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:mvvm_arc/features/products/model/product_model.dart';


import '../repositories/product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository repository;

  ProductViewModel(this.repository) {
    fetchProducts();
  }

  List<ProductModel> products = [];

  bool isLoading = false;

  String? error;

  Future<void> fetchProducts() async {
    if (isLoading) return;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      products = await repository.getProducts();
    } on DioException catch (e) {
      error = e.response?.statusCode != null
          ? 'Server error: ${e.response?.statusCode}'
          : 'Unable to connect to the server';
    } catch (e) {
      error = 'Unable to load products';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}