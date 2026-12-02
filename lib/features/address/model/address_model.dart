import 'package:hive_ce/hive.dart';

part 'address_model.g.dart';

@HiveType(typeId: 0)
class AddressModel {
  @HiveField(0)
  final String label;

  @HiveField(1)
  final String street;
  @HiveField(2)
  final String city;
  @HiveField(3)
  final String state;
  @HiveField(4)
  final String pinCode;

  AddressModel({
    required this.label,
    required this.street,
    required this.city,
    required this.state,
    required this.pinCode,
  });
}
