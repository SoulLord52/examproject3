import 'package:meta/meta.dart';

import '../widget/GoalWidget.dart';

enum SetupStatus {
  initial,
  loading,
  success,
  error,
}

@immutable
class SetupState {
  final SetupStatus status;
  final String? message;

  final String? gender;
  final int? age;
  final double? weight;
  final double? height;
  final GoalType? goal;

  const SetupState({
    this.status = SetupStatus.initial,
    this.message,
    this.gender,
    this.age,
    this.weight,
    this.height,
    this.goal,
  });

  SetupState copyWith({
    SetupStatus? status,
    String? message,
    String? gender,
    int? age,
    double? weight,
    double? height,
    GoalType? goal,
  }) {
    return SetupState(
      status: status ?? this.status,
      message: message ?? this.message,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      goal: goal ?? this.goal,
    );
  }
}