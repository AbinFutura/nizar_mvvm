import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/features/settings/viewmodel/theme_view_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('MVVM App'),
        actions: [
          Consumer<ThemeViewModel>(
            builder: (context, vm, child) {
              return IconButton(
                onPressed: () {
                  vm.toggleTheme(!vm.isDark);
                },
                icon: Icon(vm.isDark ? Icons.light_mode : Icons.dark_mode),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.screenPadding),
        child: Column(
          spacing: AppSizes.sm,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Welcome Back', style: theme.textTheme.headlineLarge),
            Text('Build something today.', style: theme.textTheme.bodyMedium),
            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email),
              ),
            ),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                prefixIcon: Icon(Icons.lock_clock),
              ),
            ),
            ElevatedButton(onPressed: () {}, child: Text('Continue')),
            OutlinedButton(onPressed: () {}, child: Text('Cancel')),
            Card(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.md),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Application settings',
                      style: theme.textTheme.titleLarge,
                    ),
                    Consumer<ThemeViewModel>(
                      builder: (context, vm, child) {
                        return SwitchListTile(
                          title: Text("Dark theme"),
                          value: vm.isDark,
                          onChanged: vm.toggleTheme,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {},
      child: Icon(Icons.add),
      ),
    );
  }
}
