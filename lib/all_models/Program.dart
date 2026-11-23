import 'package:singularity/all_models/Department.dart';

class Program {
  final int? id;
  final Department? department;
  final String? programName;
  final String? shortForm;
  final String? programCode;
  final int? durationYears;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  const Program(
      {this.id,
        this.department,
        this.programName,
        this.shortForm,
        this.programCode,
        this.durationYears,
        this.isActive,
        this.createdAt,
        this.updatedAt});
  factory Program.fromJson(Map<String, dynamic> json) => Program(
      id: json['id'] ??0,
      department: json['department'] is Map
          ? Department.fromJson(json['department'])
          : null,
      programName: json['program_name']?.toString(),
      shortForm: json['short_form']?.toString(),
      programCode: json['program_code']?.toString(),
      durationYears: json['duration_years'] is num
          ? (json['duration_years'] as num).toInt()
          : null,
      isActive: json['is_active'] is bool ? json['is_active'] : null,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.tryParse(json['created_at'].toString()),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.tryParse(json['updated_at'].toString()));

  Map<String, dynamic> toJson() => {
    'id': id,
    'department': department?.toJson(),
    'program_name': programName,
    'short_form': shortForm,
    'program_code': programCode,
    'duration_years': durationYears,
    'is_active': isActive,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String()
  };
}
