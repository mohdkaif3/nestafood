import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/services/navigation_service.dart';
import 'core/themes/app_theme.dart';
import 'data/models/order_model.dart';
import 'data/models/restaurant_model.dart';
import 'data/repositories/restaurant_repository.dart';
import 'features/cart/bloc/cart_bloc.dart';
import 'features/cart/pages/cart_page.dart';
import 'features/checkout/pages/checkout_page.dart';
import 'features/menu/pages/restaurant_menu_page.dart';
import 'features/order/pages/order_confirmation_page.dart';
import 'features/restaurant/bloc/restaurant_bloc.dart';
import 'features/restaurant/bloc/restaurant_event.dart';
import 'features/restaurant/pages/restaurant_list_page.dart';

void main() {
  // Assuming MockRestaurantRepository is correctly defined elsewhere
  // and all imported files are available.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<RestaurantRepository>(
      // MockRestaurantRepository needs to be implemented or imported
      create: (context) => MockRestaurantRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => CartBloc()),
          BlocProvider(
            create: (context) => RestaurantBloc(
              repository: RepositoryProvider.of<RestaurantRepository>(context),
            )..add(LoadRestaurants()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Food Ordering App',
          theme: AppTheme.lightTheme,
          navigatorKey: NavigationService.navigatorKey,
          routes: {
            '/': (context) => const RestaurantListPage(),
            '/menu': (context) {
              final restaurantId = ModalRoute.of(context)!.settings.arguments as String;
              return RestaurantMenuPage(restaurantId: restaurantId);
            },
            // 🚨 FIX: Pass the required Restaurant object to CartPage
            '/cart': (context) {
              // The calling page (e.g., RestaurantMenuPage) must pass the
              // Restaurant object as an argument.
              final restaurant = ModalRoute.of(context)!.settings.arguments as Restaurant;
              return CartPage(restaurant: restaurant);
            },
            '/checkout': (context) {
              final restaurant = ModalRoute.of(context)!.settings.arguments as Restaurant;
              return CheckoutPage(restaurant: restaurant);
            },
            '/order': (context) {
              final order = ModalRoute.of(context)!.settings.arguments as Order;
              return OrderConfirmationPage(order: order);
            }
          },
        ),
      ),
    );
  }
}