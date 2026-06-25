import 'package:flutter/material.dart';
import '../../widgets/entity_list_screen.dart';
import '../../../../core/theme/app_theme.dart';
import 'groupe_form_dialog.dart';

class GroupesScreen extends StatelessWidget {
  const GroupesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EntityListScreen(
      title: 'Groupes',
      apiEndpoint: '/groupes',
      icon: Icons.group,
      accentColor: AppTheme.primaryColor,
      titleKey: 'nom',
      subtitleKeys: const ['niveau', 'filiere', 'effectif'],
      formBuilder: (item) => GroupeFormDialog(existingItem: item),
    );
  }
}
