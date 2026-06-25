import 'package:flutter/material.dart';
import '../../widgets/entity_list_screen.dart';
import 'salle_form_dialog.dart';

class SallesScreen extends StatelessWidget {
  const SallesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EntityListScreen(
      title: 'Salles',
      apiEndpoint: '/salles',
      icon: Icons.room,
      accentColor: const Color(0xFF10B981), // emerald-500
      titleKey: 'nom',
      subtitleKeys: const ['type', 'capacite'],
      formBuilder: (item) => SalleFormDialog(existingItem: item),
    );
  }
}
