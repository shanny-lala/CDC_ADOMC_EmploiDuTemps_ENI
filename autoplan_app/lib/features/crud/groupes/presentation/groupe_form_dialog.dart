import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class GroupeFormDialog extends StatefulWidget {
  final Map<String, dynamic>? existingItem;

  const GroupeFormDialog({super.key, this.existingItem});

  @override
  State<GroupeFormDialog> createState() => _GroupeFormDialogState();
}

class _GroupeFormDialogState extends State<GroupeFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _nom;
  late String _niveau;
  late String _filiere;
  late int _effectif;
  late int _semestre;

  final List<String> _niveaux = ['L1', 'L2', 'L3', 'M1', 'M2'];

  @override
  void initState() {
    super.initState();
    _nom = widget.existingItem?['nom'] ?? '';
    _niveau = widget.existingItem?['niveau'] ?? 'L1';
    _filiere = widget.existingItem?['filiere'] ?? '';
    _effectif = widget.existingItem?['effectif'] ?? 30;
    _semestre = widget.existingItem?['semestre'] ?? 1;
    
    if (!_niveaux.contains(_niveau)) {
      _niveau = 'L1';
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.of(context).pop({
        'nom': _nom,
        'niveau': _niveau,
        'filiere': _filiere.isEmpty ? null : _filiere,
        'effectif': _effectif,
        'semestre': _semestre,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingItem != null;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              spreadRadius: 5,
            )
          ],
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isEditing ? 'Modifier le groupe' : 'Nouveau groupe',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                initialValue: _nom,
                decoration: InputDecoration(
                  labelText: 'Nom du groupe',
                  prefixIcon: const Icon(Icons.group),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Champ requis' : null,
                onSaved: (val) => _nom = val!,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _niveau,
                decoration: InputDecoration(
                  labelText: 'Niveau',
                  prefixIcon: const Icon(Icons.school),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _niveaux.map((n) => DropdownMenuItem(value: n, child: Text(n))).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _niveau = val);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _filiere,
                decoration: InputDecoration(
                  labelText: 'Filière (optionnel)',
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onSaved: (val) => _filiere = val ?? '',
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: _effectif.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Effectif',
                        prefixIcon: const Icon(Icons.people),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return 'Requis';
                        if (int.tryParse(val) == null) return 'Nombre invalide';
                        return null;
                      },
                      onSaved: (val) => _effectif = int.parse(val!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      initialValue: _semestre.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Semestre',
                        prefixIcon: const Icon(Icons.calendar_month),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return 'Requis';
                        if (int.tryParse(val) == null) return 'Nombre invalide';
                        return null;
                      },
                      onSaved: (val) => _semestre = int.parse(val!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Annuler'),
                  ),
                  const SizedBox(width: 16),
                  FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: Text(isEditing ? 'Mettre à jour' : 'Ajouter'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
