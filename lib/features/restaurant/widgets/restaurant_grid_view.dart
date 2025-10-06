import 'package:flutter/material.dart';
import 'package:nestafood/features/restaurant/widgets/restaurant_grid_item.dart';
import '../../../data/models/restaurant_model.dart';
import '../../menu/pages/restaurant_menu_page.dart';

class RestaurantGridView extends StatelessWidget {
  final List<Restaurant> restaurants;

  const RestaurantGridView({
    super.key,
    required this.restaurants,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: restaurants.length,
      itemBuilder: (context, index) {
        final restaurant = restaurants[index];
        return RestaurantGridItem(
          restaurant: restaurant,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => RestaurantMenuPage(
                  restaurantId: restaurant.id,
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _navigateToMenu(BuildContext context, Restaurant restaurant) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening ${restaurant.name} menu...'),
        duration: const Duration(milliseconds: 500),
      ),
    );

    // TODO: Implement navigation to menu page
    Navigator.pushNamed(
      context,
      '/menu',
      arguments: restaurant.id
    );
  }
}

// restaurant_filters.dart
class RestaurantFilters extends StatelessWidget {
  final String selectedCuisine;
  final ValueChanged<String> onCuisineSelected;

   RestaurantFilters({
    super.key,
    required this.selectedCuisine,
    required this.onCuisineSelected,
  });

  final List<String> cuisines = [
    'All',
    'American',
    'Italian',
    'Mexican',
    'Chinese',
    'Indian',
    'Japanese',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cuisines.length,
        itemBuilder: (context, index) {
          final cuisine = cuisines[index];
          final isSelected = cuisine == selectedCuisine;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(cuisine),
              selected: isSelected,
              onSelected: (selected) {
                onCuisineSelected(selected ? cuisine : 'All');
              },
              backgroundColor: Colors.grey[100],
              selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
              labelStyle: TextStyle(
                color: isSelected ? Theme.of(context).primaryColor : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: StadiumBorder(
                side: BorderSide(
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Colors.grey[300]!,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class EmptyRestaurantsWidget extends StatelessWidget {
  const EmptyRestaurantsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.restaurant_menu,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No restaurants found',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filters or search',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}