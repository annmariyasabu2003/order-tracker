import 'package:flutter/material.dart';

import '../models/order.dart';
import '../repositories/order_repository.dart';

class OrderDetailViewModel extends ChangeNotifier {
  final OrderRepository _repository;

  OrderDetailViewModel(this._repository);

  Order? _order;
  bool _isLoading = false;
  String? _errorMessage;

  Order? get order => _order;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchOrder(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _order = await _repository.getOrderById(id);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Returns true if order is cancelled
  bool get isCancelled =>
      _order?.status.toLowerCase() == "cancelled";

  // Timeline steps
  List<String> get timelineSteps {
    if (isCancelled) {
      return const [
        "Order Placed",
        "Order Confirmed",
        "Order Processed",
        "Cancelled",
      ];
    }

    return const [
      "Order Placed",
      "Order Confirmed",
      "Order Processed",
      "Shipped",
      "Delivered",
    ];
  }

  // Current step
  int get currentStep {
    if (_order == null) return 0;

    switch (_order!.status.toLowerCase()) {
      case "pending":
        return 0;

      case "confirmed":
        return 1;

      case "processing":
        return 2;

      case "shipped":
        return 3;

      case "delivered":
        return 4;

      case "cancelled":
        return 3;

      default:
        return 0;
    }
  }

  bool isCompleted(int step) => step <= currentStep;

  String get status => _order?.status ?? "";

  String get customer => _order?.customer ?? "";

  String get orderId => _order?.id ?? "";

  double get amount => _order?.amount ?? 0;

  DateTime get placedDate => _order?.placedAt ?? DateTime.now();

  List<String> get items => _order?.items ?? [];
}