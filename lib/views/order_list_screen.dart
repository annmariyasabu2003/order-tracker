import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/order_list_viewmodel.dart';
import '../widgets/loading_widget.dart';
import '../widgets/empty_widget.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/order_card.dart';
import '../views/order_detail_screen.dart';
import '../utils/app_colors.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrderListViewModel>().fetchOrders();
    });
  }

  Future<void> _refresh() async {
    await context.read<OrderListViewModel>().refreshOrders();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OrderListViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          "Order Tracker",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      body: Builder(
        builder: (_) {
          if (viewModel.isLoading) {
            return const LoadingWidget();
          }

          if (viewModel.errorMessage != null) {
            return ErrorStateWidget(
              message: viewModel.errorMessage!,
              onRetry: viewModel.fetchOrders,
            );
          }

          if (viewModel.orders.isEmpty) {
            return EmptyWidget(
              onRefresh: viewModel.fetchOrders,
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(
                top: 12,
                bottom: 20,
              ),
              itemCount: viewModel.orders.length,
              itemBuilder: (context, index) {
                final order = viewModel.orders[index];

                return OrderCard(
                  order: order,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OrderDetailScreen(
                          orderId: order.id,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}