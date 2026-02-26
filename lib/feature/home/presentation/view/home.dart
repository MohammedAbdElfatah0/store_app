import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/feature/home/presentation/cubit/product_cubit.dart';

import '../widget/custom_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit(Dio())..getProduct(),
      child: SafeArea(
        child: Scaffold(
          
          body: BlocBuilder<ProductCubit, ProductStatus>(
            builder: (context, state) {
              // 🔹 Loading
              if (state is ProductLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              // 🔹 Failure
              else if (state is ProductFailure) {
                return Center(
                  child: Image.asset('assets/images/fixing_bugs.png'),
                );
              }
              // 🔹 Success
              else if (state is ProductLoaded) {
                final products = state.products;
        
                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // عدد الأعمدة
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 15,
                    childAspectRatio: 1 / 1.5,
                  ),
                  itemBuilder: (context, index) {
                    return CustomCard(product: products[index]);
                  },
                );
              }
        
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
