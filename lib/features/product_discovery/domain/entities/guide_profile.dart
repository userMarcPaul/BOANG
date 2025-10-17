import 'package:equatable/equatable.dart';

class GuideProfile extends Equatable {
  final String id;
  final String name;
  final String bio;
  final double rating;
  final int experienceYears;
  final String profileImageUrl;

  const GuideProfile({
    required this.id,
    required this.name,
    required this.bio,
    required this.rating,
    required this.experienceYears,
    required this.profileImageUrl,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        bio,
        rating,
        experienceYears,
        profileImageUrl,
      ];
}
