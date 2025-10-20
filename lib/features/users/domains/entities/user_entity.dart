// lib/features/user/domain/entities/user_entity.dart
import 'package:equatable/equatable.dart';

enum UserRole {
  tourist,
  guide,
  admin,
}

class UserEntity extends Equatable {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;
  final UserRole role;
  final String? contactNumber;
  final String? location;
  final bool isVerified; // for guides (verification status)

  const UserEntity({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    this.photoUrl,
    this.contactNumber,
    this.location,
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [uid, name, email, role, isVerified];
}
