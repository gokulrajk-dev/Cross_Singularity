

import 'package:singularity/shared/models/User.dart';

class Student {
  final int? id;
  final User? user;
  final int? serialNumber;
  final String? idCard;
  final String? profileImage;
  final String? phone;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Student(
      {this.id,
      this.user,
      this.serialNumber,
      this.idCard,
      this.profileImage,
      this.phone,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  factory Student.fromJson(Map<String, dynamic> j) => Student(
      id: j['id'] ?? 0,
      user: j['user'] is Map
          ? User.fromJson(j['user'])
          : null,
      serialNumber: j['s_no'] is num ? (j['s_no'] as num).toInt() : null,
      idCard: j['Idcard']?.toString() ?? j['idcard']?.toString(),
      profileImage: j['profile_image']?.toString(),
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
        's_no': serialNumber,
        'Idcard': idCard,
        'profile_image': profileImage,
        'phone': phone,
        'is_active': isActive,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String()
      };
}
