import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/core/utils/validators.dart';
import 'package:mvvm_arc/features/address/viewmodel/address_form_viewmodel.dart';
import 'package:mvvm_arc/features/address/viewmodel/address_viewmodel.dart';
import 'package:provider/provider.dart';

class AddressFormView extends StatelessWidget {
  const AddressFormView({super.key});

  Future<void> saveAddress(BuildContext context) async {
    final formViewModel = context.read<AddressFormViewmodel>();
    final addressViewModel = context.read<AddressViewmodel>();

    if (!formViewModel.formKey.currentState!.validate()) {
      return;
    }

    final address = formViewModel.getAddress();
    bool success;

    if (formViewModel.isEditing) {
      success = await addressViewModel.updateAddress(
        formViewModel.addressKey!,
        address,
      );
    } else {
      success = await addressViewModel.addAddress(address);
    }
    
    if (!context.mounted) return;

    if (success) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(addressViewModel.error ?? " Unable to save address"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final formViewModel = context.read<AddressFormViewmodel>();
    return Scaffold(
      appBar: AppBar(
        title: Text(formViewModel.isEditing ? 'Edit Adddress' : 'Add Address'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSizes.md),
          child: Form(
            key: formViewModel.formKey,
            child: Column(
              spacing: AppSizes.md,
              children: [
                TextFormField(
                  controller: formViewModel.labelController,
                  decoration: InputDecoration(labelText: "Address label"),
                  validator: Validators.requiredField,
                ),
                TextFormField(
                  controller: formViewModel.streetController,
                  decoration: InputDecoration(labelText: 'Street'),
                  validator: Validators.requiredField,
                ),
                TextFormField(
                  controller: formViewModel.cityController,
                  decoration: InputDecoration(labelText: 'City'),
                  validator: Validators.requiredField,
                ),
                TextFormField(
                  controller: formViewModel.stateController,
                  decoration: InputDecoration(labelText: 'State'),
                  validator: Validators.requiredField,
                ),
                TextFormField(
                  controller: formViewModel.pinController,
                  decoration: InputDecoration(labelText: 'PIN code'),
                  validator: Validators.pinCode,
                ),
                SizedBox(height: AppSizes.xs),
                Consumer<AddressViewmodel>(
                  builder: (context, vm, child) {
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: vm.isLoading
                            ? null
                            : () => saveAddress(context),
                        child: Text(
                          vm.isLoading
                              ? "Saving...."
                              : formViewModel.isEditing
                              ? 'Update address'
                              : 'Save address',
                        ),
                      ),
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
