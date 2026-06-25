import 'package:flutter/material.dart';
import '../../widgets/entity_list_screen.dart';
import 'matiere_form_dialog.dart';

class MatieresScreen extends StatelessWidget {
  const MatieresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EntityListScreen(
      title: 'Matières',
      apiEndpoint: '/matieres',
      icon: Icons.book,
      accentColor: const Color(0xFFF59E0B), // amber-500
      titleKey: 'nom',
      subtitleKeys: const ['code'],
      formBuilder: (item) => MatiereFormDialog(existingItem: item),
    );
  }
}
