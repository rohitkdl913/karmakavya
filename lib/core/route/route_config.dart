class RouteName {
  static const login = 'login';
  static const register = 'register';
  static const home = 'home';
  static const onboarding = 'onboarding';
  static const userSetup = 'userSetup';
}

class RouteConfig {
  static const auth = '/auth';
  static const onboarding = '/${RouteName.onboarding}';
  static const register = RouteName.register;
  static const root = '/';
  static const home = '/${RouteName.home}';
  static const userSetup = '/user-setup';
}
