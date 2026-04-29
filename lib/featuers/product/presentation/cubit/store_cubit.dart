import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/error/failures.dart';
import 'package:store_app/featuers/product/domain/usecases/get_products_usecase.dart';
import 'package:store_app/featuers/product/presentation/cubit/store_state.dart';

@injectable
class StoreCubit extends Cubit<StoreState> {
  final GetProductsUsecase getProductsUsecase;
  StoreCubit(this.getProductsUsecase) : super(StoreInitialState());
  //
  Future<void> fetchProducts() async {
    emit(StoreLoadingState());
    final result = await getProductsUsecase();
    result.fold(
      (Failure) => emit(StoreErrorState(Failure.message)),
      (products) => emit(StoreSuccessState(products)),
    );
  }
}
