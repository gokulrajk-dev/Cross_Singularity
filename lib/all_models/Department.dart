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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['department_name'] = this.departmentName;
    data['department_code'] = this.departmentCode;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['college'] = this.college?.toJson();
    return data;
  }
}
