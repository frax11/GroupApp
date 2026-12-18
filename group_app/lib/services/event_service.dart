import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:group_app/model/objects/event_obj.dart';

class EventService {
  Future addEvent(EventObj event) async {
    FirebaseFirestore.instance.collection("events").add(event.toMap());
  }

  Future deleteEvent(EventObj event) async {}
}
