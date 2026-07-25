import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class StatusTimeline extends StatelessWidget {
  final int currentStep;
  final List<String> steps;

  const StatusTimeline({
    super.key,
    required this.currentStep,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        steps.length,
        (index) {
          final completed = index <= currentStep;
          final isLast = index == steps.length - 1;
          final isCancelledStep = steps[index] == "Cancelled";

          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Timeline
                Column(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: completed
                            ? (isCancelledStep
                                ? Colors.red
                                : AppColors.timelineActive)
                            : AppColors.timelineInactive,
                      ),
                      child: Icon(
                        completed
                            ? (isCancelledStep
                                ? Icons.close
                                : Icons.check)
                            : Icons.radio_button_unchecked,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),

                    if (!isLast)
                      Container(
                        width: 3,
                        height: 60,
                        color: index < currentStep
                            ? (isCancelledStep
                                ? Colors.red
                                : AppColors.timelineActive)
                            : AppColors.timelineInactive,
                      ),
                  ],
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          steps[index],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: completed
                                ? (isCancelledStep
                                    ? Colors.red
                                    : AppColors.textPrimary)
                                : Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          completed
                              ? (isCancelledStep
                                  ? "Order Cancelled"
                                  : "Completed")
                              : "Waiting...",
                          style: TextStyle(
                            fontSize: 13,
                            color: completed
                                ? (isCancelledStep
                                    ? Colors.red
                                    : AppColors.delivered)
                                : Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}