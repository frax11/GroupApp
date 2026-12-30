import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:group_app/UI/pages/event/create_event_page.dart';
import 'package:group_app/UI/pages/event/event_detail_page.dart';
import 'package:group_app/UI/widgets/event_cards.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/objects/event_obj.dart';
import 'package:group_app/model/support/util/notification_service.dart';
import 'package:group_app/services/event_service.dart';
import 'package:group_app/services/location_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _eventService = EventService();
  GeoPoint? _userPos;
  bool _onlyCreatedByMe = false;

  @override
  void initState() {
    super.initState();
    _loadPosition();
  }

  Future<void> _loadPosition() async {
    final pos = await LocationService.getCurrentPosition();
    if (!mounted) return;
    setState(() => _userPos = pos);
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

  void _openDetail(EventObj event) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EventDetailPage(eventId: event.id),
      ),
    );
  }

  Future<void> _openEditEvent(EventObj event) async {
    final updated = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => CreateEventPage(initialEvent: event),
      ),
    );
    if (updated == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Evento aggiornato')),
      );
    }
  }

  Future<void> _showOwnerActions(EventObj event) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Modifica evento'),
              onTap: () {
                Navigator.pop(ctx);
                _openEditEvent(event);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: const Text(
                'Elimina evento',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _confirmDeleteEvent(event);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDeleteEvent(EventObj event) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Elimina evento'),
        content: Text('Vuoi eliminare "${event.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annulla'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Elimina'),
          ),
        ],
      ),
    );

    if (ok != true || !mounted) return;

    try {
      await FirebaseFirestore.instance
          .collection('events')
          .doc(event.id)
          .delete();
      await NotificationService.instance.cancelEventReminder(event.id);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$e')),
      );
    }
  }

  List<EventObj> _nearestEvents(List<EventObj> events, {int limit = 5}) {
    final withPlace = events.where((e) => e.place != null).toList();
    if (_userPos == null) {
      return withPlace.take(limit).toList();
    }

    withPlace.sort((a, b) {
      final da = _distanceMeters(a) ?? double.infinity;
      final db = _distanceMeters(b) ?? double.infinity;
      return da.compareTo(db);
    });

    return withPlace.take(limit).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(
    stream: _eventService.streamEventQuery(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      }
      if (snapshot.hasError) {
        return Center(child: Text('${snapshot.error}'));
      }

      final docs = snapshot.data?.docs ?? const [];
      if (docs.isEmpty) {
        return Center(child: Text(l10n.eventDescriptionPreview));
      }

      final events = docs
          .map((d) => EventObj.fromMap(d.id, d.data()))
          .toList();

      final nearest = _nearestEvents(events, limit: 5);

      final joinedOrFollowed = uid == null
          ? const <EventObj>[]
          : docs
          .where((d) {
        final data = d.data();
        final participants =
        List<String>.from(data['participants'] ?? const []);
        final followers =
        List<String>.from(data['followers'] ?? const []);
        return participants.contains(uid) || followers.contains(uid);
      })
          .map((d) => EventObj.fromMap(d.id, d.data()))
          .toList();

      final createdByMe = uid == null
          ? const <EventObj>[]
          : docs
          .where((d) {
        final data = d.data();
        final ownerId = data['createdBy'] as String? ??
            data['ownerId'] as String?;
        return ownerId == uid;
      })
          .map((d) => EventObj.fromMap(d.id, d.data()))
          .toList();

      final bottomEvents = _onlyCreatedByMe ? createdByMe : joinedOrFollowed;

      return ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          if (nearest.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                l10n.home,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 190,
              child: CarouselView(
                itemExtent: 300,
                onTap: (index) => _openDetail(nearest[index]),
                children: nearest
                    .map(
                      (ev) => EventCards(
                    event: ev,
                    height: 190,
                  ),
                )
                    .toList(),
              ),
            ),
            const SizedBox(height: 20),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _onlyCreatedByMe ? 'I miei eventi' : l10n.profile,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SegmentedButton<bool>(
                  showSelectedIcon: false,
                  style: const ButtonStyle(
                    visualDensity: VisualDensity.compact,
                  ),
                  segments: const [
                    ButtonSegment<bool>(
                      value: false,
                      label: Text('Seguiti'),
                    ),
                    ButtonSegment<bool>(
                      value: true,
                      label: Text('Creati'),
                    ),
                  ],
                  selected: {_onlyCreatedByMe},
                  onSelectionChanged: (set) {
                    setState(() => _onlyCreatedByMe = set.first);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (bottomEvents.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Text(
                _onlyCreatedByMe
                    ? 'Non hai ancora creato eventi'
                    : l10n.eventDescriptionPreview,
              ),
            )
          else
            ...bottomEvents.map(
                  (ev) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: EventCards(
                  event: ev,
                  onTap: () => _onlyCreatedByMe
                      ? _showOwnerActions(ev)
                      : _openDetail(ev),
                ),
              ),
            ),
        ],
      );
    },
    );
  }
}