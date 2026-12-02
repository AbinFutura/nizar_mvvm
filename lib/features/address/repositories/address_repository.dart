import 'package:mvvm_arc/core/services/hive_service.dart';
import 'package:mvvm_arc/features/address/model/address_model.dart';

class AddressRepository {
  final HiveService<AddressModel> hiveService;

  AddressRepository(this.hiveService);

  Future<void> addAddress(AddressModel address) async {
    await hiveService.add(address);
  }

  Map<dynamic, AddressModel> getAddresses() {
    return hiveService.getAll();
  }

  Future<void> updateAdresses(int key, AddressModel address) async {
    await hiveService.update(key, address);
  }

  Future<void> deleteAddress(int key) async {
    await hiveService.delete(key);
  }
}
