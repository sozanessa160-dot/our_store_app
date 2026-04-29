import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/error/failures.dart';
import 'package:store_app/featuers/product/data/datasources/store_remotedatasource.dart';
import 'package:store_app/featuers/product/domain/entities/product.dart';
import 'package:store_app/featuers/product/domain/repositories/storeRepository.dart';

@LazySingleton(as: StoreRepository)
class StoreRepositoryImpl implements StoreRepository {
  final StoreRemotedatasource remotedatasource;
  StoreRepositoryImpl(this.remotedatasource);
  @override
  Future<Either<Failure, List<Product>>> getProduct() async {
    try {
      final remoteProducts = await remotedatasource.getProduct();
      return Right(remoteProducts);
    } catch (e) {
      return left(ServerFailure("oops it is Error Server "));
    }
  }
}
