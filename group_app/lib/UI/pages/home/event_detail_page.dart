import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/objects/event_obj.dart';
import 'package:group_app/model/support/util/event_Enum.dart';
import 'package:group_app/services/event_service.dart';

class EventDetailPage extends StatefulWidget {
  const EventDetailPage({super.key, required this.eventId});

  final String eventId;

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  final _eventService = EventService();
  bool _busy = false;

  Future<void> _toggleJoin(String uid, bool joined, bool isFull) async {
    if (_busy || (!joined && isFull)) return;
    setState(() => _busy = true);
    try {
      await _eventService.toggleParticipant(widget.eventId, uid, joined);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _toggleFollow(String uid, bool following) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _eventService.toggleFollower(widget.eventId, uid, following);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      appBar: AppbarWidget(title: l10n.home),
      body: StreamBuilder<DocumentSnapshot<Map<String,dynamic>>>(
      stream: _eventService.streamEventDoc(widget.eventId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data?.data();
        if (data == null) {
          return Center(child: Text(l10n.eventDescriptionPreview));
        }

        final event = EventObj.fromMap(snapshot.data!.id, data);
        final cat = EventEnum.fromString(event.category);
        final participants = event.participants ?? const <String>[];
        final followers = List<String>.from(data['followers'] ?? const []);
        final joined = uid != null && participants.contains(uid);
        final following = uid != null && followers.contains(uid);
        final maxP = event.maxParticipants ?? 0;
        final isFull = maxP > 0 && participants.length >= maxP;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 210,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(cat.assetPath, fit: BoxFit.cover),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black54],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 14,
                      right: 14,
                      bottom: 12,
                      child: Text(
                        event.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Chip(label: Text(cat.localizedLabel(context))),
                const SizedBox(width: 8),
                Text(
                  maxP > 0
                      ? '${participants.length}/$maxP'
                      : '${participants.length}',
                ),
              ],
            ),
            if (event.description != null && event.description!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(event.description!),
            ],
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.schedule),
              title: Text(l10n.dateTimeLabel),
              subtitle: Text('${event.start}'),
            ),
            if (event.place != null)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.place),
                title: Text(l10n.selectedLocationLabel),
                subtitle: Text(
                  '${event.place!.latitude.toStringAsFixed(5)}, '
                      '${event.place!.longitude.toStringAsFixed(5)}',
                ),
              ),
            const SizedBox(height: 20),
            if (uid == null)
              Text(l10n.notAuthenticated)
            else
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _busy || (!joined && isFull)
                          ? null
                          : () => _toggleJoin(uid, joined, isFull),
                      icon: Icon(joined ? Icons.check : Icons.group_add),
                      label: Text(l10n.submit),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : () => _toggleFollow(uid, following),
                    icon: Icon(
                      following ? Icons.bookmark : Icons.bookmark_border,
                    ),
                    label: Text('${followers.length}'),
                  ),
                ],
              ),
          ],
        );
      },
      ),
    );
  }
}
