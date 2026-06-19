class ProfileModel {
  final String gender;
  final int age;
  final double weight;
  final double height;
  final String goal;
  final String fullName;
  final String email;
  ProfileModel({
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
    required this.goal,
    required this.fullName,
    required this.email
  });
  copyWith({
    String? email,
    String? fullName,
    String? gender,
    int? age,
    double? weight,
    double? height,
    String? goal,
  }) {
    return ProfileModel(
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      goal: goal ?? this.goal,
    );
  }

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? '',
      gender: json['gender'] ?? '',
      age: json['age'] ?? 0,
      weight: (json['weight'] ?? 0).toDouble(),
      height: (json['height'] ?? 0).toDouble(),
      goal: json['goal'] ?? '',
    );
  }
}
