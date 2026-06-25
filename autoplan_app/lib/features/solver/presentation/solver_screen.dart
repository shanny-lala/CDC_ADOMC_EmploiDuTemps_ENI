import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/network/dio_client.dart';

class SolverScreen extends ConsumerStatefulWidget {
  const SolverScreen({super.key});

  @override
  ConsumerState<SolverScreen> createState() => _SolverScreenState();
}

class _SolverScreenState extends ConsumerState<SolverScreen> {
  bool _isGenerating = false;
  double _progress = 0;
  String _statusMessage = 'Prêt';
  Timer? _pollingTimer;

  int _selectedSemestre = 1;
  int _selectedAnnee = 2026;

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }

  void _startGeneration() async {
    setState(() {
      _isGenerating = true;
      _progress = 0;
      _statusMessage = 'Démarrage...';
    });

    final dio = ref.read(dioClientProvider);

    try {
      final response = await dio.post('/solver/solve', data: {
        'semestre': _selectedSemestre,
        'annee': _selectedAnnee,
        'parametres': {
          'timeout_seconds': 60,
          'enable_soft_constraints': true,
        },
      });

      final jobId = response.data['job_id'];

      // Start polling
      _pollingTimer = Timer.periodic(const Duration(seconds: 2), (timer) async {
        try {
          final statusRes = await dio.get('/solver/status/$jobId');
          final data = statusRes.data;

          setState(() {
            _progress = (data['progression'] ?? 0) / 100.0;
            _statusMessage = 'Progression: ${data['progression']}% - ${data['statut']}';
          });

          if (data['statut'] == 'DONE') {
            timer.cancel();
            setState(() {
              _isGenerating = false;
              _statusMessage = 'Génération terminée !';
              _progress = 1.0;
            });
            // Navigate to results or planning
            if (mounted) {
              context.go('/planning', extra: data['result']['planningId']);
            }
          } else if (data['statut'] == 'FAILED') {
            timer.cancel();
            setState(() {
              _isGenerating = false;
              _statusMessage = 'Erreur: ${data['error']}';
            });
          }
        } catch (e) {
          timer.cancel();
          setState(() {
            _isGenerating = false;
            _statusMessage = 'Erreur de connexion au serveur';
          });
        }
      });
    } catch (e) {
      setState(() {
        _isGenerating = false;
        _statusMessage = 'Erreur au démarrage: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Génération d\'Emploi du Temps')),
      body: Center(
        child: GlassContainer(
          width: 500,
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_awesome, size: 64, color: AppTheme.primaryColor),
              const SizedBox(height: 24),
              Text(
                'Lancer le Solveur IA',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkBackgroundColor,
                ),
              ),
              const SizedBox(height: 32),
              
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      isExpanded: true,
                      value: _selectedSemestre,
                      decoration: const InputDecoration(labelText: 'Semestre'),
                      items: const [
                        DropdownMenuItem(value: 1, child: Text('Semestre 1 (Pair)')),
                        DropdownMenuItem(value: 2, child: Text('Semestre 2 (Impair)')),
                      ],
                      onChanged: (val) => setState(() => _selectedSemestre = val!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      initialValue: _selectedAnnee.toString(),
                      decoration: const InputDecoration(labelText: 'Année'),
                      keyboardType: TextInputType.number,
                      onChanged: (val) => _selectedAnnee = int.tryParse(val) ?? 2026,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 40),
              if (_isGenerating) ...[
                LinearProgressIndicator(
                  value: _progress,
                  backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.2),
                  color: AppTheme.primaryColor,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 16),
                Text(
                  _statusMessage,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ] else ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _startGeneration,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Générer le Planning'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                    ),
                  ),
                ),
                if (_statusMessage.startsWith('Erreur'))
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(_statusMessage, style: const TextStyle(color: Colors.red)),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
