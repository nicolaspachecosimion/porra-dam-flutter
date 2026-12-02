import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/app_assets.dart';
import '../../features/jornada/pronosticos_provider.dart';
import '../theme.dart';

class PantallaPrincipal extends ConsumerWidget {
  final Widget child;
  const PantallaPrincipal({super.key, required this.child});

  int _calcularIndice(BuildContext context) {
    final ruta = GoRouterState.of(context).matchedLocation;
    if (ruta.startsWith('/resultados')) return 1;
    if (ruta.startsWith('/clasificacion')) return 2;
    if (ruta.startsWith('/equipos')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final puntosTotales = ref.watch(puntosTotalesProvider);
    final indiceActual = _calcularIndice(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(AppAssets.fondoPantalla, fit: BoxFit.cover),
        const ColoredBox(color: Colors.black54),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: const Text('Porra DAM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: AppColores.verdeClaro, borderRadius: BorderRadius.circular(16)),
                child: Text(
                  '$puntosTotales pts',
                  style: const TextStyle(color: AppColores.verde, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ],
          ),
          body: child,
          bottomNavigationBar: NavigationBar(
            backgroundColor: Colors.white,
            indicatorColor: AppColores.papel,
            selectedIndex: indiceActual,
            onDestinationSelected: (i) {
              switch (i) {
                case 0:
                  context.go('/jornada');
                case 1:
                  context.go('/resultados');
                case 2:
                  context.go('/clasificacion');
                case 3:
                  context.go('/equipos');
              }
            },
            destinations: const [
              NavigationDestination(icon: Icon(Icons.calendar_today_outlined), selectedIcon: Icon(Icons.calendar_today), label: 'Jornada'),
              NavigationDestination(icon: Icon(Icons.sports_soccer_outlined), selectedIcon: Icon(Icons.sports_soccer), label: 'Resultados'),
              NavigationDestination(icon: Icon(Icons.leaderboard_outlined), selectedIcon: Icon(Icons.leaderboard), label: 'Clasif.'),
              NavigationDestination(icon: Icon(Icons.shield_outlined), selectedIcon: Icon(Icons.shield), label: 'Equipos'),
            ],
          ),
        ),
      ],
    );
  }
}