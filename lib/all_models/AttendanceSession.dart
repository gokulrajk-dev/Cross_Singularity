import 'package:singularity/all_models/TimetablePeriod.dart';

class AttendanceSession {
  final int? id;
  final TimetablePeriod? timetablePeriod;
  final DateTime? date;
  final DateTime? startedAt;
  final DateTime? endedAt;
  final bool? isCompleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const AttendanceSession(
      {this.id,
      this.timetablePeriod,
      this.date,
      this.startedAt,
      this.endedAt,
      this.isCompleted,
      this.createdAt,
      this.updatedAt});

  factory AttendanceSession.fromJson(Map<String, dynamic> j) =>
      AttendanceSession(
          id: j['id'] is num ? (j['id'] as num).toInt() : null,
          timetablePeriod: j['timetable_period'] is Map
              ? TimetablePeriod.fromJson(
                  Map<String, dynamic>.from(j['timetable_period']))
              : null,
          date: j['date'] == null
              ? null
              : DateTime.tryParse(j['date'].toString()),
          startedAt: j['started_at'] == null
              ? null
              : DateTime.tryParse(j['started_at'].toString()),
          endedAt: j['ended_at'] == null
              ? null
              : DateTime.tryParse(j['ended_at'].toString()),
          isCompleted: j['is_completed'] is bool ? j['is_completed'] : null,
          createdAt: j['created_at'] == null
              ? null
              : DateTime.tryParse(j['created_at'].toString()),
          updatedAt: j['updated_at'] == null
              ? null
              : DateTime.tryParse(j['updated_at'].toString()));

  Map<String, dynamic> toJson() => {
        'id': id,
        'timetable_period': timetablePeriod?.toJson(),
        'date': date?.toIso8601String(),
        'started_at': startedAt?.toIso8601String(),
        'ended_at': endedAt?.toIso8601String(),
        'is_completed': isCompleted,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
