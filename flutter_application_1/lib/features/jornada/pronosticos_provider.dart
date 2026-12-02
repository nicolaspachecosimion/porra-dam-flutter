import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'partido_model.dart';

typedef JsonMapa = Map<String, dynamic>;
typedef MapaPronosticos = Map<String, Pronostico>;

Future<JsonMapa> cargarJsonPorra() async {
  final texto = await rootBundle.loadString('assets/porra.json');
  return jsonDecode(texto) as JsonMapa;
}

final partidosProvider = FutureProvider<List<Partido>>((ref) async {
  final datos = await cargarJsonPorra();
  final lista = datos['partidos'] as List<dynamic>;
  return lista.map((e) => Partido.fromJson(e as JsonMapa)).toList();
});

class PronosticosNotifier extends Notifier<MapaPronosticos> {
  @override
  MapaPronosticos build() => {};

  void guardarPronostico(String partidoId, int local, int visitante) {
    state = {
      ...state,
      partidoId: Pronostico(local: local, visitante: visitante),
    };
  }
}

final pronosticosProvider =
    NotifierProvider<PronosticosNotifier, MapaPronosticos>(
        PronosticosNotifier.new);

int puntosDe(Partido partido, Pronostico? pronostico) {
  if (!partido.jugado || pronostico == null) return 0;

  if (partido.golesLocal == pronostico.local &&
      partido.golesVisitante == pronostico.visitante) {
    return 8;
  }

  final signoReal = partido.golesLocal.compareTo(partido.golesVisitante);
  final signoPron = pronostico.local.compareTo(pronostico.visitante);
  if (signoReal == signoPron) {
    return 4;
  }

  return 0;
}

final puntosTotalesProvider = Provider<int>((ref) {
  final partidos = ref.watch(partidosProvider).valueOrNull ?? [];
  final pronosticos = ref.watch(pronosticosProvider);

  return partidos.fold(
    0,
    (suma, partido) => suma + puntosDe(partido, pronosticos[partido.id]),
  );
});
