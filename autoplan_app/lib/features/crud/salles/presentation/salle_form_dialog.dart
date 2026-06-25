import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class SalleFormDialog extends StatefulWidget {
  final Map<String, dynamic>? existingItem;

  const SalleFormDialog({super.key, this.existingItem});

  @override
  State<SalleFormDialog> createState() => _SalleFormDialogState();
}

class _SalleFormDialogState extends State<SalleFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _nom;
  late int _capacite;
  late String _type;

  final List<String> _types = ['CM', 'TD', 'TP'];

  @override
  void initState() {
    super.initState();
    _nom = widget.existingItem?['nom'] ?? '';
    _capacite = widget.existingItem?['capacite'] ?? 50;
    _type = widget.existingItem?['type'] ?? 'TD';

    if (!_types.contains(_type)) {
      _type = 'TD';
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.of(context).pop({
        'nom': _nom,
        'capacite': _capacite,
        'type': _type,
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
                isEditing ? 'Modifier la salle' : 'Nouvelle salle',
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
                  labelText: 'Nom de la salle',
                  prefixIcon: const Icon(Icons.meeting_room),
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
                initialValue: _capacite.toString(),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Capacité',
                  prefixIcon: const Icon(Icons.reduce_capacity),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Requis';
                  if (int.tryParse(val) == null) return 'Nombre invalide';
                  return null;
                },
                onSaved: (val) => _capacite = int.parse(val!),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: InputDecoration(
                  labelText: 'Type',
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _type = val);
                },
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
