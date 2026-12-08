import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_form_view_model.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_view_model.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/validators.dart';


class SignupView extends StatelessWidget {
  const SignupView({super.key});

  Future<void> signup(BuildContext context) async {
    final formVM = context.read<AuthFormViewModel>();
    final authVM = context.read<AuthViewModel>();

    if (!formVM.formKey.currentState!.validate()) {
      return;
    }

    final success = await authVM.signup(
      formVM.createRequest(),
    );

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Account created successfully. Please login.',
          ),
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authVM.error ?? 'Unable to create account',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final formVM = context.read<AuthFormViewModel>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.lg),
          child: Form(
            key: formVM.formKey,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSizes.xl),

                Icon(
                  Icons.person_add_alt_1_outlined,
                  size: 64,
                  color: theme.colorScheme.primary,
                ),

                const SizedBox(height: AppSizes.lg),

                Text(
                  'Create your account',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium,
                ),

                const SizedBox(height: AppSizes.sm),

                const Text(
                  'Start organizing your notes',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: AppSizes.xl),

                TextFormField(
                  controller: formVM.emailController,
                  keyboardType:
                      TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: Validators.email,
                ),

                const SizedBox(height: AppSizes.md),

                Consumer<AuthFormViewModel>(
                  builder: (context, viewModel, child) {
                    return TextFormField(
                      controller:
                          viewModel.passwordController,
                      obscureText:
                          viewModel.obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon:
                            const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: viewModel
                              .togglePasswordVisibility,
                          icon: Icon(
                            viewModel.obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                        ),
                      ),
                      validator: Validators.password,
                    );
                  },
                ),

                const SizedBox(height: AppSizes.lg),

                Consumer<AuthViewModel>(
                  builder: (context, viewModel, child) {
                    return ElevatedButton(
                      onPressed: viewModel.isLoading
                          ? null
                          : () => signup(context),
                      child: viewModel.isLoading
                          ? const Text('Creating account...')
                          : const Text('Create Account'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}