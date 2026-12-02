import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/features/dashboard/widgets/order_tile.dart';
import 'package:mvvm_arc/features/dashboard/widgets/stat_card.dart';

class DashboardContent extends StatelessWidget {
  final int columns;
  final double padding;
  const DashboardContent({
    super.key,
    required this.columns,
    required this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('OverView', style: theme.textTheme.headlineLarge),
          SizedBox(height: AppSizes.sm),
          Text(
            'Monitor your store performance.',
            style: theme.textTheme.bodyMedium,
          ),
          SizedBox(height: AppSizes.lg),
          LayoutBuilder(
            builder: (context, constraints) {
              int count = columns;
              if (constraints.maxWidth < 320) {
                count = 1;
              } else if (constraints.maxWidth < 720) {
                count = 2;
              }
              final cardWidth =
                  (constraints.maxHeight - AppSizes.md * (count - 1)) / count;

              return Wrap(
                spacing: AppSizes.md,
                runSpacing: AppSizes.md,
                children: [
                  SizedBox(
                    width: cardWidth,
                    child: StatCard(
                      title: 'Total Revenue',
                      value: "1234567 rs",
                      icon: Icons.account_balance,
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: StatCard(
                      title: 'Total Orders',
                      value: "20",
                      icon: Icons.shopping_cart_checkout,
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: StatCard(
                      title: 'Products',
                      value: "89",
                      icon: Icons.shopify,
                    ),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: StatCard(
                      title: 'Customers',
                      value: "350",
                      icon: Icons.group,
                    ),
                  ),
                  SizedBox(height: AppSizes.xl,),

                  Text('Recent orders', style: theme.textTheme.titleLarge,),
                  SizedBox(height: AppSizes.md,),
                  Card(
                    child: Column(
                      children: [
                        OrderTile(name: 'Iphone', orderId: 'OD78ER4', price: '85000', icon: Icons.phone),
                        Divider(),
                        OrderTile(name: 'T shirt', orderId: 'OD78ER5', price: '480', icon: Icons.shelves),
                        Divider(),
                        OrderTile(name: 'Watch', orderId: 'OD78ER6', price: '8500', icon: Icons.watch),
                        Divider(),
                        OrderTile(name: 'Shoes', orderId: 'OD78ER7', price: '5000', icon: Icons.snowshoeing_rounded),
                        Divider(),
                      ],
                    ),
                  )
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
