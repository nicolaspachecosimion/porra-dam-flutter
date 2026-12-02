import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/bienvenida/pantalla_bienvenida.dart';
import '../features/clasificacion/pantalla_clasificacion.dart';
import '../features/equipos/pantalla_equipos.dart';
import '../features/jornada/pantalla_jornada.dart';
import '../features/resultados/pantalla_resultados.dart';
import 'shell/pantalla_principal.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final alias = ref.watch(aliasProvider);

  return GoRouter(
    initialLocation: '/bienvenida',
    redirect: (context, state) {
      final enBienvenida = state.matchedLocation == '/bienvenida';
      if (alias.isEmpty && !enBienvenida) return '/bienvenida';
      if (alias.isNotEmpty && enBienvenida) return '/jornada';
      return null;
    },
    routes: [
      GoRoute(
        path: '/bienvenida',
        builder: (context, state) => const PantallaBienvenida(),
      ),
      ShellRoute(
        builder: (context, state, child) => PantallaPrincipal(child: child),
        routes: [
          GoRoute(path: '/jornada', builder: (context, state) => const PantallaJornada()),
          GoRoute(path: '/resultados', builder: (context, state) => const PantallaResultados()),
          GoRoute(path: '/clasificacion', builder: (context, state) => const PantallaClasificacion()),
          GoRoute(path: '/equipos', builder: (context, state) => const PantallaEquipos()),
        ],
      ),
    ],
  );
});