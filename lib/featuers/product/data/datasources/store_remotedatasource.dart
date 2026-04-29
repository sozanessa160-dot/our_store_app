import 'package:injectable/injectable.dart';
import 'package:store_app/core/network/api_endpoints.dart';
import 'package:store_app/core/network/dio_client.dart';
import 'package:store_app/featuers/product/data/models/product_model.dart';

abstract class StoreRemotedatasource {
  Future<List<ProductModel>> getProduct();
}

@LazySingleton(as: StoreRemotedatasource)
class StoreRemotedatasoursImpl extends StoreRemotedatasource {
  final DioClient dioClient;
  StoreRemotedatasoursImpl(this.dioClient);
  @override
  Future<List<ProductModel>> getProduct() async {
    final response = await dioClient.dio.get(ApiEndpoints.products);
    if (response.statusCode == 200) {
      return (response.data as List)
          .map((json) => ProductModel.fromjson(json))
          .toList();
    } else {
      throw Exception();
    }
  }
}
