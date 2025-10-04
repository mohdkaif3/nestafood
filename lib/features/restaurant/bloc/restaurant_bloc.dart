



import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafood/features/restaurant/bloc/restaurant_event.dart';
import 'package:nestafood/features/restaurant/bloc/restaurant_state.dart';

import '../../../data/repositories/restaurant_repository.dart';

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
      emit(RestaurantLoaded(restaurants: restaurants));
    } catch (e) {
      emit(RestaurantError(message: 'Failed to load restaurants'));
    }
  }

  void _onFilterRestaurants(FilterRestaurants event, Emitter<RestaurantState> emit) {
    // Filter logic
  }

  FutureOr<void> _onSearchRestaurants(SearchRestaurants event, Emitter<RestaurantState> emit) {
  }
}