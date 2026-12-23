import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_form_view_model.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_view_model.dart';
import 'package:mvvm_arc/features/notes/repositories/note_repository.dart';
import 'package:mvvm_arc/features/notes/viemodels/note_viewmodel.dart';
import 'package:mvvm_arc/features/notes/views/notes_view.dart';
import 'package:provider/provider.dart';

import 'login_view.dart';
import 'auth_demo_view.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (context, viewModel, child) {
        // CHECKING SAVED SESSION
        if (viewModel.isRestoring) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // SESSION RESTORATION FAILED
        if (viewModel.restoreFailed) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    viewModel.error ?? 'Unable to restore session',
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: viewModel.isLoading
                        ? null
                        : viewModel.restoreSession,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        // USER IS AUTHENTICATED
        if (viewModel.isAuthenticated) {
          return ChangeNotifierProvider<NoteViewmodel>(
            key: ValueKey(viewModel.sessionVersion),
            create: (context) => NoteViewmodel(context.read<NoteRepository>()),
            child: NotesView(),
          );
        }
        
        // USER IS NOT AUTHENTICATED
        return ChangeNotifierProvider<AuthFormViewModel>(
          create: (_) => AuthFormViewModel(),
          child: const LoginView(),
        );
      },
    );
  }
}
