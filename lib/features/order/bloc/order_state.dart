import 'package:equatable/equatable.dart';
import '../../../../data/models/order_model.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object> get props => [];
}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderTracked extends OrderState {
  final Order order;
  final String status;
  final int estimatedMinutes;

  const OrderTracked({
    required this.order,
    required this.status,
    required this.estimatedMinutes,
  });

  @override
  List<Object> get props => [order, status, estimatedMinutes];
}

class OrderHistoryLoaded extends OrderState {
  final List<Order> orders;

  const OrderHistoryLoaded({required this.orders});

  @override
  List<Object> get props => [orders];
}

class OrderError extends OrderState {
  final String message;

  const OrderError({required this.message});

  @override
  List<Object> get props => [message];
}