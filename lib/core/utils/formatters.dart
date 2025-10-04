class Formatters {
  static String formatPrice(double price) {
    return '\$${price.toStringAsFixed(2)}';
  }

  static String formatDeliveryTime(String timeRange) {
    return '$timeRange min';
  }

  static String formatOrderId(String id) {
    return '#${id.substring(0, 8).toUpperCase()}';
  }
}