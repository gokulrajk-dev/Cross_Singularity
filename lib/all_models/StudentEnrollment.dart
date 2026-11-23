
import 'package:singularity/all_models/Classroom.dart';
import 'package:singularity/all_models/Student.dart';

class StudentEnrollment {
  final int? id;
  final Student? student;
  final Classroom? classroom;
  final String? academicYear;
  final int? yearOfStudy;
  final int? semester;
  final bool? isCurrent;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  const StudentEnrollment(
      {this.id,
        this.student,
        this.classroom,
        this.academicYear,
        this.yearOfStudy,
        this.semester,
        this.isCurrent,
        this.createdAt,
        this.updatedAt});
  factory StudentEnrollment.fromJson(Map<String, dynamic> j) =>
      StudentEnrollment(
          id: j['id'] is num ? (j['id'] as num).toInt() : null,
          student: j['student'] is Map
              ? Student.fromJson(Map<String, dynamic>.from(j['student']))
              : null,
          classroom: j['classroom'] is Map
              ? Classroom.fromJson(
              Map<String, dynamic>.from(j['classroom']))
              : null,
          academicYear: j['academic_year']?.toString(),
          yearOfStudy: j['year_of_study'] is num
              ? (j['year_of_study'] as num).toInt()
              : null,
          semester:
          j['semester'] is num ? (j['semester'] as num).toInt() : null,
          isCurrent: j['is_current'] is bool ? j['is_current'] : null,
          createdAt: j['created_at'] == null
              ? null
              : DateTime.tryParse(j['created_at'].toString()),
          updatedAt: j['updated_at'] == null
              ? null
              : DateTime.tryParse(j['updated_at'].toString()));
  Map<String, dynamic> toJson() => {
    'id': id,
    'student': student?.toJson(),
    'classroom': classroom?.toJson(),
    'academic_year': academicYear,
    'year_of_study': yearOfStudy,
    'semester': semester,
    'is_current': isCurrent,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String()
  };
}
