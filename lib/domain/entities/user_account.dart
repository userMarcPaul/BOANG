import 'package:equatable/equatable.dart';

/// Enum for defining user roles for authorization.
enum UserRole { client, guide, admin }

/// Represents a user account in the system.
class UserAccount extends Equatable {
  final String id;              // Firebase UID
  final String email;
  final String displayName;
  final String? photoUrl;
  final UserRole role;
  final bool emailVerified;

  const UserAccount({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    required this.role,
    required this.emailVerified,
  });

  /// Create a new instance with updated fields.
  UserAccount copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    UserRole? role,
    bool? emailVerified,
  }) {
    return UserAccount(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      emailVerified: emailVerified ?? this.emailVerified,
    );
  }

  @override
  List<Object?> get props => [id, email, displayName, photoUrl, role, emailVerified];
}
