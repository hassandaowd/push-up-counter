// lib/models/session.dart
import 'dart:convert';

class Session {
  final String id;
  final DateTime date;
  final int count;
  final int durationSeconds;
  final double calories;

  Session({
    required this.id,
    required this.date,
    required this.count,
    required this.durationSeconds,
    required this.calories,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'count': count,
      'durationSeconds': durationSeconds,
      'calories': calories,
    };
  }

  factory Session.fromMap(Map<String, dynamic> map) {
    return Session(
      id: map['id'],
      date: DateTime.parse(map['date']),
      count: map['count'],
      durationSeconds: map['durationSeconds'],
      calories: (map['calories'] as num).toDouble(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Session.fromJson(String source) => Session.fromMap(json.decode(source));
}