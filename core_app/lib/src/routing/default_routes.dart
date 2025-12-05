import 'route_model.dart';

const Map<String, RouteModel> _defaultRouteMap = {
  'home': RouteModel(
    name: 'home',
    path: '/home',
    label: 'Home',
    icon: 'home',
  ),
  'notifications': RouteModel(
    name: 'notifications',
    path: '/notifications',
    label: 'Notifications',
    icon: 'notifications',
  ),
  'profile': RouteModel(
    name: 'profile',
    path: '/profile',
    label: 'Profile',
    icon: 'profile',
    authRequired: true,
  ),
  'settings': RouteModel(
    name: 'settings',
    path: '/settings',
    label: 'Settings',
    icon: 'settings',
  ),
  'wallets': RouteModel(
    name: 'wallets',
    path: '/wallets',
    label: 'Wallets',
    icon: 'wallet',
  ),
  'trading-account': RouteModel(
    name: 'trading-account',
    path: '/trading-account',
    label: 'Trading Account',
    icon: 'chart',
    authRequired: true,
  ),
  'statements': RouteModel(
    name: 'statements',
    path: '/statements',
    label: 'Statements',
    icon: 'document',
    authRequired: true,
  ),
  'partners': RouteModel(
    name: 'partners',
    path: '/partners',
    label: 'Partners',
    icon: 'handshake',
  ),
  'fund-management': RouteModel(
    name: 'fund-management',
    path: '/fund-management',
    label: 'Fund Management',
    icon: 'fund',
  ),
  'trading-services': RouteModel(
    name: 'trading-services',
    path: '/trading-services',
    label: 'Trading Services',
    icon: 'services',
  ),
  'placeholder': RouteModel(
    name: 'placeholder',
    path: '/placeholder',
    label: 'Coming Soon',
    icon: 'placeholder',
  ),
};

Map<String, RouteModel> createDefaultRoutesRegistry() =>
    Map<String, RouteModel>.from(_defaultRouteMap);

const Map<String, dynamic> exampleBackendRoutesPayload = {
  'routes': [
    {
      'name': 'home',
      'path': '/home',
      'label': 'Dashboard',
      'icon': 'home_dashboard',
      'authRequired': false,
    },
    {
      'name': 'wallets',
      'path': '/wallets',
      'label': 'Wallets',
      'icon': 'wallet_alt',
      'authRequired': true,
      'meta': {'section': 'finance'},
    },
    {
      'name': 'reports',
      'path': '/reports',
      'label': 'Reports',
      'icon': 'reports',
      'authRequired': true,
    },
  ],
};
