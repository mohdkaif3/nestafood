import 'package:equatable/equatable.dart';

abstract class RestaurantEvent extends Equatable {
  const RestaurantEvent();

  @override
  List<Object> get props => [];
}

class LoadRestaurants extends RestaurantEvent {}
class FilterRestaurants extends RestaurantEvent {
  final String cuisine;
  final double minRating;

  const FilterRestaurants({this.cuisine = '', this.minRating = 0.0});
}
class SearchRestaurants extends RestaurantEvent {
  final String query;

  const SearchRestaurants(this.query);
}