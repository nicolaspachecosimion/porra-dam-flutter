import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import '../jornada/pronosticos_provider.dart';

class PantallaResultados extends ConsumerWidget {
  const PantallaResultados({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partidosAsync = ref.watch(partidosProvider);
    final pronosticos = ref.watch(pronosticosProvider);
    final puntosTotales = ref.watch(puntosTotalesProvider);

    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: const BoxDecoration(
        color: AppColores.papel,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('RESULTADOS', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
            const Text('Partidos ya jugados y puntos obtenidos', style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 12),
            Expanded(
              child: partidosAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
                data: (partidos) {
                  final jugados = partidos.where((p) => p.jugado).toList();
                  return ListView.builder(
                    itemCount: jugados.length,
                    itemBuilder: (context, index) {
                      final p = jugados[index];
                      final pron = pronosticos[p.id];
                      final pts = puntosDe(p, pron);

                      return Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: const BorderSide(color: Color(0xFFE0E0E0)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        if (p.escudoLocal.isNotEmpty)
                                          Image.asset(p.escudoLocal, width: 20, height: 20),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(p.local, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                        ),
                                        Text('${p.golesLocal}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        if (p.escudoVisitante.isNotEmpty)
                                          Image.asset(p.escudoVisitante, width: 20, height: 20),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(p.visitante, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                        ),
                                        Text('${p.golesVisitante}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      pron == null ? 'Sin pronóstico' : 'Tu pronóstico: ${pron.local} - ${pron.visitante}',
                                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: pts > 0 ? AppColores.verdeClaro : Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '+$pts pts',
                                  style: TextStyle(
                                    color: pts > 0 ? AppColores.verde : Colors.red.shade800,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total jornada', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('+$puntosTotales pts',
                      style: const TextStyle(color: AppColores.verde, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}