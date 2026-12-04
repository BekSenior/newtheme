import 'package:flutter/material.dart';

import '../../features/home/home_page.dart';
import '../../features/transform_rotate/transform_rotate_page.dart';
import 'app_route_names.dart';

/// Ilova marshrutlarini (navigation) boshqaruvchi sinf.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required VoidCallback onThemeToggle,
  }) {
    switch (settings.name) {
      case AppRouteNames.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => HomePage(onThemeToggle: onThemeToggle),
        );

      case AppRouteNames.transformRotate:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => TransformRotatePage(onThemeToggle: onThemeToggle),
        );

      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => _NotFoundPage(routeName: settings.name),
        );
    }
  }
}

class _NotFoundPage extends StatelessWidget {
  final String? routeName;

  const _NotFoundPage({this.routeName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sahifa topilmadi')),
      body: Center(
        child: Text('Marshrut topilmadi: ${routeName ?? 'noma’lum'}'),
      ),
    );
  }
}
