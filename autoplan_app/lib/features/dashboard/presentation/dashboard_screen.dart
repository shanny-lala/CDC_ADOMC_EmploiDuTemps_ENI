import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/network/dio_client.dart';
import '../../auth/data/auth_repository.dart';

// ---------------------------------------------------------------------------
// Stats provider (fetches counts from the API)
// ---------------------------------------------------------------------------
class _DashStats {
  final int groupes;
  final int enseignants;
  final int salles;
  final int matieres;
  final List<Map<String, dynamic>> plannings;
  _DashStats({
    required this.groupes,
    required this.enseignants,
    required this.salles,
    required this.matieres,
    required this.plannings,
  });

  int get planningsCount => plannings.length;
  String? get mostRecentPlanningId => plannings.isNotEmpty ? plannings.first['id'] as String? : null;
}

// ---------------------------------------------------------------------------
// Main Screen
// ---------------------------------------------------------------------------
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  _DashStats? _stats;
  bool _isLoading = true;
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Icons.dashboard_outlined, selectedIcon: Icons.dashboard, label: 'Dashboard', route: '/dashboard'),
    _NavItem(icon: Icons.group_outlined, selectedIcon: Icons.group, label: 'Groupes', route: '/groupes'),
    _NavItem(icon: Icons.person_outlined, selectedIcon: Icons.person, label: 'Enseignants', route: '/enseignants'),
    _NavItem(icon: Icons.meeting_room_outlined, selectedIcon: Icons.meeting_room, label: 'Salles', route: '/salles'),
    _NavItem(icon: Icons.book_outlined, selectedIcon: Icons.book, label: 'Matières', route: '/matieres'),
    _NavItem(icon: Icons.auto_awesome_outlined, selectedIcon: Icons.auto_awesome, label: 'Solveur IA', route: '/solver'),
    _NavItem(icon: Icons.calendar_month_outlined, selectedIcon: Icons.calendar_month, label: 'Planning', route: '/planning'),
  ];

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    try {
      final dio = ref.read(dioClientProvider);
      final results = await Future.wait([
        dio.get('/groupes'),
        dio.get('/enseignants'),
        dio.get('/salles'),
        dio.get('/matieres'),
        dio.get('/plannings'),
      ]);
      setState(() {
        _stats = _DashStats(
          groupes: (results[0].data as List).length,
          enseignants: (results[1].data as List).length,
          salles: (results[2].data as List).length,
          matieres: (results[3].data as List).length,
          // Store full planning objects (ordered by createdAt desc from API)
          plannings: List<Map<String, dynamic>>.from(results[4].data as List),
        );
        _isLoading = false;
      });
    } catch (_) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authRepositoryProvider).user;
    final isWide = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Row(
        children: [
          // ---- Side Navigation Rail (Wide) ----
          if (isWide) _buildNavRail(user),

          // ---- Main Content ----
          Expanded(
            child: Column(
              children: [
                _buildTopBar(context, user, isWide),
                Expanded(child: _buildBody(context)),
              ],
            ),
          ),
        ],
      ),

      // ---- Bottom Nav (Narrow) ----
      bottomNavigationBar: isWide ? null : _buildBottomNav(),
    );
  }

  // ---------- NAVIGATION RAIL ----------
  Widget _buildNavRail(Map<String, dynamic>? user) {
    return Container(
      width: 240,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 32),
          // Logo & Brand
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.school, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('AutoPlan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('ENI — ADOMC', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Divider(height: 1),
          const SizedBox(height: 16),

          // Nav Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _navItems.length,
              itemBuilder: (ctx, i) => _buildRailItem(i),
            ),
          ),
          const Divider(height: 1),

          // User tile
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.15),
                  child: Text(
                    (user?['prenom'] as String? ?? 'A').substring(0, 1).toUpperCase(),
                    style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user?['prenom'] ?? 'Admin',
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                      Text(user?['role'] ?? '',
                          style: const TextStyle(fontSize: 11, color: Colors.grey)),
                    ],
                  ),
                ),
                Consumer(builder: (ctx, ref, _) => IconButton(
                  icon: const Icon(Icons.logout, size: 18),
                  onPressed: () {
                    ref.read(authRepositoryProvider.notifier).logout();
                    ctx.go('/login');
                  },
                  tooltip: 'Déconnexion',
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRailItem(int index) {
    final item = _navItems[index];
    final isSelected = _selectedIndex == index;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: isSelected
            ? AppTheme.primaryColor.withValues(alpha: 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            setState(() => _selectedIndex = index);
            if (index > 0) context.push(item.route);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(
                  isSelected ? item.selectedIcon : item.icon,
                  size: 20,
                  color: isSelected ? AppTheme.primaryColor : Colors.grey.shade600,
                ),
                const SizedBox(width: 12),
                Text(
                  item.label,
                  style: TextStyle(
                    color: isSelected ? AppTheme.primaryColor : Colors.grey.shade700,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------- TOP BAR ----------
  Widget _buildTopBar(BuildContext context, Map<String, dynamic>? user, bool isWide) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!isWide)
            const Icon(Icons.school, color: AppTheme.primaryColor, size: 28),
          const Spacer(),
          Text(
            'Bienvenue, ${user?['prenom'] ?? 'Admin'} 👋',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
          ),
          const SizedBox(width: 16),
          if (!isWide)
            Consumer(builder: (ctx, ref, _) => IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                ref.read(authRepositoryProvider.notifier).logout();
                ctx.go('/login');
              },
            )),
        ],
      ),
    );
  }

  // ---------- BODY ----------
  Widget _buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Vue d\'ensemble',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),

          // Stats Grid
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : LayoutBuilder(builder: (ctx, constraints) {
                  final cols = constraints.maxWidth > 700 ? 4 : 2;
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: cols,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: constraints.maxWidth > 700 ? 1.4 : 1.1,
                    children: [
                      _statCard(context, 'Groupes', _stats?.groupes ?? 0, Icons.group, AppTheme.primaryColor, '/groupes'),
                      _statCard(context, 'Enseignants', _stats?.enseignants ?? 0, Icons.person, const Color(0xFF0EA5E9), '/enseignants'),
                      _statCard(context, 'Salles', _stats?.salles ?? 0, Icons.meeting_room, const Color(0xFF10B981), '/salles'),
                      _statCard(context, 'Matières', _stats?.matieres ?? 0, Icons.book, const Color(0xFFF59E0B), '/matieres'),
                    ],
                  );
                }),

          const SizedBox(height: 32),

          // Quick Actions
          Text('Actions rapides',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildQuickActions(context),

          const SizedBox(height: 32),

          // Recent plannings placeholder
          Text('Plannings générés',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildPlanningsSection(context),
        ],
      ),
    );
  }

  Widget _statCard(BuildContext context, String label, int value, IconData icon, Color color, String route) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => context.push(route),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 22),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('$value',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.darkBackgroundColor,
                          )),
                  Text(label,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _actionCard(
            context,
            icon: Icons.auto_awesome,
            title: 'Générer un Planning',
            subtitle: 'Lancer le solveur CSP/IA',
            color: AppTheme.primaryColor,
            route: '/solver',
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _actionCard(
            context,
            icon: Icons.calendar_month,
            title: 'Voir les Plannings',
            subtitle: 'Consulter et exporter',
            color: const Color(0xFF10B981),
            route: '/planning',
          ),
        ),
      ],
    );
  }

  Widget _actionCard(BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String route,
  }) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => context.push(route),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withValues(alpha: 0.6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanningsSection(BuildContext context) {
    if (_stats == null || _stats!.planningsCount == 0) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: Column(
              children: [
                Icon(Icons.calendar_today_outlined, size: 48,
                    color: Colors.grey.shade300),
                const SizedBox(height: 12),
                const Text('Aucun planning généré pour le moment.',
                    style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => context.push('/solver'),
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('Lancer le solveur'),
                ),
              ],
            ),
          ),
        ),
      );
    }
    // Show list of all plannings so user can pick one
    return Column(
      children: _stats!.plannings.map((planning) {
        final id = planning['id'] as String;
        final statut = planning['statut'] as String? ?? '';
        final semestre = planning['semestre']?.toString() ?? '';
        final annee = planning['annee']?.toString() ?? '';
        final score = planning['scoreQualite']?.toString() ?? '0';
        final statusColor = statut == 'SOLUTION_FOUND'
            ? const Color(0xFF10B981)
            : statut == 'PARTIAL_SOLUTION'
                ? const Color(0xFFF59E0B)
                : Colors.red;
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            leading: Icon(Icons.check_circle, color: statusColor, size: 32),
            title: Text(
              'Planning S$semestre — $annee',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text('Statut: $statut  •  Score: $score%'),
            trailing: const Icon(Icons.chevron_right),
            // Pass the real planning ID so PlanningScreen can fetch data
            onTap: () => context.push('/planning', extra: id),
          ),
        );
      }).toList(),
    );
  }

  // ---------- BOTTOM NAV (narrow) ----------
  Widget _buildBottomNav() {
    final items = _navItems.take(5).toList();
    return NavigationBar(
      selectedIndex: _selectedIndex.clamp(0, items.length - 1),
      onDestinationSelected: (i) {
        setState(() => _selectedIndex = i);
        if (i > 0) context.push(items[i].route);
      },
      destinations: items.map((item) => NavigationDestination(
        icon: Icon(item.icon),
        selectedIcon: Icon(item.selectedIcon),
        label: item.label,
      )).toList(),
    );
  }
}

// ---------- NAV ITEM MODEL ----------
class _NavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final String route;
  const _NavItem({required this.icon, required this.selectedIcon, required this.label, required this.route});
}
