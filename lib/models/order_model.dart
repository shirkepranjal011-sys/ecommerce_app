
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final List<String> productNames;
  final double total;
  final String status;
  final DateTime date;

  OrderModel({
    required this.id,
    required this.productNames,
    required this.total,
    required this.status,
    required this.date,
  });

  factory OrderModel.fromFirestore(String id, Map<String, dynamic> data) {
    return OrderModel(
      id: id,
      productNames: List<String>.from(data['productNames']),
      total: data['total'],
      status: data['status'],
      date: (data['timestamp'] as Timestamp).toDate(),
    );
  }
}