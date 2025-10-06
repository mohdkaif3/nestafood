import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nestafood/features/menu/bloc/menu_bloc.dart';
import 'package:nestafood/features/menu/bloc/menu_event.dart';
import 'package:nestafood/features/menu/bloc/menu_state.dart';
import 'package:nestafood/data/repositories/restaurant_repository.dart';
import 'package:nestafood/data/models/restaurant_model.dart';
import 'package:nestafood/data/models/menu_item_model.dart';
import 'package:nestafood/data/mock_data/mock_menu_items.dart';
import 'package:nestafood/data/mock_data/mock_restaurants.dart';
// FIX: Added necessary imports for Cart BLoC components
import 'package:nestafood/features/cart/bloc/cart_bloc.dart';
import 'package:nestafood/features/cart/bloc/cart_state.dart';
import 'package:nestafood/features/cart/bloc/cart_event.dart';
import 'package:nestafood/data/models/cart_item_model.dart'; // Assuming CartItem model is needed

// 1. Mock the dependencies that the MenuBloc constructor needs
class MockRestaurantRepository extends Mock implements RestaurantRepository {}

// 2. Mock the necessary CartBloc types
class FakeCartEvent extends Fake implements CartEvent {}
class FakeCartState extends Fake implements CartState {}

// Define a mock for the CartBloc
class MockCartBloc extends MockBloc<CartEvent, CartState> implements CartBloc {}


void main() {
  // Register fakes before any test or setup runs
  setUpAll(() {
    registerFallbackValue(FakeCartEvent());
    registerFallbackValue(FakeCartState());
  });

  group('MenuBloc', () {
    late MenuBloc menuBloc;
    late MockRestaurantRepository mockRepository;
    late MockCartBloc mockCartBloc;
    late Restaurant singleMockRestaurant;

    setUp(() {
      mockRepository = MockRestaurantRepository();
      mockCartBloc = MockCartBloc();

      // 5. Initialize the MenuBloc, providing the required 'cartBloc' argument
      menuBloc = MenuBloc(
        restaurantRepository: mockRepository,
        cartBloc: mockCartBloc,
      );

      singleMockRestaurant = mockRestaurants.firstWhere((restaurant) => restaurant.id == '1');

      // FIX: Update mock CartLoaded state to match the current constructor
      // Assuming CartLoaded only requires the list of 'items'.
      // If it requires other properties like 'deliveryFee', add them back.
      when(() => mockCartBloc.state).thenReturn(const CartLoaded(
        items: [],
        // Removed properties: subtotal, taxAmount, grandTotal, totalItemCount, cartItems
      ));
    });

    tearDown(() {
      menuBloc.close();
      mockCartBloc.close();
    });

    test('initial state is MenuInitial', () {
      expect(menuBloc.state, equals(MenuInitial()));
    });

    blocTest<MenuBloc, MenuState>(
      'emits [MenuLoading, MenuLoaded] when LoadMenu is successful',
      build: () {
        when(() => mockRepository.getRestaurantById('1'))
            .thenAnswer((_) async => singleMockRestaurant);
        when(() => mockRepository.getMenuByRestaurant('1'))
            .thenAnswer((_) async => mockMenuItems);
        return menuBloc;
      },
      act: (bloc) => bloc.add(const LoadMenu('1')),
      expect: () => [
        MenuLoading(),
        MenuLoaded(
          restaurant: singleMockRestaurant,
          menuItems: mockMenuItems,
          categories: ['Burgers', 'Pizza'],
          selectedCategory: 'Burgers',
          filteredItems: mockMenuItems.where((item) => item.category == 'Burgers').toList(),
          cartItems: {},
        ),
      ],
    );

    blocTest<MenuBloc, MenuState>(
      'emits [MenuLoading, MenuError] when LoadMenu fails',
      build: () {
        when(() => mockRepository.getRestaurantById('1'))
            .thenThrow(Exception('Network error'));
        return menuBloc;
      },
      act: (bloc) => bloc.add(const LoadMenu('1')),
      expect: () => [
        MenuLoading(),
        MenuError(message: 'Failed to load menu: Exception: Network error'),
      ],
    );

    blocTest<MenuBloc, MenuState>(
      'changes category when SelectCategory is added',
      build: () {
        when(() => mockRepository.getRestaurantById('1'))
            .thenAnswer((_) async => singleMockRestaurant);
        when(() => mockRepository.getMenuByRestaurant('1'))
            .thenAnswer((_) async => mockMenuItems);
        return menuBloc;
      },
      act: (bloc) {
        bloc.add(const LoadMenu('1'));
        bloc.add(const SelectCategory('Pizza'));
      },
      expect: () => [
        MenuLoading(),
        MenuLoaded(
          restaurant: singleMockRestaurant,
          menuItems: mockMenuItems,
          categories: ['Burgers', 'Pizza'],
          selectedCategory: 'Burgers',
          filteredItems: mockMenuItems.where((item) => item.category == 'Burgers').toList(),
          cartItems: {},
        ),
        MenuLoaded(
          restaurant: singleMockRestaurant,
          menuItems: mockMenuItems,
          categories: ['Burgers', 'Pizza'],
          selectedCategory: 'Pizza',
          filteredItems: mockMenuItems.where((item) => item.category == 'Pizza').toList(),
          cartItems: {},
        ),
      ],
    );
  });
}
