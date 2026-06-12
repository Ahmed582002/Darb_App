import 'package:go_router/go_router.dart';
import '../../test.dart';
import 'route_names.dart';
import 'route_paths.dart';

final router = GoRouter(
  initialLocation: RoutePaths.test,

  routes: [
    GoRoute(
      name: RouteNames.test,
      path: RoutePaths.test,
      builder: (context, state) => const Test(),
    ),
  ],
);
