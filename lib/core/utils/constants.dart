class AppConstants {
  static const String appName = 'FoodOrder';

  // Delivery addresses
  static const List<String> deliveryAddresses = [
    '123 Main St, City, State 12345',
    '456 Park Ave, City, State 12345',
    '789 Broadway, City, State 12345',
  ];

  // Payment methods
  static const List<String> paymentMethods = [
    'Credit Card',
    'Debit Card',
    'Cash on Delivery',
    'Digital Wallet',
  ];

  // Delivery fees
  static const double standardDeliveryFee = 2.99;
  static const double freeDeliveryThreshold = 15.00;
}