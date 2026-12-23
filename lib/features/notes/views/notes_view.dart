import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_view_model.dart';
import 'package:mvvm_arc/features/notes/model/note_model.dart';
import 'package:mvvm_arc/features/notes/viemodels/note_form_viewmodel.dart';
import 'package:mvvm_arc/features/notes/viemodels/note_viewmodel.dart';
import 'package:mvvm_arc/features/notes/views/note_form_view.dart';
import 'package:mvvm_arc/features/notes/widgets/note_card.dart';
import 'package:provider/provider.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  //Delete confirmation dialog
  Future<void> showDeleteDialog(BuildContext context, NoteModel note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Note"),
          content: Text("Are you sure you want to delete this note ?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;
    final vm = context.read<NoteViewmodel>();
    final success = await vm.deleteNote(note.id);

    if (!context.mounted) return;
    if (!success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(vm.error ?? "Unable to delete")));
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NoteViewmodel>();
    final authVM = context.watch<AuthViewModel>();

    if (vm.isFormOpen) {
      return ChangeNotifierProvider<NoteFormViewmodel>(
        create: (context) => NoteFormViewmodel(vm.selectedNote),
        child: NoteFormView(),
      );
    }

    final isBusy = vm.isLoading || authVM.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text("My Notes"),
        actions: [
          IconButton(
            onPressed: isBusy
                ? null
                : () async {
                    final success = await authVM.logout();
                    if (!context.mounted) return;
                    if (!success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(authVM.error ?? "Unable to logout"),
                        ),
                      );
                    }
                  },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: isBusy ? null : vm.openAddForm,
        child: Icon(Icons.add),
      ),
      body: buildBody(context, vm, isBusy),
      // body: ,
    );
  }

  Widget buildBody(BuildContext context, NoteViewmodel vm, bool isBusy) {
    if (vm.isLoading && vm.notes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vm.error != null && vm.notes.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(vm.error!),
            ElevatedButton(onPressed: vm.fetchNotes, child: Text("Retry")),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: vm.fetchNotes,
      child: ListView.builder(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(AppSizes.md),
        itemCount: vm.notes.isEmpty ? 1 : vm.notes.length,

        itemBuilder: (context, index) {
          if (vm.notes.isEmpty) {
            return Center(child: Text("No notes yet"));
          }

          final note = vm.notes[index];

          return NoteCard(
            note: note,
            onEdit: isBusy ? null : () => vm.openEditForm(note),

            onDelete: isBusy ? null : () => showDeleteDialog(context, note),
          );
        },
      ),
    );
  }
}
