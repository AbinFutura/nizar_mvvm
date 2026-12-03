import 'package:mvvm_arc/features/products/model/product_model.dart';
import 'package:mvvm_arc/features/products/services/product_service.dart';

class ProductRepository {
  final ProductService service;

  ProductRepository(this.service);

  Future<List<ProductModel>> getProducts() async {
    return await service.getProducts();
  }
}
