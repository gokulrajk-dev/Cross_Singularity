import 'package:singularity/all_models/College.dart';

class Department {
  final int? id;
  final String? departmentName;
  final String? departmentCode;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final College? college;

  Department({this.id,
    this.departmentName,
    this.departmentCode,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.college});

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
        id : json['id'] ?? 0,
        departmentName : json['department_name']?.toString(),
        departmentCode : json['department_code']?.toString(),
        isActive : json['is_active']?? false,
        createdAt : json['created_at'] == null ?null :DateTime.tryParse(json['create_all'].toString()),
        updatedAt : json['updated_at'] == null ?null :DateTime.tryParse(json['updated_at'].toString()),
        college : json['college']!=null ?College.fromJson(json['college']):null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['department_name'] = departmentName;
    data['department_code'] = departmentCode;
    data['is_active'] = isActive;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['college'] = college?.toJson();
    return data;
  }
}
