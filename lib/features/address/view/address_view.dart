import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/features/address/model/address_model.dart';
import 'package:mvvm_arc/features/address/view/address_form_view.dart';
import 'package:mvvm_arc/features/address/viewmodel/address_form_viewmodel.dart';
import 'package:mvvm_arc/features/address/viewmodel/address_viewmodel.dart';
import 'package:mvvm_arc/features/address/widgets/address_card.dart';
import 'package:provider/provider.dart';

class AddressView extends StatelessWidget {
  const AddressView({super.key});

  void openAddressForm(
    BuildContext context, {
    int? addressKey,
    AddressModel? address,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider(
          create: (_) =>
              AddressFormViewmodel(addressKey: addressKey, address: address),
          child: AddressFormView(),
        ),
      ),
    );
  }

  Future<void> deleteAddress(BuildContext context, int key) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text("Delete address"),
          content: Text("Are you sure you want to delete this address"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    final vm = context.read<AddressViewmodel>();
    final success = await vm.deleteAddress(key);

    if (!context.mounted) return;
    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(vm.error ?? "Unable to delete address")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Addresses")),
      body: Consumer<AddressViewmodel>(
        builder: (context, vm, child) {
          final addresses = vm.addresses.entries.toList();
          if (addresses.isEmpty) {
            return const Center(child: Text("No saved addresses"));
          }
          return ListView.separated(
            itemBuilder: (context, index) {
              final entry = addresses[index];

              final key = entry.key as int;
              final address = entry.value;

              return AddressCard(
                key: ValueKey(key),
                address: address,
                onEdit: () {
                  if (vm.isLoading) return;

                  openAddressForm(context, address: address, addressKey: key);
                },
                onDelete: () {
                  if (vm.isLoading) return;
                  deleteAddress(context, key);
                },
              );
            },
            separatorBuilder: (context, index) {
              return Divider();
            },
            itemCount: addresses.length,
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.md),
          child: Consumer<AddressViewmodel>(
            builder: (context, vm, child) {
              return ElevatedButton.icon(
                onPressed: vm.isLoading ? null : () => openAddressForm(context),
                label: Text("Add New Address"),
                icon: Icon(Icons.add),
              );
            },
          ),
        ),
      ),
    );
  }
}
