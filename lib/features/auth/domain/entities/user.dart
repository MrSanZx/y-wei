import 'package:equatable/equatable.dart';

/// User entity representing a user in the EcoPoints system
/// Supports both Student and Public user roles
class User extends Equatable {
  final String id;
  final String email;
  final String? phone;
  final String name;
  final String? avatarUrl;
  final UserRole role;
  final int totalPoints;
  final DateTime createdAt;
  final String? schoolName;
  final String? studentId;

  const User({
    required this.id,
    required this.email,
    this.phone,
    required this.name,
    this.avatarUrl,
    required this.role,
    required this.totalPoints,
    required this.createdAt,
    this.schoolName,
    this.studentId,
  });

  /// Check if user is a student
  bool get isStudent => role == UserRole.student;

  /// Check if user is a public user
  bool get isPublic => role == UserRole.publicUser;

  /// Get user initials for avatar placeholder
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  @override
  List<Object?> get props => [
    id,
    email,
    phone,
    name,
    avatarUrl,
    role,
    totalPoints,
    createdAt,
    schoolName,
    studentId,
  ];

  /// Create a copy with updated fields
  User copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    String? avatarUrl,
    UserRole? role,
    int? totalPoints,
    DateTime? createdAt,
    String? schoolName,
    String? studentId,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      totalPoints: totalPoints ?? this.totalPoints,
      createdAt: createdAt ?? this.createdAt,
      schoolName: schoolName ?? this.schoolName,
      studentId: studentId ?? this.studentId,
    );
  }
}

/// User role enum
enum UserRole {
  student,
  publicUser;

  String get displayName {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.publicUser:
        return 'Public User';
    }
  }

  String get value {
    switch (this) {
      case UserRole.student:
        return 'student';
      case UserRole.publicUser:
        return 'public';
    }
  }

  static UserRole fromString(String value) {
    switch (value.toLowerCase()) {
      case 'student':
        return UserRole.student;
      case 'public':
        return UserRole.publicUser;
      default:
        return UserRole.publicUser;
    }
  }
}
