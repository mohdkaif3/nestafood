import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/services/navigation_service.dart';
import 'core/themes/app_theme.dart';
import 'data/repositories/restaurant_repository.dart';
import 'features/cart/pages/cart_page.dart';
import 'features/checkout/pages/checkout_page.dart';
import 'features/menu/pages/restaurant_menu_page.dart';
import 'features/order/pages/order_confirmation_page.dart';
import 'features/restaurant/bloc/restaurant_bloc.dart';
import 'features/restaurant/bloc/restaurant_event.dart';
import 'features/restaurant/pages/restaurant_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => RestaurantBloc(
            repository: MockRestaurantRepository(),
          )..add(LoadRestaurants()),
        ),
      ],
      child: MaterialApp(
        title: 'Food Ordering App',
        theme: AppTheme.lightTheme,
        navigatorKey: NavigationService.navigatorKey,
        routes: {
          '/': (context) => const RestaurantListPage(),
          '/menu': (context) {
            // Get restaurantId from route arguments
            final restaurantId = ModalRoute.of(context)!.settings.arguments as String;
            return RestaurantMenuPage(restaurantId: restaurantId);
          },
          '/cart': (context) => const CartPage(),
          '/checkout': (context) => const CheckoutPage(),
             },
      ),
    );
  }
}