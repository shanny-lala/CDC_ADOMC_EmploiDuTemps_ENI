import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class EnseignantFormDialog extends StatefulWidget {
  final Map<String, dynamic>? existingItem;

  const EnseignantFormDialog({super.key, this.existingItem});

  @override
  State<EnseignantFormDialog> createState() => _EnseignantFormDialogState();
}

class _EnseignantFormDialogState extends State<EnseignantFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _nom;
  late String _prenom;
  late String _departement;
  late int _heuresMax;

  @override
  void initState() {
    super.initState();
    _nom = widget.existingItem?['nom'] ?? '';
    _prenom = widget.existingItem?['prenom'] ?? '';
    _departement = widget.existingItem?['departement'] ?? '';
    _heuresMax = widget.existingItem?['heuresMax'] ?? 18;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.of(context).pop({
        'nom': _nom,
        'prenom': _prenom,
        'departement': _departement,
        'heuresMax': _heuresMax,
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
                isEditing ? 'Modifier l\'enseignant' : 'Nouvel enseignant',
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
                  labelText: 'Nom',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Champ requis' : null,
                onSaved: (val) => _nom = val!,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _prenom,
                decoration: InputDecoration(
                  labelText: 'Prénom',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Champ requis' : null,
                onSaved: (val) => _prenom = val!,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _departement,
                decoration: InputDecoration(
                  labelText: 'Département (optionnel)',
                  prefixIcon: const Icon(Icons.business),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onSaved: (val) => _departement = val ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _heuresMax.toString(),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Heures Max',
                  prefixIcon: const Icon(Icons.timer),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Champ requis';
                  if (int.tryParse(val) == null) return 'Doit être un nombre';
                  return null;
                },
                onSaved: (val) => _heuresMax = int.parse(val!),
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
