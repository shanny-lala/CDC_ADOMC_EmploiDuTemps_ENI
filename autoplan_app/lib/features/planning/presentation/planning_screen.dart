import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/network/dio_client.dart';

class PlanningScreen extends ConsumerStatefulWidget {
  final String? planningId;
  const PlanningScreen({super.key, this.planningId});

  @override
  ConsumerState<PlanningScreen> createState() => _PlanningScreenState();
}

class _PlanningScreenState extends ConsumerState<PlanningScreen> {
  DateTime _focusedDay = DateTime.utc(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  DateTime? _selectedDay;
  Map<DateTime, List<dynamic>> _events = {};
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    print('DEBUG_PLANNING: initState appelé avec planningId=${widget.planningId}');
    _selectedDay = _focusedDay;
    if (widget.planningId != null) {
      print('DEBUG_PLANNING: Appel de _fetchPlanning...');
      _fetchPlanning(widget.planningId!);
    } else {
      print('DEBUG_PLANNING: planningId est null, fetch latest.');
      _fetchLatestPlanning();
    }
  }

  Future<void> _fetchLatestPlanning() async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      final dio = ref.read(dioClientProvider);
      final response = await dio.get('/plannings');
      final plannings = response.data as List;
      
      final successPlanning = plannings.firstWhere(
        (p) => p['statut'] == 'SOLUTION_FOUND' || p['statut'] == 'PARTIAL_SOLUTION',
        orElse: () => plannings.isNotEmpty ? plannings.first : null,
      );
      
      if (successPlanning != null) {
        await _fetchPlanning(successPlanning['id']);
      } else {
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _fetchPlanning(String id) async {
    print('DEBUG_PLANNING: _fetchPlanning DEBUT');
    if (!mounted) {
      print('DEBUG_PLANNING: Non monté, annulation');
      return;
    }
    setState(() => _isLoading = true);
    
    try {
      print('DEBUG_PLANNING: Envoi requête GET /plannings/$id');
      final dio = ref.read(dioClientProvider);
      final response = await dio.get('/plannings/$id');
      print('DEBUG_PLANNING: Requête GET terminée, statut=${response.statusCode}');
      
      if (response.data == null) {
        throw Exception("Données vides");
      }

      final affectations = response.data['affectations'] as List?;
      print('DEBUG_PLANNING: Affectations reçues, taille=${affectations?.length}');
      final newEvents = <DateTime, List<dynamic>>{};
      
      final now = DateTime.now();
      final monday = DateTime.utc(now.year, now.month, now.day)
          .subtract(Duration(days: now.weekday - 1));
      
      if (affectations != null) {
        for (var a in affectations) {
          if (a == null || a is! Map) continue;
          int dayOffset = 0;
          switch (a['jour']) {
            case 'Lundi':    dayOffset = 0; break;
            case 'Mardi':    dayOffset = 1; break;
            case 'Mercredi': dayOffset = 2; break;
            case 'Jeudi':    dayOffset = 3; break;
            case 'Vendredi': dayOffset = 4; break;
            case 'Samedi':   dayOffset = 5; break;
            default:         dayOffset = 0;
          }
          
          final date = monday.add(Duration(days: dayOffset));
          newEvents.putIfAbsent(date, () => []).add(a);
        }
      }
      
      print('DEBUG_PLANNING: Evénements traités, nb dates=${newEvents.length}');
      if (mounted) {
        DateTime firstDayWithCourses = monday;
        if (newEvents.isNotEmpty) {
          final keys = newEvents.keys.toList();
          keys.sort();
          firstDayWithCourses = keys.first;
        }
        
        print('DEBUG_PLANNING: setState avant appel _isLoading = false');
        setState(() {
          _events = newEvents;
          _selectedDay = firstDayWithCourses;
          _focusedDay = firstDayWithCourses;
        });
      }
    } catch (e, stack) {
      print('DEBUG_PLANNING: Erreur _fetchPlanning: $e\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Impossible de charger le planning'),
          backgroundColor: Colors.red,
        ));
      }
    } finally {
      print('DEBUG_PLANNING: Bloc finally, définition _isLoading=false');
      if (mounted) {
        setState(() => _isLoading = false);
      }
      print('DEBUG_PLANNING: _fetchPlanning FIN');
    }
  }

  List<dynamic> _getEventsForDay(DateTime day) {
    final normalizedDay = DateTime.utc(day.year, day.month, day.day);
    return _events[normalizedDay] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    print('DEBUG_PLANNING: Appel de build(). _isLoading=$_isLoading');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emploi du Temps'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Export PDF en cours...')));
            },
            tooltip: 'Exporter en PDF',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GlassContainer(
                      padding: const EdgeInsets.all(16),
                      child: TableCalendar(
                        firstDay: DateTime.utc(2020, 10, 16),
                        lastDay: DateTime.utc(2030, 3, 14),
                        focusedDay: _focusedDay,
                        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });
                        },
                        eventLoader: _getEventsForDay,
                        calendarStyle: const CalendarStyle(
                          selectedDecoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          todayDecoration: BoxDecoration(
                            color: AppTheme.secondaryColor,
                            shape: BoxShape.circle,
                          ),
                          markerDecoration: BoxDecoration(
                            color: AppTheme.darkBackgroundColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        headerStyle: const HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cours du ${_selectedDay?.day}/${_selectedDay?.month}/${_selectedDay?.year}',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: _buildEventsList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEventsList() {
    print('DEBUG_PLANNING: _buildEventsList appelé pour $_selectedDay');
    final events = _getEventsForDay(_selectedDay ?? _focusedDay);

    if (events.isEmpty) {
      print('DEBUG_PLANNING: Liste d\'événements vide.');
      return const Center(
        child: Text('Aucun cours prévu ce jour-là.', style: TextStyle(color: Colors.grey, fontSize: 16)),
      );
    }

    print('DEBUG_PLANNING: Liste d\'événements contient ${events.length} cours.');
    events.sort((a, b) {
      final ha = (a['heure'] as num).toInt();
      final hb = (b['heure'] as num).toInt();
      return ha.compareTo(hb);
    });

    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        final startHour = (event['heure'] as num).toInt();
        final durationH = (event['dureeHeures'] as num?)?.toInt() ?? 2;
        final endHour = startHour + durationH;
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Container(
            decoration: BoxDecoration(
              border: const Border(left: BorderSide(color: AppTheme.primaryColor, width: 4)),
              borderRadius: BorderRadius.circular(24),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              title: Text(
                '${event['matiere']} (${event['type']})',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.schedule, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('${startHour}h00 - ${endHour}h00'),
                      const SizedBox(width: 16),
                      const Icon(Icons.room, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(event['salle']?['nom'] ?? 'À définir'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.person, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(event['enseignant']),
                      const SizedBox(width: 16),
                      const Icon(Icons.group, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(event['groupe']),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
