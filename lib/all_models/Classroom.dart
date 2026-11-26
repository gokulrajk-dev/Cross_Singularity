import 'package:singularity/all_models/Program.dart';

import 'package:singularity/shared/models/Teacher.dart';

class Classroom {
  final int? id;
  final Program? program;
  final Teacher? classTeacher;
  final String? className;
  final String? section;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Classroom(
      {this.id,
      this.program,
      this.classTeacher,
      this.className,
      this.section,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory Classroom.fromJson(Map<String, dynamic> j) => Classroom(
      id: j['id'] ?? 0,
      program: j['program'] is Map
          ? Program.fromJson(Map<String, dynamic>.from(j['program']))
          : null,
      classTeacher: j['class_teacher'] is Map
          ? Teacher.fromJson(Map<String, dynamic>.from(j['class_teacher']))
          : null,
      className: j['class_name']?.toString(),
      section: j['section']?.toString(),
      isActive: j['is_active'] is bool ? j['is_active'] : null,
      createdAt: j['created_at'] == null
          ? null
          : DateTime.tryParse(j['created_at'].toString()),
      updatedAt: j['updated_at'] == null
          ? null
          : DateTime.tryParse(j['updated_at'].toString()));

  Map<String, dynamic> toJson() => {
        'id': id,
        'program': program?.toJson(),
        'class_teacher': classTeacher?.toJson(),
        'class_name': className,
        'section': section,
        'is_active': isActive,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
