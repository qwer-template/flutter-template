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
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../data/infrastructure/repository/AgreementRepositoryImpl.dart'
    as _i103;
import '../data/infrastructure/repository/CarouselRepositoryImpl.dart' as _i178;
import '../data/infrastructure/repository/FeedbackRepositoryImpl.dart' as _i129;
import '../data/infrastructure/repository/TodoRepositoryImpl.dart' as _i572;
import '../data/source/local/database/app_database.dart' as _i1032;
import '../data/source/local/database/dao/todo_item_dao.dart' as _i589;
import '../data/source/local/preferences/app_preferences_data_source.dart'
    as _i426;
import '../data/source/remote/api/up_app_manage_service.dart' as _i1073;
import '../domain/repository/agreement_repository.dart' as _i384;
import '../domain/repository/carousel_repository.dart' as _i934;
import '../domain/repository/feedback_repository.dart' as _i761;
import '../domain/repository/todo_repository.dart' as _i806;
import '../domain/usecase/agreement/AgreeAgreementUseCase.dart' as _i413;
import '../domain/usecase/agreement/CheckAgreementUseCase.dart' as _i270;
import '../domain/usecase/agreement/GetAgreementUseCase.dart' as _i379;
import '../domain/usecase/carousel/GetCarouselListUseCase.dart' as _i88;
import '../domain/usecase/feedback/CreateFeedbackUseCase.dart' as _i452;
import '../domain/usecase/todo/CreateTodoUseCase.dart' as _i283;
import '../domain/usecase/todo/DeleteTodoUseCase.dart' as _i761;
import '../domain/usecase/todo/GetTodosUseCase.dart' as _i414;
import '../domain/usecase/todo/ToggleTodoUseCase.dart' as _i288;
import '../presentation/state/agreement_comparison.dart' as _i27;
import '../presentation/state/todo_list_notifier.dart' as _i768;
import '../presentation/viewmodel/agreement_viewmodel.dart' as _i769;
import 'app_module.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => appModule.provideSharedPreferences(),
      preResolve: true,
    );
    gh.lazySingleton<_i1032.AppDatabase>(() => appModule.provideAppDatabase());
    gh.lazySingleton<String>(
      () => appModule.applicationId,
      instanceName: 'applicationId',
    );
    gh.lazySingleton<String>(() => appModule.baseUrl, instanceName: 'baseUrl');
    gh.lazySingleton<_i361.Dio>(
      () => appModule.provideDio(gh<String>(instanceName: 'baseUrl')),
    );
    gh.lazySingleton<_i426.AppPreferencesDataSource>(
      () => _i426.AppPreferencesDataSource(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i589.TodoItemDao>(
      () => _i589.TodoItemDao(gh<_i1032.AppDatabase>()),
    );
    gh.lazySingleton<_i1073.UpAppManageService>(
      () => appModule.provideUpAppManageService(
        gh<_i361.Dio>(),
        gh<String>(instanceName: 'baseUrl'),
      ),
    );
    gh.lazySingleton<_i806.TodoRepository>(
      () => _i572.TodoRepositoryImpl(gh<_i589.TodoItemDao>()),
    );
    gh.lazySingleton<_i761.FeedbackRepository>(
      () => _i129.FeedbackRepositoryImpl(gh<_i1073.UpAppManageService>()),
    );
    gh.factory<_i283.CreateTodoUseCase>(
      () => _i283.CreateTodoUseCase(gh<_i806.TodoRepository>()),
    );
    gh.factory<_i761.DeleteTodoUseCase>(
      () => _i761.DeleteTodoUseCase(gh<_i806.TodoRepository>()),
    );
    gh.factory<_i414.GetTodosUseCase>(
      () => _i414.GetTodosUseCase(gh<_i806.TodoRepository>()),
    );
    gh.factory<_i288.ToggleTodoUseCase>(
      () => _i288.ToggleTodoUseCase(gh<_i806.TodoRepository>()),
    );
    gh.lazySingleton<_i384.AgreementRepository>(
      () => _i103.AgreementRepositoryImpl(
        gh<_i1073.UpAppManageService>(),
        gh<_i426.AppPreferencesDataSource>(),
        gh<String>(instanceName: 'applicationId'),
      ),
    );
    gh.lazySingleton<_i934.CarouselRepository>(
      () => _i178.CarouselRepositoryImpl(
        gh<_i1073.UpAppManageService>(),
        gh<String>(instanceName: 'applicationId'),
      ),
    );
    gh.factory<_i768.TodoListNotifier>(
      () => _i768.TodoListNotifier(
        gh<_i414.GetTodosUseCase>(),
        gh<_i283.CreateTodoUseCase>(),
        gh<_i288.ToggleTodoUseCase>(),
        gh<_i761.DeleteTodoUseCase>(),
      ),
    );
    gh.factory<_i413.AgreeAgreementUseCase>(
      () => _i413.AgreeAgreementUseCase(gh<_i384.AgreementRepository>()),
    );
    gh.factory<_i270.CheckAgreementUseCase>(
      () => _i270.CheckAgreementUseCase(gh<_i384.AgreementRepository>()),
    );
    gh.factory<_i379.GetAgreementUseCase>(
      () => _i379.GetAgreementUseCase(gh<_i384.AgreementRepository>()),
    );
    gh.factory<_i452.CreateFeedbackUseCase>(
      () => _i452.CreateFeedbackUseCase(gh<_i761.FeedbackRepository>()),
    );
    gh.factory<_i27.AgreementNotifier>(
      () => _i27.AgreementNotifier(
        gh<_i379.GetAgreementUseCase>(),
        gh<_i270.CheckAgreementUseCase>(),
        gh<_i413.AgreeAgreementUseCase>(),
      ),
    );
    gh.factory<_i27.AgreementStateNotifier>(
      () => _i27.AgreementStateNotifier(
        gh<_i379.GetAgreementUseCase>(),
        gh<_i270.CheckAgreementUseCase>(),
        gh<_i413.AgreeAgreementUseCase>(),
      ),
    );
    gh.factory<_i769.AgreementViewModel>(
      () => _i769.AgreementViewModel(
        gh<_i379.GetAgreementUseCase>(),
        gh<_i270.CheckAgreementUseCase>(),
        gh<_i413.AgreeAgreementUseCase>(),
      ),
    );
    gh.factory<_i88.GetCarouselListUseCase>(
      () => _i88.GetCarouselListUseCase(gh<_i934.CarouselRepository>()),
    );
    return this;
  }
}

class _$AppModule extends _i460.AppModule {}
