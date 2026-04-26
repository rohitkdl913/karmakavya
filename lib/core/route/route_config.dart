class RouteName {
  static const login = 'login';
  static const register = 'register';
  static const home = 'home';
  static const onboarding = 'onboarding';
  static const userSetup = 'userSetup';
  static const search = 'search';
  static const settings = 'settings';
  static const explore = 'explore';
  static const panchanga = 'panchanga';
  static const chat = 'chat';
}

class RouteConfig {
  static const auth = '/auth';
  static const onboarding = '/${RouteName.onboarding}';
  static const register = RouteName.register;
  static const root = '/';
  static const home = '/${RouteName.home}';
  static const userSetup = '/user-setup';
  static const search = '/${RouteName.search}';
  static const settings = '/${RouteName.settings}';
  static const explore = '/${RouteName.explore}';
  static const panchanga = '/${RouteName.panchanga}';
  static const chat = '/${RouteName.chat}';
}
