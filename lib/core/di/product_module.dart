import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class ProductModule {
  @lazySingleton
  Dio get dio => Dio();
}
