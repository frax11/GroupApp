import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:group_app/model/support/util/event_Enum.dart';

class EventWiewer extends StatefulWidget {
  const EventWiewer({super.key, this.eventId});

  final String? eventId;

  @override
  State<EventWiewer> createState() => _EventWiewerState();
}

class _EventWiewerState extends State<EventWiewer> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final docId =
        widget.eventId ??
        (ModalRoute.of(context)?.settings.arguments as String?);

    if (docId == null || docId.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('Evento non specificato')),
      );
    }

    final ref = FirebaseFirestore.instance.collection('events').doc(docId);
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(title: const Text('Dettaglio evento')),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: ref.snapshots(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError || !snap.hasData || !snap.data!.exists) {
            return const Center(child: Text('Evento non trovato'));
          }

          final data = snap.data!.data()!;
          final title = (data['title'] ?? '').toString();
          final description = (data['description'] ?? '').toString();
          final category = EventEnum.fromString(data['category']?.toString());
          final maxParticipants =
              (data['maxParticipants'] as num?)?.toInt() ?? 0;
          final participants = List<String>.from(
            data['participants'] ?? const [],
          );
          final joined = uid != null && participants.contains(uid);
          final isFull =
              maxParticipants > 0 && participants.length >= maxParticipants;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  height: 200,
                  child: Image.asset(category.assetPath, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Chip(label: Text(category.localizedLabel(context))),
                  const Spacer(),
                  Text('${participants.length}/$maxParticipants'),
                ],
              ),
              const SizedBox(height: 8),
              Text(title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(description),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: (uid == null || _busy || (!joined && isFull))
                    ? null
                    : () => _toggleJoin(ref, uid, joined),
                child: Text(joined ? 'Esci' : 'Partecipa'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _toggleJoin(
    DocumentReference ref,
    String uid,
    bool joined,
  ) async {
    setState(() => _busy = true);
    try {
      await ref.update({
        'participants': joined
            ? FieldValue.arrayRemove([uid])
            : FieldValue.arrayUnion([uid]),
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
