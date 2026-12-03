
import 'package:mvvm_arc/core/constants/api_endpoints.dart';
import 'package:mvvm_arc/core/network/dio_client.dart';
import 'package:mvvm_arc/features/products/model/product_model.dart';

class ProductService {
  final DioClient dioClient;

  ProductService(this.dioClient);

  Future<List<ProductModel>> getProducts() async {
    final response = await dioClient.get(ApiEndpoints.products);

    final List data = response.data; //json

    List<ProductModel> products = [];

    for (var item in data) {
      products.add(ProductModel.fromJson(item));
    }

    return products;
  }
}
