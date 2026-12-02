import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/theme.dart';
import 'equipo_model.dart';

class PantallaEquipos extends StatelessWidget {
  const PantallaEquipos({super.key});

  Future<List<Equipo>> _cargarEquipos() async {
    final texto = await rootBundle.loadString('assets/equipos.json');
    final lista = jsonDecode(texto) as List<dynamic>;
    return lista.map((e) => Equipo.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Widget build(BuildContext context) {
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
            const Text('EQUIPOS', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
            const Text('Clubes participantes en la Porra DAM', style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 12),
            Expanded(
              child: FutureBuilder<List<Equipo>>(
                future: _cargarEquipos(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  final equipos = snapshot.data!;
                  return ListView.builder(
                    itemCount: equipos.length,
                    itemBuilder: (context, index) {
                      final eq = equipos[index];
                      return Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: eq.color,
                            child: Text(eq.iniciales, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                          title: Text(eq.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}