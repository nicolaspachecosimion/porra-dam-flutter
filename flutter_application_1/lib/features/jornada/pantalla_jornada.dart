import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import 'partido_model.dart';
import 'pronosticos_provider.dart';

class PantallaJornada extends ConsumerWidget {
  const PantallaJornada({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pronosticos = ref.watch(pronosticosProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('JORNADA 1', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white)),
              Text('Escribe tu pronóstico para cada partido', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColores.papel,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: FutureBuilder<JsonMapa>(
              future: cargarJsonPorra(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError || !snapshot.hasData) {
                  return const Center(child: Text('Error cargando porra.json'));
                }

                final cierre = snapshot.data!['cierre'] as String;
                final listaJson = snapshot.data!['partidos'] as List<dynamic>;
                final partidos = listaJson
                    .map((e) => Partido.fromJson(e as JsonMapa))
                    .toList();

                return Column(
                  children: [
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColores.verdeClaro,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '📅 Se cierra el: $cierre',
                        style: const TextStyle(color: AppColores.verde, fontWeight: FontWeight.w600, fontSize: 12),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        itemCount: partidos.length,
                        itemBuilder: (context, index) {
                          final partido = partidos[index];
                          final actual = pronosticos[partido.id];

                          return _TarjetaPartido(
                            partido: partido,
                            pronosticoInicial: actual,
                            onGuardar: (loc, vis) {
                              ref.read(pronosticosProvider.notifier).guardarPronostico(partido.id, loc, vis);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _TarjetaPartido extends StatefulWidget {
  final Partido partido;
  final Pronostico? pronosticoInicial;
  final void Function(int local, int visitante) onGuardar;

  const _TarjetaPartido({
    required this.partido,
    required this.pronosticoInicial,
    required this.onGuardar,
  });

  @override
  State<_TarjetaPartido> createState() => _TarjetaPartidoState();
}

class _TarjetaPartidoState extends State<_TarjetaPartido> {
  late final TextEditingController _localCtrl;
  late final TextEditingController _visCtrl;

  @override
  void initState() {
    super.initState();
    _localCtrl = TextEditingController(text: widget.pronosticoInicial?.local.toString() ?? '');
    _visCtrl = TextEditingController(text: widget.pronosticoInicial?.visitante.toString() ?? '');
  }

  @override
  void dispose() {
    _localCtrl.dispose();
    _visCtrl.dispose();
    super.dispose();
  }

  void _actualizar() {
    final loc = int.tryParse(_localCtrl.text);
    final vis = int.tryParse(_visCtrl.text);
    if (loc != null && vis != null) {
      widget.onGuardar(loc, vis);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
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
                      if (widget.partido.escudoLocal.isNotEmpty)
                        Image.asset(widget.partido.escudoLocal, width: 22, height: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.partido.local,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (widget.partido.escudoVisitante.isNotEmpty)
                        Image.asset(widget.partido.escudoVisitante, width: 22, height: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.partido.visitante,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 48,
              child: TextField(
                controller: _localCtrl,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: '-',
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  filled: true,
                  fillColor: AppColores.papel,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                ),
                onChanged: (_) => _actualizar(),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Text('-', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              width: 48,
              child: TextField(
                controller: _visCtrl,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: '-',
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  filled: true,
                  fillColor: AppColores.papel,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                ),
                onChanged: (_) => _actualizar(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}