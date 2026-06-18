class UserModel {
  final String gender;
  final int age;
  final double weight;
  final double height;
  final String goal;

  UserModel({
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
    required this.goal,
  });
  copyWith({
    String? gender,
    int? age,
    double? weight,
    double? height,
    String? goal,
  }) {
    return UserModel(
      gender: gender ?? this.gender,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      goal: goal ?? this.goal,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      gender: json['gender'],
      age: json['age'],
      weight: (json['weight'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      goal: json['goal'],
    );
  }
}
