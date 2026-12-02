import 'package:hive_ce/hive.dart';

class HiveService<T> {
  final Box<T> box;

  HiveService(this.box);

  //CRUD

  //Create
  Future<void> add(T value) async {
    await box.add(value);
  }

  //Read
  Map<dynamic, T> getAll() {
    return box.toMap();
  }

  //get a single data
  T? get(int key) {
    return box.get(key);
  }

  //update
  Future<void> update(int key, T value) async {
    await box.put(key, value);
  }

  //delete
  Future<void> delete(int key) async {
    await box.delete(key);
  }
}
