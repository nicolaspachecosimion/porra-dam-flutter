import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import '../../core/app_assets.dart';

class AliasNotifier extends Notifier<String> {
  @override
  String build() => '';

  void guardarAlias(String nuevoAlias) {
    state = nuevoAlias.trim();
  }
}

final aliasProvider = NotifierProvider<AliasNotifier, String>(AliasNotifier.new);

class PantallaBienvenida extends ConsumerStatefulWidget {
  const PantallaBienvenida({super.key});

  @override
  ConsumerState<PantallaBienvenida> createState() => _PantallaBienvenidaState();
}

class _PantallaBienvenidaState extends ConsumerState<PantallaBienvenida> {
  final _formKey = GlobalKey<FormState>();
  final _aliasController = TextEditingController();
  final _grupoController = TextEditingController();

  @override
  void dispose() {
    _aliasController.dispose();
    _grupoController.dispose();
    super.dispose();
  }

  void _entrarEnPorra() {
    if (_formKey.currentState!.validate()) {
      ref.read(aliasProvider.notifier).guardarAlias(_aliasController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.fondoPantalla, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black26, Colors.black87],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 44, fontWeight: FontWeight.w900, letterSpacing: -1),
                          children: [
                            TextSpan(text: 'Porra ', style: TextStyle(color: Colors.white)),
                            TextSpan(text: 'DAM', style: TextStyle(color: Color(0xFF4CAF50))),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Pronostica los partidos de cada jornada y compite con tu clase.\n¿Quién acertará más?',
                        style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('TU ALIAS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _aliasController,
                          textCapitalization: TextCapitalization.words,
                          validator: (valor) {
                            if (valor == null || valor.trim().isEmpty) {
                              return 'Escribe tu nombre o alias para entrar';
                            }
                            if (valor.trim().length < 2) {
                              return 'Mínimo 2 caracteres';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: 'Escribe tu nombre o alias',
                            prefixIcon: const Icon(Icons.person_outline),
                            filled: true,
                            fillColor: AppColores.papel,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text('CÓDIGO DEL GRUPO', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _grupoController,
                          decoration: InputDecoration(
                            hintText: 'p. ej. 1A - DAM - 2026',
                            prefixIcon: const Icon(Icons.groups_outlined),
                            filled: true,
                            fillColor: AppColores.papel,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _entrarEnPorra,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColores.tinta,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Entrar en la porra', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}