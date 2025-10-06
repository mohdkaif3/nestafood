import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafood/features/restaurant/bloc/restaurant_event.dart';
import 'package:nestafood/features/restaurant/bloc/restaurant_state.dart';
import '../../../data/models/restaurant_model.dart';
import '../../../data/repositories/restaurant_repository.dart';
// restaurant_bloc.dart
class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final RestaurantRepository repository;

  RestaurantBloc({required this.repository}) : super(RestaurantInitial()) {
    on<LoadRestaurants>(_onLoadRestaurants);
    on<FilterRestaurants>(_onFilterRestaurants);
    on<SearchRestaurants>(_onSearchRestaurants);
  }

  void _onLoadRestaurants(LoadRestaurants event, Emitter<RestaurantState> emit) async {
    emit(RestaurantLoading());
    try {
      final restaurants = await repository.getRestaurants();
      emit(RestaurantLoaded(
        allRestaurants: restaurants,
        filteredRestaurants: restaurants,
      ));
    } catch (e) {
      emit(RestaurantError(message: 'Failed to load restaurants'));
    }
  }

  void _onFilterRestaurants(FilterRestaurants event, Emitter<RestaurantState> emit) {
    if (state is RestaurantLoaded) {
      final currentState = state as RestaurantLoaded;

      List<Restaurant> filteredList = currentState.allRestaurants;

      // Apply cuisine filter
      if (event.cuisine.isNotEmpty && event.cuisine != 'All') {
        filteredList = filteredList.where((restaurant) {
          return restaurant.cuisine == event.cuisine;
        }).toList();
      }

      // Apply rating filter (you can extend this)
      if (event.minRating > 0) {
        filteredList = filteredList.where((restaurant) {
          return restaurant.rating >= event.minRating;
        }).toList();
      }

      emit(RestaurantLoaded(
        allRestaurants: currentState.allRestaurants,
        filteredRestaurants: filteredList,
        activeFilter: event.cuisine != 'All' ? event.cuisine : null,
      ));
    }
  }

  FutureOr<void> _onSearchRestaurants(SearchRestaurants event, Emitter<RestaurantState> emit) {
    // Implement search logic here
    // You can follow similar pattern as filter
  }
}