import 'package:singularity/all_models/Program.dart';

class Subject {
  final int? id;
  final Program? program;
  final String? subjectName;
  final String? subjectCode;
  final int? semester;
  final String? category;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Subject(
      {this.id,
      this.program,
      this.subjectName,
      this.subjectCode,
      this.semester,
      this.category,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory Subject.fromJson(Map<String, dynamic> j) => Subject(
      id: j['id'] ?? 0,
      program: j['program'] is Map
          ? Program.fromJson(j['program'])
          : null,
      subjectName: j['subject_name']?.toString(),
      subjectCode: j['subject_code']?.toString(),
      semester: j['semester']?? 0,
      category: j['Category']?.toString() ?? j['category']?.toString(),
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
        'subject_name': subjectName,
        'subject_code': subjectCode,
        'semester': semester,
        'Category': category,
        'is_active': isActive,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
