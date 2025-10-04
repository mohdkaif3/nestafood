import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/restaurant_repository.dart';
import '../bloc/menu_bloc.dart';
import '../bloc/menu_event.dart';
import '../bloc/menu_state.dart';
import '../widgets/restaurant_header.dart';
import '../widgets/menu_search_bar.dart';
import '../widgets/menu_category_tabs.dart';
import '../widgets/menu_items_grid.dart';
import '../widgets/cart_summary_bar.dart';

class RestaurantMenuPage extends StatelessWidget {
  final String restaurantId;

  const RestaurantMenuPage({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MenuBloc(
        restaurantRepository: RepositoryProvider.of<RestaurantRepository>(context),
      )..add(LoadMenu(restaurantId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menu'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: BlocBuilder<MenuBloc, MenuState>(
          builder: (context, state) {
            if (state is MenuLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is MenuError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    ElevatedButton(
                      onPressed: () => context.read<MenuBloc>().add(LoadMenu(restaurantId)),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            } else if (state is MenuLoaded) {
              return _buildMenuContent(context, state);
            }
            return const SizedBox(); // This might be causing the issue
          },
        ),
      ),
    );
  }

  Widget _buildMenuContent(BuildContext context, MenuLoaded state) {
    return Column(
      children: [
        // Make sure all widgets have proper constraints
        RestaurantHeader(restaurant: state.restaurant),
        const SizedBox(height: 8),
         MenuSearchBar(),
        const MenuCategoryTabs(),
        Expanded( // This ensures the grid takes available space
          child: MenuItemsGrid(menuItems: state.filteredItems),
        ),
        CartSummaryBar(cartItems: state.cartItems),
      ],
    );
  }
}