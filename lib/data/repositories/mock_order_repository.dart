import 'dart:async';
import '../models/order_model.dart';
import 'order_repository.dart';

class MockOrderRepository implements OrderRepository {
  final List<Order> _orders = [];
  final Map<String, StreamController<OrderStatus>> _statusControllers = {};

  // Simulate network delay
  Future<void> _simulateDelay([int milliseconds = 1000]) async {
    await Future.delayed(Duration(milliseconds: milliseconds));
  }

  @override
  Future<Order> placeOrder(Order order) async {
    await _simulateDelay(1500);

    // Generate a unique order ID
    final orderWithId = order.copyWith(
      id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      status: OrderStatus.confirmed,
    );

    _orders.insert(0, orderWithId);

    // Simulate order status updates
    _simulateOrderProgress(orderWithId.id);

    return orderWithId;
  }

  @override
  Future<Order> getOrderById(String orderId) async {
    await _simulateDelay(500);

    final order = _orders.firstWhere(
          (order) => order.id == orderId,
      orElse: () => throw Exception('Order not found'),
    );

    return order;
  }

  @override
  Future<List<Order>> getOrderHistory() async {
    await _simulateDelay(800);

    // Return orders sorted by date (newest first)
    return List<Order>.from(_orders)
      ..sort((a, b) => b.orderTime.compareTo(a.orderTime));
  }

  @override
  Future<void> cancelOrder(String orderId) async {
    await _simulateDelay(1000);

    final orderIndex = _orders.indexWhere((order) => order.id == orderId);

    if (orderIndex == -1) {
      throw Exception('Order not found');
    }

    // Check if order can be cancelled
    final currentOrder = _orders[orderIndex];
    if (currentOrder.status.index >= OrderStatus.preparing.index) {
      throw Exception('Order cannot be cancelled as it is already being prepared');
    }

    // Update order status
    _orders[orderIndex] = currentOrder.copyWith(
      status: OrderStatus.cancelled,
    );

    // Notify status change
    _notifyStatusChange(orderId, OrderStatus.cancelled);
  }

  @override
  Future<Order> trackOrder(String orderId) async {
    await _simulateDelay(300);

    final order = _orders.firstWhere(
          (order) => order.id == orderId,
      orElse: () => throw Exception('Order not found'),
    );

    return order;
  }

  @override
  Stream<OrderStatus> getOrderStatusUpdates(String orderId) {
    if (!_statusControllers.containsKey(orderId)) {
      _statusControllers[orderId] = StreamController<OrderStatus>.broadcast();
    }
    return _statusControllers[orderId]!.stream;
  }

  @override
  Future<bool> validatePayment(String orderId) async {
    await _simulateDelay(800);

    // Simulate payment validation - 90% success rate
    final random = DateTime.now().millisecond % 10;
    return random < 9; // 90% success rate
  }

  @override
  Future<void> applyRefund(String orderId, String reason) async {
    await _simulateDelay(1200);

    final orderIndex = _orders.indexWhere((order) => order.id == orderId);

    if (orderIndex == -1) {
      throw Exception('Order not found');
    }

    // In a real app, this would integrate with payment gateway
    print('Refund requested for order $orderId. Reason: $reason');
  }

  // Private methods for simulating order progress
  void _simulateOrderProgress(String orderId) async {
    final statusFlow = [
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.readyForPickup,
      OrderStatus.onTheWay,
      OrderStatus.delivered,
    ];

    for (final status in statusFlow) {
      await Future.delayed(const Duration(seconds: 10)); // Simulate time between statuses
      if (_statusControllers.containsKey(orderId)) {
        _statusControllers[orderId]!.add(status);

        // Update the order status in the list
        final orderIndex = _orders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          _orders[orderIndex] = _orders[orderIndex].copyWith(status: status);
        }
      }
    }
  }

  void _notifyStatusChange(String orderId, OrderStatus status) {
    if (_statusControllers.containsKey(orderId)) {
      _statusControllers[orderId]!.add(status);
    }
  }

  // Clean up resources
  void dispose() {
    for (final controller in _statusControllers.values) {
      controller.close();
    }
    _statusControllers.clear();
  }
}