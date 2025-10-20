// lib/features/guide/domain/entities/guide_entity.dart
import 'package:equatable/equatable.dart';

class GuideEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? bio;
  final String? contactNumber;
  final String? experience; // e.g., "5 years as mountain guide"
  final String? certifications; // file URLs or descriptions
  final String? photoUrl;
  final bool isVerified;
  final String verificationStatus; // pending, approved, rejected
  final DateTime? createdAt;

  const GuideEntity({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
    this.contactNumber,
    this.experience,
    this.certifications,
    this.photoUrl,
    this.isVerified = false,
    this.verificationStatus = 'pending',
    this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        bio,
        contactNumber,
        experience,
        certifications,
        photoUrl,
        isVerified,
        verificationStatus,
        createdAt,
      ];
}
