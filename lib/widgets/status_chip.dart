import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({
    super.key,
    required this.status,
  });

  Color _backgroundColor() {
    switch (status.toLowerCase()) {
      case "delivered":
        return AppColors.successBg;

      case "processing":
        return AppColors.processingBg;

      case "pending":
        return AppColors.pendingBg;

      case "shipped":
        return const Color(0xFFE3F2FD);

      case "confirmed":
        return const Color(0xFFE8F5E9);

      case "cancelled":
        return AppColors.cancelledBg;

      default:
        return Colors.grey.shade200;
    }
  }

  Color _textColor() {
    switch (status.toLowerCase()) {
      case "delivered":
        return AppColors.delivered;

      case "processing":
        return AppColors.processing;

      case "pending":
        return AppColors.pending;

      case "shipped":
        return AppColors.shipped;

      case "confirmed":
        return AppColors.delivered;

      case "cancelled":
        return AppColors.cancelled;

      default:
        return Colors.grey;
    }
  }

  IconData _icon() {
    switch (status.toLowerCase()) {
      case "delivered":
        return Icons.check_circle;

      case "processing":
        return Icons.sync;

      case "pending":
        return Icons.schedule;

      case "shipped":
        return Icons.local_shipping;

      case "confirmed":
        return Icons.verified;

      case "cancelled":
        return Icons.cancel;

      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: _backgroundColor(),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _icon(),
            size: 16,
            color: _textColor(),
          ),
          const SizedBox(width: 6),
          Text(
            status,
            style: TextStyle(
              color: _textColor(),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}