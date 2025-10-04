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

class MockRestaurantRepository extends Mock implements RestaurantRepository {}

void main() {
  group('MenuBloc', () {
    late MenuBloc menuBloc;
    late MockRestaurantRepository mockRepository;
    late Restaurant singleMockRestaurant; // Define it here for wider scope

    setUp(() {
      mockRepository = MockRestaurantRepository();
      menuBloc = MenuBloc(restaurantRepository: mockRepository);
      // Initialize the single restaurant here
      singleMockRestaurant = mockRestaurants.firstWhere((restaurant) => restaurant.id == '1');
    });

    tearDown(() {
      menuBloc.close();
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
          restaurant: singleMockRestaurant, // Now accessible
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