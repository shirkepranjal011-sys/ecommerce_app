import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product_model.dart';
import '../models/order_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==============================
  // 🔐 AUTH SECTION
  // ==============================

  User? get currentUser => _auth.currentUser;

  Future<UserCredential> register(
      String email, String password) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      String message = 'Registration failed';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'An account already exists for that email.';
      } else if (e.code == 'network-request-failed') {
        message = 'Network error. Please check your connection.';
      }
      throw Exception(message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<UserCredential> login(
      String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      String message = 'Login failed';
      if (e.code == 'user-not-found') {
        message = 'No user found for this email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      } else if (e.code == 'network-request-failed') {
        message = 'Network error. Please check your connection.';
      }
      throw Exception(message);
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  // ==============================
  // 🛍 PRODUCTS SECTION
  // ==============================

  Future<List<Product>> fetchProducts() async {
    final snapshot =
        await _firestore.collection('products').get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Product(
        id: doc.id,
        name: data['name'],
        image: data['image'],
        price: data['price'].toDouble(),
        url: data['url'] ?? 'https://example.com/products/${doc.id}',
      );
    }).toList();
  }

  // ==============================
  // 📦 ORDERS SECTION
  // ==============================

  Future<void> placeOrder(
      List<Product> products, double totalAmount) async {
    final user = currentUser;
    if (user == null) return;

    await _firestore.collection('orders').add({
      'userId': user.uid,
      'productNames': products.map((e) => e.name).toList(),
      'total': totalAmount,
      'status': 'Confirmed',
      'timestamp': Timestamp.now(),
    });
  }

  Future<List<OrderModel>> fetchOrders() async {
    final user = currentUser;
    if (user == null) return [];

    final snapshot = await _firestore
        .collection('orders')
        .where('userId', isEqualTo: user.uid)
        .orderBy('timestamp', descending: true)
        .get();

    return snapshot.docs.map((doc) {
      return OrderModel.fromFirestore(doc.id, doc.data());
    }).toList();
  }
}