import 'package:flutter/material.dart';
import 'package:salma/models/product.dart';
import 'package:salma/services/api_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<String> _categories = [];
  bool _isLoading = false;
  String? _error;
  String? _selectedCategory;

  List<Product> get products => _products;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get selectedCategory => _selectedCategory;

  final ApiService _apiService = ApiService();

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      if (_selectedCategory != null) {
        _products = await _apiService.getProductsByCategory(_selectedCategory!);
      } else {
        _products = await _apiService.getProducts();
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCategories() async {
    try {
      _categories = await _apiService.getCategories();
      notifyListeners();
    } catch (e) {
      // Silently fail or handle error appropriately
      _error = e.toString();
    }
  }

  void setCategory(String? category) {
    _selectedCategory = category;
    fetchProducts();
  }
}
