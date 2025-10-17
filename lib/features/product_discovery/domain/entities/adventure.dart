import 'package:equatable/equatable.dart';
import 'guide_profile.dart';

class Adventure extends Equatable {
  final String id;
  final String title;
  final String description;
  final String location;
  final double price;
  final String difficulty;
  final int durationHours;
  final int maxGroupSize;
  final double rating;
  final List<String> images;
  final GuideProfile guide;

  const Adventure({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.price,
    required this.difficulty,
    required this.durationHours,
    required this.maxGroupSize,
    required this.rating,
    required this.images,
    required this.guide,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        location,
        price,
        difficulty,
        durationHours,
        maxGroupSize,
        rating,
        images,
        guide,
      ];
}
