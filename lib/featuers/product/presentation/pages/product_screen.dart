import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/di/injection.dart'; 
import '../cubit/store_cubit.dart';
import '../cubit/store_state.dart';
import '../widgets/product_cart.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF1A5276);

    return BlocProvider(
      create: (context) => getiIt<StoreCubit>()..fetchProducts(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F4F8),
        appBar: AppBar(
          title: const Text("Our Store"),
          backgroundColor: Colors.white,
          foregroundColor: primaryBlue,
          elevation: 0,
        ),
        body: BlocBuilder<StoreCubit, StoreState>(
          builder: (context, state) {
            if (state is StoreLoadingState) {
              return const Center(child: CircularProgressIndicator(color: primaryBlue));
            } else if (state is StoreSuccessState) {
              return GridView.builder(
                padding: const EdgeInsets.all(10),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: state.products.length,
                itemBuilder: (context, index) {
                  return ProductCard(product: state.products[index]);
                },
              );
            }
            return const Center(child: Text("Error loading products"));
          },
        ),
      ),
    );
  }
}