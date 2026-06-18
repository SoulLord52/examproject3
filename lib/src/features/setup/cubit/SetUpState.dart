import 'package:meta/meta.dart';

import '../widget/GoalWidget.dart';

@immutable
class SetupState {
  final String? gender;
  final int? age;
  final double? weight;
  final double? height;
  final GoalType? goal;

  const SetupState({
    this.gender,
    this.age,
    this.weight,
    this.height,
    this.goal,
  });

  SetupState copyWith({
    String? gender,
    int? age,
    double? weight,
    double? height,
    GoalType? goal,
  }) {
    return SetupState(
      gender: gender ?? this.gender,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      goal: goal ?? this.goal,
    );
  }
}