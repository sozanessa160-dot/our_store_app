import 'package:dartz/dartz.dart';
import 'package:store_app/core/error/failures.dart';
import 'package:store_app/featuers/product/domain/entities/product.dart';

abstract class StoreRepository {
  Future<Either<Failure, List<Product>>> getProduct();
}
