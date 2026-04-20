// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:di_practice/framework/controller/home/home_controller.dart'
    as _i217;
import 'package:di_practice/framework/repository/contract/task_contract.dart'
    as _i721;
import 'package:di_practice/framework/repository/repository/task_repository.dart'
    as _i577;
import 'package:di_practice/framework/repository/task/task_model.dart' as _i68;
import 'package:di_practice/framework/utils/objectbox_setup/objectbox_setup.dart'
    as _i250;
import 'package:di_practice/objectbox.g.dart' as _i927;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final objectBoxModule = _$ObjectBoxModule();
    await gh.singletonAsync<_i927.Store>(
      () => objectBoxModule.store,
      preResolve: true,
    );
    gh.singleton<_i927.Box<_i68.TaskModel>>(
      () => objectBoxModule.taskBox(gh<_i927.Store>()),
    );
    gh.lazySingleton<_i721.TaskContract>(
      () => _i577.TaskRepository(gh<_i927.Box<_i68.TaskModel>>()),
    );
    gh.factory<_i217.HomeController>(
      () => _i217.HomeController(gh<_i721.TaskContract>()),
    );
    return this;
  }
}

class _$ObjectBoxModule extends _i250.ObjectBoxModule {}
