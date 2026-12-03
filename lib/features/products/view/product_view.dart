import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/products/viewmodel/product_viewmodel.dart';
import 'package:mvvm_arc/features/products/widgets/product_card.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_sizes.dart';



class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),

      body: Consumer<ProductViewModel>(
        builder: (context, viewModel, child) {

          // Loading state
          if (viewModel.isLoading &&
              viewModel.products.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Error state
          if (viewModel.error != null &&
              viewModel.products.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.cloud_off_outlined,
                    size: 48,
                  ),

                  const SizedBox(height: AppSizes.md),

                  Text(viewModel.error!),

                  const SizedBox(height: AppSizes.md),

                  ElevatedButton(
                    onPressed: viewModel.fetchProducts,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Empty state
          if (viewModel.products.isEmpty) {
            return Center(
              child: TextButton(
                onPressed: viewModel.fetchProducts,
                child: const Text(
                  'No products found. Tap to refresh.',
                ),
              ),
            );
          }

          // Success state
          return Column(
            children: [
              if (viewModel.error != null)
                Padding(
                  padding: const EdgeInsets.all(AppSizes.sm),
                  child: Text(viewModel.error!),
                ),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: viewModel.fetchProducts,
                  child: GridView.builder(
                    physics:
                        const AlwaysScrollableScrollPhysics(),

                    padding: const EdgeInsets.all(
                      AppSizes.md,
                    ),

                    itemCount: viewModel.products.length,

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: AppSizes.sm,
                      mainAxisSpacing: AppSizes.sm,
                      childAspectRatio: 0.62,
                    ),

                    itemBuilder: (context, index) {
                      final product =
                          viewModel.products[index];

                      return ProductCard(
                        product: product,

                        onTap: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (_) =>
                          //         ProductDetailsView(
                          //       product: product,
                          //     ),
                          //   ),
                          // );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}