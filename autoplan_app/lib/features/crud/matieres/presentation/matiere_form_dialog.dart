import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class MatiereFormDialog extends StatefulWidget {
  final Map<String, dynamic>? existingItem;

  const MatiereFormDialog({super.key, this.existingItem});

  @override
  State<MatiereFormDialog> createState() => _MatiereFormDialogState();
}

class _MatiereFormDialogState extends State<MatiereFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _nom;
  late String _code;
  late int _volumeCm;
  late int _volumeTd;
  late int _volumeTp;

  @override
  void initState() {
    super.initState();
    _nom = widget.existingItem?['nom'] ?? '';
    _code = widget.existingItem?['code'] ?? '';
    _volumeCm = widget.existingItem?['volumeCm'] ?? 0;
    _volumeTd = widget.existingItem?['volumeTd'] ?? 0;
    _volumeTp = widget.existingItem?['volumeTp'] ?? 0;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.of(context).pop({
        'nom': _nom,
        'code': _code.isEmpty ? null : _code,
        'volumeCm': _volumeCm,
        'volumeTd': _volumeTd,
        'volumeTp': _volumeTp,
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
        width: 450,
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
                isEditing ? 'Modifier la matière' : 'Nouvelle matière',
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
                  labelText: 'Nom de la matière',
                  prefixIcon: const Icon(Icons.book),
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
                initialValue: _code,
                decoration: InputDecoration(
                  labelText: 'Code (optionnel)',
                  prefixIcon: const Icon(Icons.code),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onSaved: (val) => _code = val ?? '',
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: _volumeCm.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Vol. CM',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return 'Requis';
                        if (int.tryParse(val) == null) return 'Invalide';
                        return null;
                      },
                      onSaved: (val) => _volumeCm = int.parse(val!),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      initialValue: _volumeTd.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Vol. TD',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return 'Requis';
                        if (int.tryParse(val) == null) return 'Invalide';
                        return null;
                      },
                      onSaved: (val) => _volumeTd = int.parse(val!),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      initialValue: _volumeTp.toString(),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Vol. TP',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) return 'Requis';
                        if (int.tryParse(val) == null) return 'Invalide';
                        return null;
                      },
                      onSaved: (val) => _volumeTp = int.parse(val!),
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
