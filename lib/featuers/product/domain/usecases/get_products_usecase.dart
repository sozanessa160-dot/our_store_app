import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/error/failures.dart';
import 'package:store_app/featuers/product/domain/entities/product.dart';
import 'package:store_app/featuers/product/domain/repositories/storeRepository.dart';

@lazySingleton
class GetProductsUsecase {
  final StoreRepository repository;
  GetProductsUsecase(this.repository);
  //
  Future<Either<Failure, List<Product>>> call() async {
    return await repository.getProduct();
  }
}
