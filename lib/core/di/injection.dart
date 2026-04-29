import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection.config.dart';

final getiIt = GetIt.instance;
@injectableInit
void configureDependencies() => getiIt.init();
