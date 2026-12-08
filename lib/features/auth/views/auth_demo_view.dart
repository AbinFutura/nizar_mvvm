import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_view_model.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_sizes.dart';


class AuthDemoView extends StatelessWidget {
  const AuthDemoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Authenticated'),
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 80,
                    color: Colors.green,
                  ),

                  const SizedBox(height: AppSizes.md),

                  Text(
                    'Login Successful',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium,
                  ),

                  const SizedBox(height: AppSizes.sm),

                  const Text('You are authenticated'),

                  const SizedBox(height: AppSizes.lg),

                  ElevatedButton(
                    onPressed: viewModel.isLoading
                        ? null
                        : () async {
                            await viewModel.logout();
                          },
                    child: Text(
                      viewModel.isLoading
                          ? 'Logging out...'
                          : 'Logout',
                    ),
                  ),

                  if (viewModel.error != null)
                    Padding(
                      padding: const EdgeInsets.all(
                        AppSizes.sm,
                      ),
                      child: Text(
                        viewModel.error!,
                        style: TextStyle(
                          color: Theme.of(context)
                              .colorScheme
                              .error,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}