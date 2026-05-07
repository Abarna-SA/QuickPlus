/// Auth API response and request models — plain Dart (no codegen)

class AuthResponse {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;
  final AuthUser user;

  const AuthResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      tokenType: json['token_type'] as String,
      expiresIn: json['expires_in'] as int,
      user: AuthUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}

class AuthUser {
  final String id;
  final String email;
  final String username;
  final String role;
  final bool isEmailVerified;
  final String? firstName;
  final String? lastName;
  final String? avatarPath;

  const AuthUser({
    required this.id,
    required this.email,
    required this.username,
    required this.role,
    this.isEmailVerified = false,
    this.firstName,
    this.lastName,
    this.avatarPath,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      role: json['role'] as String,
      isEmailVerified: json['is_email_verified'] as bool? ?? false,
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
        'first_name': firstName,
        'last_name': lastName,
        'avatarPath': avatarPath,
      };

  AuthUser copyWith({
    String? id,
    String? email,
    String? username,
    String? role,
    bool? isEmailVerified,
    String? firstName,
    String? lastName,
    String? avatarPath,
  }) {
    return AuthUser(
      id: id ?? this.id,
      email: email ?? this.email,
      username: username ?? this.username,
      role: role ?? this.role,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}

class LoginRequest {
  final String email;
  final String password;
  final String deviceId;
  final String? deviceName;
  final String? deviceType;

  const LoginRequest({
    required this.email,
    required this.password,
    required this.deviceId,
    this.deviceName,
    this.deviceType,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
        'device_id': deviceId,
        if (deviceName != null) 'device_name': deviceName,
        if (deviceType != null) 'device_type': deviceType,
      };
}

class RegisterRequest {
  final String email;
  final String username;
  final String password;

  const RegisterRequest({
    required this.email,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'username': username,
        'password': password,
      };
}
