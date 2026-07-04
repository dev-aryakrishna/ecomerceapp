import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ecomerceapp/dependency_injection/injection.dart';
import 'package:ecomerceapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecomerceapp/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecomerceapp/features/cart/presentation/bloc/cart_state.dart';
import 'package:ecomerceapp/features/orders/domain/entities/order_entity.dart';
import 'package:ecomerceapp/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:ecomerceapp/features/orders/presentation/bloc/orders_event.dart';
import 'package:ecomerceapp/features/orders/presentation/bloc/orders_state.dart';
import 'package:ecomerceapp/core/utils/notification_service.dart';
import 'package:ecomerceapp/router/route_names.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OrdersBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: BlocConsumer<OrdersBloc, OrdersState>(
          listener: (context, state) async {
            if (state is OrderCreated) {
              // Clear cart
              context.read<CartBloc>().add(ClearCartRequested());
              // Show notification
              await sl<NotificationService>().showOrderSuccessNotification(
                orderId: DateTime.now().millisecondsSinceEpoch.toString(),
                totalAmount: 0,
              );
              // Navigate to orders
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Order placed successfully! 🎉')),
              );
              context.go(RouteNames.orders);
            } else if (state is OrdersError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, ordersState) {
            return BlocBuilder<CartBloc, CartState>(
              builder: (context, cartState) {
                if (cartState is CartLoaded) {
                  return Column(
                    children: [
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            const Text(
                              'Order Summary',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ...cartState.item.map(
                              (item) => ListTile(
                                leading: Image.network(
                                  item.productImage,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                                title: Text(item.productName),
                                subtitle: Text('Qty: ${item.quantity}'),
                                trailing: Text(
                                  '\$${item.totalPrice.toStringAsFixed(2)}',
                                ),
                              ),
                            ),
                            const Divider(height: 32),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total:',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '\$${cartState.totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.purple,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: ordersState is OrdersLoading
                            ? const CircularProgressIndicator()
                            : ElevatedButton(
                                onPressed: () {
                                  final order = OrderEntity(
                                    orderId: DateTime.now()
                                        .millisecondsSinceEpoch
                                        .toString(),
                                    products: cartState.item
                                        .map((item) => {
                                              'productId': item.productId,
                                              'productName': item.productName,
                                              'price': item.price,
                                              'quantity': item.quantity,
                                            })
                                        .toList(),
                                    totalAmount: cartState.totalPrice,
                                    orderDate:
                                        DateTime.now().toIso8601String(),
                                    orderStatus: 'pending',
                                  );
                                  context.read<OrdersBloc>().add(
                                        CreateOrderRequested(order),
                                      );
                                },
                                child: const Text('Place Order'),
                              ),
                      ),
                    ],
                  );
                } else if (cartState is CartEmpty) {
                  return const Center(child: Text('Your cart is empty!'));
                }
                return const Center(child: CircularProgressIndicator());
              },
            );
          },
        ),
      ),
    );
  }
}