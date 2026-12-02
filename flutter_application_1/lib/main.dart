import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/router.dart';
import 'app/theme.dart';

void main() {
  runApp(const ProviderScope(child: PorraApp()));
}

class PorraApp extends ConsumerWidget {
  const PorraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Porra DAM',
      debugShowCheckedModeBanner: false,
      theme: construirTemaApp(),
      routerConfig: router,
    );
  }
}