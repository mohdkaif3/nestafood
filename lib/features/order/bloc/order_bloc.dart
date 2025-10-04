import 'package:flutter_bloc/flutter_bloc.dart';
import 'order_event.dart';
import 'order_state.dart';
import '../../../../data/models/order_model.dart';
import '../../../../data/repositories/order_repository.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository repository;

  OrderBloc({required this.repository}) : super(OrderInitial()) {
    on<TrackOrder>(_onTrackOrder);
    on<LoadOrderHistory>(_onLoadOrderHistory);
    on<CancelOrder>(_onCancelOrder);
  }

  void _onTrackOrder(TrackOrder event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    try {
      // Simulate API call to track order
      await Future.delayed(const Duration(seconds: 1));

      // Mock order tracking data
      const orderStatus = 'preparing';
      const estimatedMinutes = 25;

      // Get order details from repository
      final order = await repository.getOrderById(event.orderId);

      emit(OrderTracked(
        order: order,
        status: orderStatus,
        estimatedMinutes: estimatedMinutes,
      ));
    } catch (e) {
      emit(OrderError(message: 'Failed to track order: ${e.toString()}'));
    }
  }

  void _onLoadOrderHistory(LoadOrderHistory event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    try {
      final orders = await repository.getOrderHistory();
      emit(OrderHistoryLoaded(orders: orders));
    } catch (e) {
      emit(OrderError(message: 'Failed to load order history'));
    }
  }

  void _onCancelOrder(CancelOrder event, Emitter<OrderState> emit) async {
    emit(OrderLoading());
    try {
      await repository.cancelOrder(event.orderId);

      add(LoadOrderHistory());
    } catch (e) {
      emit(OrderError(message: 'Failed to cancel order'));
    }
  }
}