import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import '../bienvenida/pantalla_bienvenida.dart';
import '../jornada/pronosticos_provider.dart';

class PantallaClasificacion extends ConsumerWidget {
  const PantallaClasificacion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alias = ref.watch(aliasProvider);
    final puntosUsuario = ref.watch(puntosTotalesProvider);

    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: const BoxDecoration(
        color: AppColores.papel,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: FutureBuilder<JsonMapa>(
        future: cargarJsonPorra(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final base = (snapshot.data!['clasificacion'] as List<dynamic>)
              .map((e) => {'nombre': e['nombre'] as String, 'puntos': e['puntos'] as int, 'esUsuario': false})
              .toList();

          base.add({'nombre': 'Tú ($alias)', 'puntos': puntosUsuario, 'esUsuario': true});
          base.sort((a, b) => (b['puntos'] as int).compareTo(a['puntos'] as int));

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('CLASIFICACIÓN', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    itemCount: base.length,
                    itemBuilder: (context, index) {
                      final item = base[index];
                      final esUsuario = item['esUsuario'] as bool;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          color: esUsuario ? AppColores.verdeClaro : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text('${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            const SizedBox(width: 16),
                            Expanded(child: Text(item['nombre'] as String, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15))),
                            Text('${item['puntos']} pts', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}