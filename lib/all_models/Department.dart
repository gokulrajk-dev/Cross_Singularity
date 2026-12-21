import 'package:singularity/all_models/College.dart';

class Department {
  final int? id;
  final int? collegeId;
  final College? college;
  final String? departmentName;
  final String? departmentCode;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Department({
    this.id,
    this.collegeId,
    this.college,
    this.departmentName,
    this.departmentCode,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    final collegeData = json['college'];

    return Department(
      id: json['id'] is num ? (json['id'] as num).toInt() : null,

      collegeId: collegeData is num
          ? collegeData.toInt()
          : collegeData is Map
          ? (collegeData['id'] as num?)?.toInt()
          : null,

      college: collegeData is Map
          ? College.fromJson(
        Map<String, dynamic>.from(collegeData),
      )
          : null,

      departmentName: json['department_name']?.toString(),
      departmentCode: json['department_code']?.toString(),

      isActive: json['is_active'] is bool
          ? json['is_active']
          : null,

      createdAt: json['created_at'] == null
          ? null
          : DateTime.tryParse(json['created_at'].toString()),

      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.tryParse(json['updated_at'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'college': college?.toJson() ?? collegeId,
      'department_name': departmentName,
      'department_code': departmentCode,
      'is_active': isActive,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}