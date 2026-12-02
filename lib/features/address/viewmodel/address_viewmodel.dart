import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/address/model/address_model.dart';
import 'package:mvvm_arc/features/address/repositories/address_repository.dart';

class AddressViewmodel extends ChangeNotifier {
  final AddressRepository repo;

  AddressViewmodel(this.repo) {
    loadAdderesses();
  }

  Map<dynamic, AddressModel> addresses = {};

  bool isLoading = false;

  String? error;

  //read
  void loadAdderesses() {
    addresses = repo.getAddresses();
    notifyListeners();
  }

  //create
  Future<bool> addAddress(AddressModel address) async {
    if (isLoading) return false;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await repo.addAddress(address);

      addresses = repo.getAddresses();

      return true;
    } catch (e) {
      error = "Unable to save address";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //update
  Future<bool> updateAddress(int key, AddressModel address) async {
    if (isLoading) return false;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await repo.updateAdresses(key, address);

      addresses = repo.getAddresses();

      return true;
    } catch (e) {
      error = 'Unable to update address';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //delete
  Future<bool> deleteAddress(int key) async {
    if (isLoading) return false;
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await repo.deleteAddress(key);
      addresses = repo.getAddresses();
      return true;
    } catch (e) {
      error = "Unable to delete address";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
