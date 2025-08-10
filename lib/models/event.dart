import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  String id;
  String title;
  String description;
  DateTime dateTime;
  String location;
  String imageUrl;
  String createdBy;
  DateTime createdAt;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.location,
    required this.imageUrl,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'dateTime': Timestamp.fromDate(dateTime),
      'location': location,
      'imageUrl': imageUrl,
      'createdBy': createdBy,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  static Event fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Event(
      id: doc.id,
      title: data['title'] != null ? data['title'] : '',
      description: data['description'] != null ? data['description'] : '',
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      location: data['location'] != null ? data['location'] : '',
      imageUrl: data['imageUrl'] != null ? data['imageUrl'] : '',
      createdBy: data['createdBy'] != null ? data['createdBy'] : '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}
