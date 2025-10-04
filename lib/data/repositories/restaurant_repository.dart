import '../mock_data/mock_menu_items.dart';
import '../mock_data/mock_restaurants.dart';
import '../models/menu_item_model.dart';
import '../models/restaurant_model.dart';

abstract class RestaurantRepository {
  Future<List<Restaurant>> getRestaurants();
  Future<Restaurant> getRestaurantById(String id);
  Future<List<MenuItem>> getMenuByRestaurant(String restaurantId);
}

class MockRestaurantRepository implements RestaurantRepository {
  @override
  Future<List<Restaurant>> getRestaurants() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    return mockRestaurants;
  }

  @override
  Future<Restaurant> getRestaurantById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return mockRestaurants.firstWhere((restaurant) => restaurant.id == id);
  }

  @override
  Future<List<MenuItem>> getMenuByRestaurant(String restaurantId) async {
    await Future.delayed(const Duration(seconds: 1));
    return mockMenuItems.where((item) => item.restaurantId == restaurantId).toList();
  }
}