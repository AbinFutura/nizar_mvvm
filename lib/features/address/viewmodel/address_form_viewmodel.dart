import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/address/model/address_model.dart';

class AddressFormViewmodel extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final labelController = TextEditingController();
  final streetController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final pinController = TextEditingController();

  final int? addressKey;

  AddressFormViewmodel({this.addressKey, AddressModel? address}) {
    labelController.text = address?.label ?? "";
    streetController.text = address?.street ?? "";
    cityController.text = address?.city ?? "";
    stateController.text = address?.state ?? "";
    pinController.text = address?.pinCode ?? "";
  }

  bool get isEditing => addressKey != null;

  AddressModel getAddress() {
    return AddressModel(
      label: labelController.text.trim(),
      street: streetController.text.trim(),
      city: cityController.text.trim(),
      state: stateController.text.trim(),
      pinCode: pinController.text.trim(),
    );
  }

  @override
  void dispose() {
    labelController.dispose();
    streetController.dispose();
    cityController.dispose();
    stateController.dispose();
    pinController.dispose();
    super.dispose();
  }
}
