import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/core/utils/validators.dart';
import 'package:mvvm_arc/features/notes/viemodels/note_form_viewmodel.dart';
import 'package:mvvm_arc/features/notes/viemodels/note_viewmodel.dart';
import 'package:provider/provider.dart';

class NoteFormView extends StatelessWidget {
  const NoteFormView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NoteViewmodel>();

    final formVM = context.read<NoteFormViewmodel>();

    final isEditing = formVM.note != null;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !vm.isLoading) {
          vm.closeForm();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? "Edit Note" : "Create Note"),
          leading: IconButton(
            onPressed: vm.isLoading ? null : vm.closeForm,
            icon: Icon(Icons.arrow_back),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSizes.md),
            child: Form(
              key: formVM.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: formVM.titleController,
                    enabled: !vm.isLoading,
                    maxLength: 160,
                    decoration: InputDecoration(labelText: "Title"),
                    validator: Validators.noteTitle,
                  ),
                  SizedBox(height: AppSizes.md),
                  TextFormField(
                    controller: formVM.bodyController,
                    enabled: !vm.isLoading,
                    maxLines: 6,
                    maxLength: 2000,
                    decoration: InputDecoration(labelText: "Description"),
                    validator: Validators.noteBody,
                  ),
                  SizedBox(height: AppSizes.md),
                  ElevatedButton(
                    onPressed: vm.isLoading
                        ? null
                        : () async {
                            if (!formVM.formKey.currentState!.validate()) {
                              return;
                            }
                            final request = formVM.createRequest();
                            final bool success;
                            if (isEditing) {
                              success = await vm.updateNote(
                                formVM.note!.id,
                                request,
                              );
                            } else {
                              success = await vm.createNote(request);
                            }
                            if (!context.mounted) return;

                            if (success) {
                              vm.closeForm();
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    vm.error ?? "Something went wrong",
                                  ),
                                ),
                              );
                            }
                          },
                    child: Text(vm.isLoading ? "Saving..."
                    : isEditing ? 'Update Note'
                        : "Save Note"
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
