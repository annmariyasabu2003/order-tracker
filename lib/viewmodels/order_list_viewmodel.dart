import 'package:flutter/material.dart';

import '../models/order.dart';
import '../repositories/order_repository.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class OrderListViewModel extends ChangeNotifier {
  final OrderRepository _repository;

  OrderListViewModel(this._repository);

  // ==========================
  // State
  // ==========================

  List<Order> _orders = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // ==========================
  // Fetch Orders
  // ==========================



Future<void> fetchOrders() async {
  _isLoading = true;
  _errorMessage = null;
  notifyListeners();

  // Check internet connection
  final results = await Connectivity().checkConnectivity();

final hasConnection =
    results.any((result) => result != ConnectivityResult.none);

if (!hasConnection) {
  _errorMessage = "No Internet Connection";
  _isLoading = false;
  notifyListeners();
  return;
}

  try {
    _orders = await _repository.getOrders();
  } catch (e) {
    _errorMessage = e.toString();
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

  // ==========================
  // Refresh
  // ==========================

  Future<void> refreshOrders() async {
    await fetchOrders();
  }

  // ==========================
  // Filter by Status
  // ==========================

  List<Order> getOrdersByStatus(String status) {
    return _orders
        .where(
          (order) =>
              order.status.toLowerCase() == status.toLowerCase(),
        )
        .toList();
  }

  // ==========================
  // Search
  // ==========================

  List<Order> searchOrders(String query) {
    if (query.isEmpty) {
      return _orders;
    }

    final search = query.toLowerCase();

    return _orders.where((order) {
      return order.customer.toLowerCase().contains(search) ||
          order.id.toLowerCase().contains(search) ||
          order.status.toLowerCase().contains(search);
    }).toList();
  }

  // ==========================
  // Helpers
  // ==========================

  int get totalOrders => _orders.length;

  int get deliveredCount =>
      _orders.where((o) => o.status.toLowerCase() == "delivered").length;

  int get processingCount =>
      _orders.where((o) => o.status.toLowerCase() == "processing").length;

  int get pendingCount =>
      _orders.where((o) => o.status.toLowerCase() == "pending").length;
}