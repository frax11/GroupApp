import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:group_app/UI/pages/event/event_detail_page.dart';
import 'package:group_app/UI/widgets/event_cards.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/objects/event_obj.dart';
import 'package:group_app/model/support/util/event_Enum.dart';
import 'package:group_app/services/event_service.dart';
import 'package:group_app/services/location_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _eventService = EventService();
  final _searchController = TextEditingController();

  String _query = '';
  EventEnum? _selectedCategory;
  bool _onlyNearby = false;
  GeoPoint? _userPos;
  bool _loadingPos = false;

  @override
  void initState() {
    super.initState();
    _loadPosition();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPosition() async {
    setState(() => _loadingPos = true);
    final pos = await LocationService.getCurrentPosition();
    if (!mounted) return;
    setState(() {
      _userPos = pos;
      _loadingPos = false;
    });
  }

  double? _distanceMeters(EventObj event) {
    if (_userPos == null || event.place == null) return null;
    return Geolocator.distanceBetween(
      _userPos!.latitude,
      _userPos!.longitude,
      event.place!.latitude,
      event.place!.longitude,
    );
  }

  List<EventObj> _filterEvents(List<EventObj> events) {
    final q = _query.trim().toLowerCase();

    final filtered = events.where((ev) {
      final matchesQuery = q.isEmpty ||
          ev.title.toLowerCase().contains(q) ||
          (ev.description ?? '').toLowerCase().contains(q);

      final evCat = EventEnum.fromString(ev.category);
      final matchesCat =
          _selectedCategory == null || evCat == _selectedCategory;

      final dist = _distanceMeters(ev);
      final matchesNearby = !_onlyNearby || (dist != null && dist <= 15000);

      return matchesQuery && matchesCat && matchesNearby;
    }).toList();

    if (_userPos != null) {
      filtered.sort((a, b) {
        final da = _distanceMeters(a) ?? double.infinity;
        final db = _distanceMeters(b) ?? double.infinity;
        return da.compareTo(db);
      });
    } else {
      filtered.sort((a, b) => a.start.compareTo(b.start));
    }

    return filtered;
  }

  void _openDetail(EventObj event) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EventDetailPage(eventId: event.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: l10n.eventTitleLabel,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _query = '');
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              FilterChip(
                selected: _selectedCategory == null,
                label: Text(l10n.home),
                onSelected: (_) => setState(() => _selectedCategory = null),
              ),
              const SizedBox(width: 8),
              ...EventEnum.values.map(
                    (cat) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: _selectedCategory == cat,
                    label: Text(cat.localizedLabel(context)),
                    onSelected: (selected) => setState(() {
                      _selectedCategory = selected ? cat : null;
                    }),
                  ),
                ),
              ),
              FilterChip(
                selected: _onlyNearby,
                avatar: _loadingPos
                    ? const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.near_me, size: 16),
                label: const Text('15 km'),
                onSelected: (selected) async {
                  if (selected && _userPos == null) {
                    await _loadPosition();
                  }
                  if (!mounted) return;
                  setState(() => _onlyNearby = selected);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(
          stream: _eventService.streamEventQuery(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('${snapshot.error}'));
            }

            final docs = snapshot.data?.docs ?? const [];
            final events = docs
                .map((d) => EventObj.fromMap(d.id, d.data()))
                .toList();
            final results = _filterEvents(events);

            if (results.isEmpty) {
              return Center(child: Text(l10n.eventDescriptionPreview));
            }

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final ev = results[index];
                final dist = _distanceMeters(ev);
                final trailing = dist != null
                    ? '${(dist / 1000).toStringAsFixed(1)} km'
                    : null;

                return EventCards(
                  event: ev,
                  trailing: trailing,
                  onTap: () => _openDetail(ev),
                );
              },
            );
          },
          ),
        ),
      ],
    );
  }
}