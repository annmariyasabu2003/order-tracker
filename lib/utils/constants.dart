class AppConstants {
  AppConstants._();

  // ==========================
  // App
  // ==========================
  static const String appName = "Order Tracker";

  // ==========================
  // API
  // ==========================
  static const String baseUrl =
      "https://6a646b55b30b52361e1afd70.mockapi.io";

  static const String ordersEndpoint = "/orders";

  // ==========================
  // Order Status
  // ==========================
  static const String pending = "Pending";
  static const String confirmed = "Confirmed";
  static const String processing = "Processing";
  static const String shipped = "Shipped";
  static const String delivered = "Delivered";
  static const String cancelled = "Cancelled";

  static const List<String> statusList = [
    pending,
    confirmed,
    processing,
    shipped,
    delivered,
    cancelled,
  ];

  // ==========================
  // Timeline Steps
  // ==========================
  static const List<String> timelineSteps = [
    "Order Placed",
    "Order Confirmed",
    "Order Processed",
    "Shipped",
    "Delivered",
  ];

  // ==========================
  // UI
  // ==========================
  static const double screenPadding = 16.0;
  static const double cardRadius = 16.0;
  static const double buttonRadius = 10.0;
  static const double statusChipRadius = 20.0;

  // ==========================
  // Animation
  // ==========================
  static const Duration animationDuration =
      Duration(milliseconds: 300);

  // ==========================
  // Messages
  // ==========================
  static const String noOrdersFound = "No orders found.";
  static const String somethingWentWrong =
      "Something went wrong.";
  static const String loading = "Loading orders...";
}