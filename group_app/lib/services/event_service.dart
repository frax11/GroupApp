import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:group_app/model/objects/event_obj.dart';

class EventService {
  final _events = FirebaseFirestore.instance.collection('events');

  Future<String> createEvent(EventObj event) async {
    final doc = _events.doc();
    final data = event.toMap()..['id'] = doc.id;
    await doc.set(data);
    return doc.id;
  }


  Future<void> toggleParticipant(String eventId, String uid, bool joined) {
    return _events.doc(eventId).update({
      'participants': joined
          ? FieldValue.arrayRemove([uid])
          : FieldValue.arrayUnion([uid]),
    });
  }

  Future<void> toggleFollower(String eventId, String uid, bool following) {
    return _events.doc(eventId).update({
      'followers': following
          ? FieldValue.arrayRemove([uid])
          : FieldValue.arrayUnion([uid]),
    });
  }

  Stream<DocumentSnapshot<Map<String,dynamic>>> streamEventDoc(String eventId) {
    return _events.doc(eventId).snapshots();
  }
  Stream<QuerySnapshot<Map<String,dynamic>>> streamEventQuery() {
    return _events.snapshots();
  }
}