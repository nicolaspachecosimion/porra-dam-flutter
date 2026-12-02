class Partido {
  final String id;
  final String local;
  final String escudoLocal;
  final String visitante;
  final String escudoVisitante;
  final int golesLocal;
  final int golesVisitante;
  final bool jugado;

  const Partido({
    required this.id,
    required this.local,
    required this.escudoLocal,
    required this.visitante,
    required this.escudoVisitante,
    required this.golesLocal,
    required this.golesVisitante,
    required this.jugado,
  });

  factory Partido.fromJson(Map<String, dynamic> json) {
    return Partido(
      id: json['id'] as String,
      local: json['local'] as String,
      escudoLocal: json['escudoLocal'] as String? ?? '',
      visitante: json['visitante'] as String,
      escudoVisitante: json['escudoVisitante'] as String? ?? '',
      golesLocal: json['golesLocal'] as int,
      golesVisitante: json['golesVisitante'] as int,
      jugado: json['jugado'] as bool? ?? false,
    );
  }
}

class Pronostico {
  final int local;
  final int visitante;

  const Pronostico({required this.local, required this.visitante});
}