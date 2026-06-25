import 'package:flutter/material.dart';
import '../../widgets/entity_list_screen.dart';
import '../../../../core/theme/app_theme.dart';
import 'enseignant_form_dialog.dart';

class EnseignantsScreen extends StatelessWidget {
  const EnseignantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EntityListScreen(
      title: 'Enseignants',
      apiEndpoint: '/enseignants',
      icon: Icons.person,
      accentColor: const Color(0xFF0EA5E9), // sky-500
      titleKey: 'nom',
      subtitleKeys: const ['prenom', 'departement'],
      formBuilder: (item) => EnseignantFormDialog(existingItem: item),
    );
  }
}
