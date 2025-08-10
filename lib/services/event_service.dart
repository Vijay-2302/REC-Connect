import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/event.dart';

class EventService {
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static FirebaseAuth auth = FirebaseAuth.instance;
  
  static String adminEmail = 'boipemoulloubro-6012@yopmail.com';
  
  static bool isCurrentUserAdmin() {
    User? user = auth.currentUser;
    if (user == null) {
      return false;
    }
    if (user.email == adminEmail) {
      return true;
    }
    return false;
  }
  
  static String? getCurrentUserEmail() {
    return auth.currentUser?.email;
  }
  
  static Future<bool> addEvent(Event event) async {
    try {
      if (isCurrentUserAdmin() == false) {
        return false;
      }
      await firestore.collection('events').add(event.toMap());
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
  
  static Stream<List<Event>> getUpcomingEvents() {
    return firestore
        .collection('events')
        .where('dateTime', isGreaterThan: Timestamp.now())
        .orderBy('dateTime')
        .snapshots()
        .map((snapshot) {
      List<Event> events = [];
      for (var doc in snapshot.docs) {
        events.add(Event.fromFirestore(doc));
      }
      return events;
    });
  }
  
  static Stream<List<Event>> getAllEvents() {
    return firestore
        .collection('events')
        .orderBy('dateTime', descending: true)
        .snapshots()
        .map((snapshot) {
      List<Event> events = [];
      for (var doc in snapshot.docs) {
        events.add(Event.fromFirestore(doc));
      }
      return events;
    });
  }
  
  static Future<bool> deleteEvent(String eventId) async {
    try {
      if (isCurrentUserAdmin() == false) {
        return false;
      }
      await firestore.collection('events').doc(eventId).delete();
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
  
  static Future<bool> updateEvent(Event event) async {
    try {
      if (isCurrentUserAdmin() == false) {
        return false;
      }
      await firestore.collection('events').doc(event.id).update(event.toMap());
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
