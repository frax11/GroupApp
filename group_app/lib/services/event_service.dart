import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:group_app/model/objects/event_obj.dart';

class EventService {
  final _events = FirebaseFirestore.instance.collection('events');

  Stream<QuerySnapshot> stream() {
    return _events.snapshots();
  }

  Future<void> addEvent(EventObj event, BuildContext context) async {
    try {
      await _events.add(event.toMap());
    } on FirebaseException catch (error, stack) {
      debugPrint(error.code);
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.code)));
      }
      return Future.error(error, stack);
    }
  }

  Future<void> getEvent(EventObj event, BuildContext context) async {
    try {
      _events.doc(event.id).get().then((snapshot) {
        return EventObj.fromMap(snapshot.id, snapshot.data()!);
      });
    } on FirebaseException catch (error, stack) {
      debugPrint(error.code);
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.code)));
      }
      return Future.error(error, stack);
    }
  }

  Future<void> deleteEvent(EventObj event, BuildContext context) async {
    try {
      await _events.doc(event.id).delete();
    } on FirebaseException catch (error, stack) {
      debugPrint(error.code);
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.code)));
      }
      return Future.error(error, stack);
    }
  }
}
