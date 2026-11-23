class College {
  int? id;
  String? collegeName;
  int? collegeCode;
  String? address;
  String? email;
  String? phone;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  College(
      {this.id,
        this.collegeName,
        this.collegeCode,
        this.address,
        this.email,
        this.phone,
        this.isActive,
        this.createdAt,
        this.updatedAt});

  College.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    collegeName = json['college_name']?.toString();
    collegeCode = json['college_code'] ?? 0;
    address = json['address']?.toString();
    email = json['email']?.toString();
    phone = json['phone']?.toString();
    isActive = json['is_active']?? false;
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['college_name'] = this.collegeName;
    data['college_code'] = this.collegeCode;
    data['address'] = this.address;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
