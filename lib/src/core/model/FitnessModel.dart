class FitnessModel {
  final String id;
  final String title;
  final String image;
  final String duration;
  final String kcal;

  FitnessModel({
    required this.id,
    required this.title,
    required this.image,
    required this.duration,
    required this.kcal,
  });

  factory FitnessModel.fromJson(
      Map<String, dynamic> json,
      String id,
      ) {
    return FitnessModel(
      id: id,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      duration: json['duration'] ?? '',
      kcal: json['Kcal'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'image': image,
      'duration': duration,
      'Kcal': kcal,
    };
  }

  FitnessModel copyWith({
    String? id,
    String? title,
    String? image,
    String? duration,
    String? kcal,
  }) {
    return FitnessModel(
      id: id ?? this.id,
      title: title ?? this.title,
      image: image ?? this.image,
      duration: duration ?? this.duration,
      kcal: kcal ?? this.kcal,
    );
  }
}