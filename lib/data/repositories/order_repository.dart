import '../models/order_model.dart';

abstract class OrderRepository {
  // Order management
  Future<Order> placeOrder(Order order);
  Future<Order> getOrderById(String orderId);
  Future<List<Order>> getOrderHistory();
  Future<void> cancelOrder(String orderId);
  Future<Order> trackOrder(String orderId);

  // Order status updates
  Stream<OrderStatus> getOrderStatusUpdates(String orderId);

  // Payment related
  Future<bool> validatePayment(String orderId);
  Future<void> applyRefund(String orderId, String reason);
}