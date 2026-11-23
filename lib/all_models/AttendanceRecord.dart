import 'package:singularity/all_models/AttendanceSession.dart';
import 'package:singularity/all_models/StudentEnrollment.dart';

class AttendanceRecord {
  final int? id;
  final AttendanceSession? session;
  final StudentEnrollment? enrollment;
  final String? status;
  final DateTime? timing;
  final DateTime? entryTime;
  final DateTime? exitTime;
  final DateTime? recognizedAt;
  final double? confidenceScore;
  final bool? markedByAi;
  final DateTime? updatedAt;

  const AttendanceRecord(
      {this.id,
      this.session,
      this.enrollment,
      this.status,
      this.timing,
      this.entryTime,
      this.exitTime,
      this.recognizedAt,
      this.confidenceScore,
      this.markedByAi,
      this.updatedAt});

  factory AttendanceRecord.fromJson(Map<String, dynamic> j) => AttendanceRecord(
      id: j['id'] is num ? (j['id'] as num).toInt() : null,
      session: j['session'] is Map
          ? AttendanceSession.fromJson(Map<String, dynamic>.from(j['session']))
          : null,
      enrollment: j['enrollment'] is Map
          ? StudentEnrollment.fromJson(
              Map<String, dynamic>.from(j['enrollment']))
          : null,
      status: j['status']?.toString(),
      timing: j['timing'] == null
          ? null
          : DateTime.tryParse(j['timing'].toString()),
      entryTime: j['entry_time'] == null
          ? null
          : DateTime.tryParse(j['entry_time'].toString()),
      exitTime: j['exit_time'] == null
          ? null
          : DateTime.tryParse(j['exit_time'].toString()),
      recognizedAt: j['recognized_at'] == null
          ? null
          : DateTime.tryParse(j['recognized_at'].toString()),
      confidenceScore: j['confidence_score'] is num
          ? (j['confidence_score'] as num).toDouble()
          : null,
      markedByAi: j['marked_by_ai'] is bool ? j['marked_by_ai'] : null,
      updatedAt: j['updated_at'] == null
          ? null
          : DateTime.tryParse(j['updated_at'].toString()));

  Map<String, dynamic> toJson() => {
        'id': id,
        'session': session?.toJson(),
        'enrollment': enrollment?.toJson(),
        'status': status,
        'timing': timing?.toIso8601String(),
        'entry_time': entryTime?.toIso8601String(),
        'exit_time': exitTime?.toIso8601String(),
        'recognized_at': recognizedAt?.toIso8601String(),
        'confidence_score': confidenceScore,
        'marked_by_ai': markedByAi,
        'updated_at': updatedAt?.toIso8601String()
      };
}
