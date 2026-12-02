import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';
import 'package:mvvm_arc/features/address/model/address_model.dart';

class AddressCard extends StatelessWidget {
  final AddressModel address;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const AddressCard({
    super.key,
    required this.address,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(padding: EdgeInsets.all(AppSizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined,
              color: theme.colorScheme.primary,
              ),
              SizedBox(width: AppSizes.sm,),
              Expanded(child: Text(address.label,
              style: theme.textTheme.titleLarge,
              ))
            ],
          ),
          SizedBox(height: AppSizes.md,),
          Text(address.street),
          Text('${address.city},${address.state}'),
          Text('Pin : ${address.pinCode}'),
          const Divider(),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(onPressed: onEdit, label: Text("Edit"), 
            icon:Icon(Icons.edit_location_alt) ,),
            TextButton.icon(onPressed: onDelete, label: Text("Delete"), 
            icon:Icon(Icons.delete_outlined) ,
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.error
            ),
            ),
          ],
          )
        ],
      ),
      ),
    );
  }
}
