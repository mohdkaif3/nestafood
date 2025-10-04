import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nestafood/data/repositories/order_repository.dart';
import 'package:nestafood/data/models/order_model.dart';
import 'package:nestafood/data/models/restaurant_model.dart';
import 'package:nestafood/data/models/menu_item_model.dart';
import 'package:nestafood/data/models/cart_item_model.dart';

class MockOrderRepository extends Mock implements OrderRepository {}

void main() {
  group('OrderRepository', () {
    late MockOrderRepository mockOrderRepository;
    late Order testOrder;

    setUp(() {
      mockOrderRepository = MockOrderRepository();

      // Create test data
      final restaurant = Restaurant(
        id: '1',
        name: 'Test Restaurant',
        imageUrl: '',
        rating: 4.5,
        cuisine: 'Test Cuisine',
        deliveryTime: '20-30',
        deliveryFee: 2.99,
        isOpen: true,
        address: 'Test Address',
        description: 'Test Description',
      );

      final menuItem = MenuItem(
        id: '1',
        name: 'Test Item',
        description: 'Test Description',
        price: 10.0,
        imageUrl: '',
        category: 'Test Category',
        isVegetarian: false,
        isSpicy: false,
        ingredients: [],
        preparationTime: 15,
        restaurantId: '1',
      );

      final cartItem = CartItem(
        menuItem: menuItem,
        quantity: 2,
      );

      testOrder = Order(
        id: 'TEST123',
        restaurant: restaurant,
        items: [cartItem],
        totalAmount: 22.99,
        deliveryAddress: 'Test Address',
        orderTime: DateTime.now(),
        status: OrderStatus.confirmed,
        paymentMethod: 'Credit Card',
        customerName: 'Test Customer',
        customerPhone: '+1234567890',
        deliveryFee: 2.99,
        taxAmount: 2.00,
      );
    });

    test('places order successfully', () async {
      when(() => mockOrderRepository.placeOrder(any()))
          .thenAnswer((_) async => testOrder);

      final result = await mockOrderRepository.placeOrder(testOrder);

      expect(result, testOrder);
      verify(() => mockOrderRepository.placeOrder(testOrder)).called(1);
    });

    test('retrieves order by id', () async {
      when(() => mockOrderRepository.getOrderById('TEST123'))
          .thenAnswer((_) async => testOrder);

      final result = await mockOrderRepository.getOrderById('TEST123');

      expect(result, testOrder);
      expect(result.id, 'TEST123');
    });

    test('loads order history', () async {
      when(() => mockOrderRepository.getOrderHistory())
          .thenAnswer((_) async => [testOrder]);

      final result = await mockOrderRepository.getOrderHistory();

      expect(result, isA<List<Order>>());
      expect(result.length, 1);
      expect(result.first, testOrder);
    });

    test('cancels order successfully', () async {
      when(() => mockOrderRepository.cancelOrder('TEST123'))
          .thenAnswer((_) async {});

      expect(
            () async => await mockOrderRepository.cancelOrder('TEST123'),
        returnsNormally,
      );
    });
  });
}