import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/order.dart';
import '../utils/constants.dart';

class ApiService {
  Future<List<Order>> fetchOrders() async {
    final Uri url = Uri.parse(
      "${AppConstants.baseUrl}${AppConstants.ordersEndpoint}",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);

      return jsonData
          .map((order) => Order.fromJson(order))
          .toList();
    } else {
      throw Exception(
        "Failed to load orders. Status Code: ${response.statusCode}",
      );
    }
  }

  Future<Order> fetchOrderById(String id) async {
    final Uri url = Uri.parse(
      "${AppConstants.baseUrl}${AppConstants.ordersEndpoint}/$id",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Order.fromJson(
        jsonDecode(response.body),
      );
    } else {
      throw Exception(
        "Failed to load order details.",
      );
    }
  }
}