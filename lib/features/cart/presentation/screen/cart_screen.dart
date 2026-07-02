import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecomerceapp/dependency_injection/injection.dart';
import 'package:ecomerceapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecomerceapp/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecomerceapp/features/cart/presentation/bloc/cart_state.dart';
import 'package:ecomerceapp/router/route_names.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CartBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cart'),
        ),
        body: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is CartLoaded) {
              return ListView.builder(
                itemCount: state.item.length,
                itemBuilder: (context, index) {
                  final item = state.item[index];
                  return ListTile(
                    title: Text(item.productName),
                    subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
                    trailing: Text('Qty: ${item.quantity}'),
                  );
                },
              );
            }
            return const Center(child: Text('Error loading cart'));
          },
        ),
      ),
    );
  }
}




