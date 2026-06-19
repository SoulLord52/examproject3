import '../../../core/model/FitnessModel.dart';

enum FavoriteStatus { initial, loading, success, error }

class FavoriteState {
  final FavoriteStatus status;
  final List<FitnessModel> favoriteExercises;
  final String? errorMessage;

  FavoriteState({
    this.status = FavoriteStatus.initial,
    this.favoriteExercises = const [],
    this.errorMessage,
  });

  FavoriteState copyWith({
    FavoriteStatus? status,
    List<FitnessModel>? favoriteExercises,
    String? errorMessage,
  }) {
    return FavoriteState(
      status: status ?? this.status,
      favoriteExercises: favoriteExercises ?? this.favoriteExercises,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
