import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/settings/viewmodel/theme_view_model.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_sizes.dart';
class DashboardSidebar extends StatelessWidget {
  const DashboardSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 240,
      color: theme.colorScheme.surface,
      child: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.all(AppSizes.lg),
              child: Row(
                children: [
                  Icon(
                    Icons.storefront,
                    color: theme.colorScheme.primary,
                  ),

                  SizedBox(width: AppSizes.sm),

                  Text(
                    'Storely',
                    style: theme.textTheme.titleLarge,
                  ),
                ],
              ),
            ),

            Divider(),

            ListTile(
              leading: Icon(Icons.dashboard_outlined),
              title: Text('Dashboard'),
              selected: true,
              selectedTileColor:
                  theme.colorScheme.primaryContainer,
            ),

            ListTile(
              leading: Icon(Icons.inventory_2_outlined),
              title: Text('Products'),
              enabled: false,
            ),

            ListTile(
              leading: Icon(Icons.shopping_bag_outlined),
              title: Text('Orders'),
              enabled: false,
            ),

            ListTile(
              leading: Icon(Icons.people_outline),
              title: Text('Customers'),
              enabled: false,
            ),

            Divider(),

            Consumer<ThemeViewModel>(
              builder: (context, vm, child) {
                return SwitchListTile(
                  secondary: Icon(Icons.dark_mode_outlined),
                  title: Text('Dark Mode'),
                  value: vm.isDark,
                  onChanged: vm.toggleTheme,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}