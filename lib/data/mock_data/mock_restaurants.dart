import '../models/restaurant_model.dart';

List<Restaurant> mockRestaurants = [
  Restaurant(
    id: '1',
    name: 'Burger Palace',
    imageUrl: 'assets/images/burger_palace.jpg',
    rating: 4.5,
    cuisine: 'American',
    deliveryTime: '20-30',
    deliveryFee: 2.99,
    isOpen: true,
    address: '123 Main Street, Food City',
    description: 'Best burgers in town since 1995',
  ),
  Restaurant(
    id: '2',
    name: 'Pizza Heaven',
    imageUrl: 'assets/images/pizza_heaven.jpg',
    rating: 4.7,
    cuisine: 'Italian',
    deliveryTime: '25-35',
    deliveryFee: 1.99,
    isOpen: true,
    address: '456 Pizza Avenue, Food City',
    description: 'Authentic Italian pizzas made with love',
  ),
  // Add more mock restaurants...
];