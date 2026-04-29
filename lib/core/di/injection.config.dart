// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:store_app/core/di/product_module.dart' as _i391;
import 'package:store_app/core/network/dio_client.dart' as _i718;
import 'package:store_app/featuers/product/data/datasources/store_remotedatasource.dart'
    as _i527;
import 'package:store_app/featuers/product/data/repositories/store_repository_impl.dart'
    as _i1040;
import 'package:store_app/featuers/product/domain/repositories/storeRepository.dart'
    as _i994;
import 'package:store_app/featuers/product/domain/usecases/get_products_usecase.dart'
    as _i948;
import 'package:store_app/featuers/product/presentation/cubit/store_cubit.dart'
    as _i628;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final productModule = _$ProductModule();
    gh.lazySingleton<_i361.Dio>(() => productModule.dio);
    gh.lazySingleton<_i718.DioClient>(() => _i718.DioClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i527.StoreRemotedatasource>(
      () => _i527.StoreRemotedatasoursImpl(gh<_i718.DioClient>()),
    );
    gh.lazySingleton<_i994.StoreRepository>(
      () => _i1040.StoreRepositoryImpl(gh<_i527.StoreRemotedatasource>()),
    );
    gh.lazySingleton<_i948.GetProductsUsecase>(
      () => _i948.GetProductsUsecase(gh<_i994.StoreRepository>()),
    );
    gh.factory<_i628.StoreCubit>(
      () => _i628.StoreCubit(gh<_i948.GetProductsUsecase>()),
    );
    return this;
  }
}

class _$ProductModule extends _i391.ProductModule {}
