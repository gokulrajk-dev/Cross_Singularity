import 'package:singularity/all_models/Classroom.dart';
import 'package:singularity/all_models/SubjectTeacher.dart';

class TimetablePeriod {
  final int? id;
  final Classroom? classroom;
  final SubjectTeacher? subjectTeacher;
  final int? dayOfWeek;
  final int? periodNumber;
  final String? startTime;
  final String? endTime;
  final String? academicYear;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const TimetablePeriod(
      {this.id,
      this.classroom,
      this.subjectTeacher,
      this.dayOfWeek,
      this.periodNumber,
      this.startTime,
      this.endTime,
      this.academicYear,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory TimetablePeriod.fromJson(Map<String, dynamic> j) => TimetablePeriod(
      id: j['id'] ?? 0,
      classroom: j['classroom'] is Map
          ? Classroom.fromJson(j['classroom'])
          : null,
      subjectTeacher: j['subject_teacher'] is Map
          ? SubjectTeacher.fromJson(
              j['subject_teacher'])
          : null,
      dayOfWeek:
          j['day_of_week'] is num ? (j['day_of_week'] as num).toInt() : null,
      periodNumber: j['period_number'] is num
          ? (j['period_number'] as num).toInt()
          : null,
      startTime: j['start_time']?.toString(),
      endTime: j['end_time']?.toString(),
      academicYear: j['academic_year']?.toString(),
      isActive: j['is_active'] is bool ? j['is_active'] : null,
      createdAt: j['created_at'] == null
          ? null
          : DateTime.tryParse(j['created_at'].toString()),
      updatedAt: j['updated_at'] == null
          ? null
          : DateTime.tryParse(j['updated_at'].toString()));

  Map<String, dynamic> toJson() => {
        'id': id,
        'classroom': classroom?.toJson(),
        'subject_teacher': subjectTeacher?.toJson(),
        'day_of_week': dayOfWeek,
        'period_number': periodNumber,
        'start_time': startTime,
        'end_time': endTime,
        'academic_year': academicYear,
        'is_active': isActive,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
