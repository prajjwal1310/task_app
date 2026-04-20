import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:di_practice/framework/di/injectors.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => getIt.init();