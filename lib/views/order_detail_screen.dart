import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_colors.dart';
import '../viewmodels/order_detail_viewmodel.dart';
import '../widgets/error_state_widget.dart';
import '../widgets/loading_widget.dart';
import '../widgets/status_chip.dart';
import '../widgets/status_timeline.dart';

class OrderDetailScreen extends StatefulWidget {
  final String orderId;

  const OrderDetailScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<OrderDetailViewModel>()
          .fetchOrder(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OrderDetailViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Order Details",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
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
              onRetry: () =>
                  viewModel.fetchOrder(widget.orderId),
            );
          }

          if (viewModel.order == null) {
            return const Center(
              child: Text("Order not found"),
            );
          }

          final order = viewModel.order!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Status Card
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [

                        const Icon(
                          Icons.local_shipping,
                          size: 60,
                          color: AppColors.primary,
                        ),

                        const SizedBox(height: 14),

                        StatusChip(
                          status: order.status,
                        ),

                        const SizedBox(height: 18),

                        Text(
                          order.customer,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Order #${order.id}",
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),

                        const SizedBox(height: 18),

                        Text(
                          "£${order.amount.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  "Tracking Progress",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 18),

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: StatusTimeline(
                      currentStep: viewModel.currentStep,
                      steps: viewModel.timelineSteps,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  "Items",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 14),

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: order.items
                          .map(
                            (item) => ListTile(
                              leading: const Icon(
                                Icons.shopping_bag_outlined,
                                color: AppColors.primary,
                              ),
                              title: Text(item),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Order Information",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 18),

                        _infoRow(
                          "Placed On",
                          "${order.placedAt.day}/${order.placedAt.month}/${order.placedAt.year}",
                        ),

                        const Divider(),

                        _infoRow(
                          "Status",
                          order.status,
                        ),

                        const Divider(),

                        _infoRow(
                          "Total Items",
                          "${order.items.length}",
                        ),

                        const Divider(),

                        _infoRow(
                          "Total Amount",
                          "£${order.amount.toStringAsFixed(2)}",
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}