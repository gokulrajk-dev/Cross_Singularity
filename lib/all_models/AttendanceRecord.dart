import 'package:intl/intl.dart';
import 'package:singularity/all_models/AttendanceSession.dart';
import 'package:singularity/feature/attendance_record/data/StudentEnrollment.dart';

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
            ? AttendanceSession.fromJson(
                Map<String, dynamic>.from(j['session']))
            : null,
        enrollment: j['enrollment'] is Map
            ? StudentEnrollment.fromJson(
                Map<String, dynamic>.from(j['enrollment']))
            : null,
        status: j['status']?.toString(),
        timing: parseDate(
          j['timing'],
          format: 'dd MMM yyyy',
        ),
        entryTime: parseDate(
          j['entry_time'],
          format: 'hh:mm a',
        ),
        exitTime: parseDate(
          j['exit_time'],
          format: 'hh:mm a',
        ),
        recognizedAt: parseDate(
          j['recognized_at'],
          format: 'dd MMM yyyy, hh:mm a',
        ),
        updatedAt: parseDate(
          j['updated_at'],
          format: 'dd MMM yyyy, hh:mm a',
        ),
        confidenceScore: j['confidence_score'] is num
            ? (j['confidence_score'] as num).toDouble()
            : null,
        markedByAi: j['marked_by_ai'] is bool ? j['marked_by_ai'] : null,
      );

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

  static DateTime? parseDate(
    dynamic value, {
    String format = 'yyyy-MM-dd',
  }) {
    if (value == null) return null;

    try {
      return DateFormat(format).parse(value.toString());
    } catch (_) {
      return null;
    }
  }
}
