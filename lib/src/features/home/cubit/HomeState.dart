
import 'package:exam_project3/src/core/model/FitnessModel.dart';
import 'package:flutter/cupertino.dart';

class HomeState {
  final String? errorText;
  final bool isLoading;
  final List<FitnessModel> exercises;
  final HomeStatus status;
  HomeState({
    this.status = HomeStatus.initial,
    this.errorText,
    this.exercises = const [],
    this.isLoading = false,
  });
}

enum HomeStatus { initial, loading, error, success }

ValueNotifier<bool> noMoreData = ValueNotifier(false);
