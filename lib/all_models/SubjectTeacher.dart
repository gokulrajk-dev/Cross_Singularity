import 'package:singularity/all_models/Classroom.dart';
import 'package:singularity/all_models/Subject.dart';
import 'package:singularity/shared/models/Teacher.dart';



class SubjectTeacher {
  final int? id;
  final Subject? subject;
  final Teacher? teacher;
  final Classroom? classroom;
  final String? academicYear;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SubjectTeacher(
      {this.id,
      this.subject,
      this.teacher,
      this.classroom,
      this.academicYear,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory SubjectTeacher.fromJson(Map<String, dynamic> j) => SubjectTeacher(
      id: j['id'] ??0,
      subject: j['subject'] is Map
          ? Subject.fromJson(j['subject'])
          : null,
      teacher: j['teacher'] is Map
          ? Teacher.fromJson(j['teacher'])
          : null,
      classroom: j['classroom'] is Map
          ? Classroom.fromJson(j['classroom'])
          : null,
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
        'subject': subject?.toJson(),
        'teacher': teacher?.toJson(),
        'classroom': classroom?.toJson(),
        'academic_year': academicYear,
        'is_active': isActive,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
