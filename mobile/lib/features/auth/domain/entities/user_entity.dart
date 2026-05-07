/// User entity — core domain model
class UserEntity {
  final String id;
  final String email;
  final String username;
  final String role;
  final bool isEmailVerified;
  final DateTime? lastLoginAt;
  final DateTime createdAt;
  final String? firstName;
  final String? lastName;
  final String? avatarPath;

  const UserEntity({
    required this.id,
    required this.email,
    required this.username,
    required this.role,
    this.isEmailVerified = false,
    this.lastLoginAt,
    required this.createdAt,
    this.firstName,
    this.lastName,
    this.avatarPath,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      role: json['role'] as String,
      isEmailVerified: json['is_email_verified'] as bool? ?? false,
      lastLoginAt: json['last_login_at'] != null
          ? DateTime.parse(json['last_login_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      avatarPath: json['avatarPath'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'username': username,
        'role': role,
        'is_email_verified': isEmailVerified,
        'last_login_at': lastLoginAt?.toIso8601String(),
        'created_at': createdAt.toIso8601String(),
        'first_name': firstName,
        'last_name': lastName,
        'avatarPath': avatarPath,
      };

  UserEntity copyWith({
    String? id,
    String? email,
    String? username,
    String? role,
    bool? isEmailVerified,
    DateTime? lastLoginAt,
    DateTime? createdAt,
    String? firstName,
    String? lastName,
    String? avatarPath,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      username: username ?? this.username,
      role: role ?? this.role,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      createdAt: createdAt ?? this.createdAt,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}
