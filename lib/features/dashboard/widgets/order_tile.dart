import 'package:flutter/material.dart';

class OrderTile
 extends StatelessWidget {
  final String name;
  final String orderId;
  final String price;
  final IconData icon;
  const OrderTile
  ({
    super.key,
    required this.name,
    required this.orderId,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
        child: Icon(icon),
      ),
      title: Text(name, style: theme.textTheme.titleMedium,),
      subtitle: Text(orderId),
      trailing: Text(price, style: theme.textTheme.bodyMedium,),
    );
  }
}
