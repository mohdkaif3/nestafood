import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/mock_order_repository.dart';
import '../../../data/repositories/order_repository.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../../../../data/models/order_model.dart';
import '../bloc/order_state.dart';

class DeliveryEstimationWidget extends StatelessWidget {
  final Order order;

  const DeliveryEstimationWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrderBloc(
        repository: MockOrderRepository(),// You'll need to create this
      )..add(TrackOrder(order.id)),
      child: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          if (state is OrderTracked) {
            return _buildDeliveryInfo(state);
          } else if (state is OrderError) {
            return _buildErrorState(state.message);
          }
          return _buildLoadingState();
        },
      ),
    );
  }

  Widget _buildDeliveryInfo(OrderTracked state) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Delivery Status',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildStatusIndicator(state.status),
            const SizedBox(height: 16),
            _buildEstimationTime(state.estimatedMinutes),
            const SizedBox(height: 8),
            _buildProgressBar(state.status),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIndicator(String status) {
    final statusConfig = {
      'confirmed': {'color': Colors.blue, 'text': 'Order Confirmed'},
      'preparing': {'color': Colors.orange, 'text': 'Preparing Your Food'},
      'onTheWay': {'color': Colors.purple, 'text': 'On the Way'},
      'delivered': {'color': Colors.green, 'text': 'Delivered'},
    };

    final config = statusConfig[status] ?? statusConfig['confirmed']!;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: config['color'] as Color,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.restaurant, color: Colors.white, size: 16),
        ),
        const SizedBox(width: 12),
        Text(
          config['text'] as String,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: config['color'] as Color,
          ),
        ),
      ],
    );
  }

  Widget _buildEstimationTime(int minutes) {
    final deliveryTime = DateTime.now().add(Duration(minutes: minutes));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Estimated delivery: ${deliveryTime.hour}:${deliveryTime.minute.toString().padLeft(2, '0')}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'In approximately $minutes minutes',
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar(String status) {
    final progress = {
      'confirmed': 0.25,
      'preparing': 0.5,
      'onTheWay': 0.75,
      'delivered': 1.0,
    }[status] ?? 0.25;

    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(
            progress == 1.0 ? Colors.green : Colors.blue,
          ),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 8),
        Text(
          '${(progress * 100).toInt()}% complete',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 16),
            Text('Tracking your order...'),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Card(
      color: Colors.red[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.error, color: Colors.red),
            const SizedBox(height: 8),
            Text('Unable to track order: $message'),
          ],
        ),
      ),
    );
  }
}