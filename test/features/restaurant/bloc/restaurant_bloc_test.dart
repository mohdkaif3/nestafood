import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nestafood/data/mock_data/mock_restaurants.dart';
import 'package:nestafood/data/repositories/restaurant_repository.dart';
import 'package:nestafood/features/restaurant/bloc/restaurant_bloc.dart';
import 'package:nestafood/features/restaurant/bloc/restaurant_event.dart';
import 'package:nestafood/features/restaurant/bloc/restaurant_state.dart';

void main() {
  group('RestaurantBloc', () {
    late RestaurantBloc restaurantBloc;
    late MockRestaurantRepository mockRepository;

    setUp(() {
      mockRepository = MockRestaurantRepository();
      restaurantBloc = RestaurantBloc(repository: mockRepository);
    });

    test('initial state is RestaurantInitial', () {
      expect(restaurantBloc.state, equals(RestaurantInitial()));
    });

    blocTest<RestaurantBloc, RestaurantState>(
      'emits [RestaurantLoading, RestaurantLoaded] when LoadRestaurants is added',
      build: () {
        // Setup mock to return data
        when(() => mockRepository.getRestaurants()).thenAnswer((_) async => mockRestaurants);
        return restaurantBloc;
      },
      act: (bloc) => bloc.add(LoadRestaurants()),
      expect: () => [
        RestaurantLoading(),
        RestaurantLoaded(
          allRestaurants: mockRestaurants,        // Provide required parameter
          filteredRestaurants: mockRestaurants,    // Provide required parameter
        ),
      ],
    );

    blocTest<RestaurantBloc, RestaurantState>(
      'emits [RestaurantLoading, RestaurantError] when LoadRestaurants fails',
      build: () {
        when(() => mockRepository.getRestaurants()).thenThrow(Exception('Network error'));
        return restaurantBloc;
      },
      act: (bloc) => bloc.add(LoadRestaurants()),
      expect: () => [
        RestaurantLoading(),
        RestaurantError(message: 'Failed to load restaurants'),
      ],
    );
  });
}