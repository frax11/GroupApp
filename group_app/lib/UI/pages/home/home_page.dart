import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:group_app/UI/pages/home/event_detail_page.dart';
import 'package:group_app/UI/widgets/event_cards.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/objects/event_obj.dart';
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

  void _openDetail(BuildContext context, EventObj event) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EventDetailPage(eventId: event.id),
      ),
    );
  }

  List<EventObj> _nearestEvents(List<EventObj> events, {int limit = 5}) {
    final withPlace = events.where((e) => e.place != null).toList();
    if (_userPos == null) {
      return withPlace.take(limit).toList();
    }

    withPlace.sort((a, b) {
      final da = Geolocator.distanceBetween(
        _userPos!.latitude,
        _userPos!.longitude,
        a.place!.latitude,
        a.place!.longitude,
      );
      final db = Geolocator.distanceBetween(
        _userPos!.latitude,
        _userPos!.longitude,
        b.place!.latitude,
        b.place!.longitude,
      );
      return da.compareTo(db);
    });

    return withPlace.take(limit).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      body: StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(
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

        final myEvents = uid == null
            ? const <EventObj>[]
            : docs.where((d) {
          final data = d.data();
          final participants =
          List<String>.from(data['participants'] ?? const []);
          final followers =
          List<String>.from(data['followers'] ?? const []);
          return participants.contains(uid) || followers.contains(uid);
        }).map((d) => EventObj.fromMap(d.id, d.data())).toList();

        return ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            if (nearest.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  //TO-DO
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
                  onTap: (index) => _openDetail(context, nearest[index]),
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
              child: Text(
                //TO-DO
                l10n.appTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            if (myEvents.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Text(l10n.eventDescriptionPreview),
              )
            else
              ...myEvents.map(
                    (ev) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: EventCards(
                    event: ev,
                    onTap: () => _openDetail(context, ev),
                  ),
                ),
              ),
          ],
        );
      },
      ),
    );
  }
}