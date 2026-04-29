import 'package:equatable/equatable.dart';
import 'package:store_app/featuers/product/domain/entities/product.dart';

abstract class StoreState extends Equatable {
  const StoreState();

  @override
  List<Object?> get props => [];
}

//
class StoreInitialState extends StoreState {}

//
class StoreLoadingState extends StoreState {}

//
class StoreSuccessState extends StoreState {
  final List<Product> products;
  const StoreSuccessState(this.products);
  @override
  List<Object?> get props => [products];
}

//
class StoreErrorState extends StoreState {
  final String message;
  const StoreErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
