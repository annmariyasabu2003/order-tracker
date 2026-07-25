import '../models/order.dart';
import '../services/api_service.dart';

class OrderRepository {
  final ApiService _apiService = ApiService();

  /// Fetch all orders
  Future<List<Order>> getOrders() async {
    try {
      return await _apiService.fetchOrders();
    } catch (e) {
      throw Exception("Unable to fetch orders: $e");
    }
  }

  /// Fetch a single order by ID
  Future<Order> getOrderById(String id) async {
    try {
      return await _apiService.fetchOrderById(id);
    } catch (e) {
      throw Exception("Unable to fetch order details: $e");
    }
  }

  /// Refresh orders
  Future<List<Order>> refreshOrders() async {
    return getOrders();
  }
}