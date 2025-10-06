// restaurant_state.dart
import 'package:equatable/equatable.dart';

import '../../../data/models/restaurant_model.dart';

abstract class RestaurantState extends Equatable {
  const RestaurantState();

  @override
  List<Object> get props => [];
}

class RestaurantInitial extends RestaurantState {}

class RestaurantLoading extends RestaurantState {}

class RestaurantLoaded extends RestaurantState {
  final List<Restaurant> allRestaurants; // Keep original list
  final List<Restaurant> filteredRestaurants; // Display filtered list
  final String? activeFilter; // Track active filter

  const RestaurantLoaded({
    required this.allRestaurants,
    required this.filteredRestaurants,
    this.activeFilter,
  });

  @override
  List<Object> get props => [allRestaurants, filteredRestaurants, activeFilter ?? ''];
}

class RestaurantError extends RestaurantState {
  final String message;

  const RestaurantError({required this.message});

  @override
  List<Object> get props => [message];
}