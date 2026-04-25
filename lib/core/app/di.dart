import 'package:get_it/get_it.dart';
import 'package:karmakavya/core/app/enum.dart';
import 'package:karmakavya/core/auth/auth_notifier.dart';

final getIt = GetIt.instance;

/// Initialize the DI first at app start up then only access the value
void initializeDI() {
  getIt.registerLazySingleton<AuthNotifier>(
    () => AuthNotifier(authStatus: AuthStatus.uninitialized),
  );
}

AuthNotifier get authStateNotifier => getIt.get<AuthNotifier>();
