import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/restaurant_bloc.dart';
import '../bloc/restaurant_event.dart';
import '../bloc/restaurant_state.dart';
import '../widgets/error_retry_widget.dart';
import '../widgets/restaurant_grid_view.dart';
import '../widgets/restaurant_loading_shimmer.dart';

class RestaurantListPage extends StatelessWidget {
  const RestaurantListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurants'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search functionality
            },
          ),
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<RestaurantBloc, RestaurantState>(
            builder: (context, state) {
              String selectedCuisine = 'All';
              if (state is RestaurantLoaded && state.activeFilter != null) {
                selectedCuisine = state.activeFilter!;
              }

              return RestaurantFilters(
                selectedCuisine: selectedCuisine,
                onCuisineSelected: (cuisine) {
                  context.read<RestaurantBloc>().add(
                    FilterRestaurants(cuisine: cuisine),
                  );
                },
              );
            },
          ),
          Expanded(
            child: BlocBuilder<RestaurantBloc, RestaurantState>(
              builder: (context, state) {
                if (state is RestaurantLoading) {
                  return const RestaurantLoadingShimmer();
                } else if (state is RestaurantError) {
                  return ErrorRetryWidget(
                    message: state.message,
                    onRetry: () => context.read<RestaurantBloc>().add(LoadRestaurants()),
                  );
                } else if (state is RestaurantLoaded) {
                  return state.filteredRestaurants.isEmpty
                      ? const EmptyRestaurantsWidget()
                      : RestaurantGridView(restaurants: state.filteredRestaurants);
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}