import 'package:singularity/all_models/Department.dart';
import 'package:singularity/shared/models/User.dart';

class Teacher {
  final int? id;
  final User? user;
  final String? employeeId;
  final String? teacherRole;
  final Department? department;
  final String? teacherImage;
  final String? phone;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Teacher(
      {this.id,
      this.user,
      this.employeeId,
      this.teacherRole,
      this.department,
      this.teacherImage,
      this.phone,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory Teacher.fromJson(Map<String, dynamic> j) => Teacher(
      id: j['id'] ?? 0,
      user: j['user'] is Map ? User.fromJson(j['user']) : null,
      employeeId: j['employee_id']?.toString(),
      teacherRole: j['teacher_role']?.toString(),
      department:
          j['department'] is Map ? Department.fromJson(j['department']) : null,
      teacherImage: j['teacher_image']?.toString(),
      phone: j['phone']?.toString(),
      isActive: j['is_active'] is bool ? j['is_active'] : null,
      createdAt: j['created_at'] == null
          ? null
          : DateTime.tryParse(j['created_at'].toString()),
      updatedAt: j['updated_at'] == null
          ? null
          : DateTime.tryParse(j['updated_at'].toString()));

  Map<String, dynamic> toJson() => {
        'id': id,
        'user': user?.toJson(),
        'employee_id': employeeId,
        'teacher_role': teacherRole,
        'department': department?.toJson(),
        'teacher_image': teacherImage,
        'phone': phone,
        'is_active': isActive,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
