import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/order_model.dart';
import '../services/firebase_service.dart';

class OrderProvider with ChangeNotifier {
  final FirebaseService _service = FirebaseService();

  List<OrderModel> _orders = [];
  List<OrderModel> get orders => _orders;

  Future<void> placeOrder(
      List<Product> products, double total) async {
    await _service.placeOrder(products, total);
  }

  Future<void> fetchOrders() async {
    _orders = await _service.fetchOrders();
    notifyListeners();
  }
}