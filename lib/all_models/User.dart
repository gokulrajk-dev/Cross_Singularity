class User {
  final int? id;
  final String? username;
  final String? email;
  final String? registerNo;
  final String? firstName;
  final String? lastName;

  const User(
      {this.id,
        this.username,
        this.email,
        this.registerNo,
        this.firstName,
        this.lastName});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] ?? 0,
    username: json['username']?.toString(),
    email: json['email']?.toString(),
    registerNo: json['register_no']?.toString(),
    firstName: json['first_name']?.toString(),
    lastName: json['last_name']?.toString(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'email': email,
    'register_no': registerNo,
    'first_name': firstName,
    'last_name': lastName
  };
}
