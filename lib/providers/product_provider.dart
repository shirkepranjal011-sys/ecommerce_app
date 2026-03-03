import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/firebase_service.dart';

class ProductProvider with ChangeNotifier {
  final FirebaseService _service = FirebaseService();

  ProductProvider() {
    // automatically load products when provider is created
    fetchProducts();
  }

  List<Product> _products = [];
  List<Product> get products => _products;

  Future<void> fetchProducts() async {
    try {
      // attempt to load from firestore
      _products = await _service.fetchProducts();
    } catch (e) {
      // if firestore isn't reachable or throws, fall back to samples
      _products = _sampleProducts;
    }

    // if firestore returns nothing (common in early development) populate
    // with a few hard-coded sample items so the UI can be previewed.
    if (_products.isEmpty) {
      _products = _sampleProducts;
    }
    notifyListeners();
  }

  // sample data used when there are no products in the backend
 static final List<Product> _sampleProducts = [
  Product(
    id: 'p1',
    name: 'Wireless Headphones',
    image: 'https://picsum.photos/id/180/400/400',
    price: 59.99,
      url: 'https://example.com/products/p1',
  ),
  Product(
    id: 'p2',
    name: 'Smart Watch',
    image: 'https://picsum.photos/id/1062/400/400',
    price: 129.99,
      url: 'https://example.com/products/p2',
  ),
  Product(
    id: 'p3',
    name: 'Running Shoes',
    image: 'https://picsum.photos/id/21/400/400',
    price: 89.99,
      url: 'https://example.com/products/p3',
  ),
  Product(
    id: 'p4',
    name: 'Portable Speaker',
    image: 'https://picsum.photos/id/1080/400/400',
    price: 39.99,
      url: 'https://example.com/products/p4',
  ),
  Product(
    id: 'p5',
    name: 'Gaming Keyboard',
    image: 'https://picsum.photos/id/1/400/400',
    price: 49.99,
      url: 'https://example.com/products/p5',
  ),
  Product(
    id: 'p6',
    name: 'DSLR Camera',
    image: 'https://picsum.photos/id/250/400/400',
    price: 599.99,
      url: 'https://example.com/products/p6',
  ),
  Product(
    id: 'p7',
    name: 'Leather Backpack',
    image: 'https://picsum.photos/id/1060/400/400',
    price: 79.99,
      url: 'https://example.com/products/p7',
  ),
  Product(
    id: 'p8',
    name: 'Bluetooth Earbuds',
    image: 'https://picsum.photos/id/29/400/400',
    price: 29.99,
      url: 'https://example.com/products/p8',
  ),
];
}