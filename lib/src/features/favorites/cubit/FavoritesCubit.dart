import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/model/FitnessModel.dart';
import 'FavoritesState.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteState());
  StreamSubscription? _favoritesSubscription;

  void listenFavorites() {
    emit(state.copyWith(status: FavoriteStatus.loading));

    _favoritesSubscription?.cancel();

    _favoritesSubscription = FirebaseFirestore.instance
        .collection('fitness')
        .where('isFavorite', isEqualTo: true)
        .snapshots()
        .listen((snapshot) {
      final favorites = snapshot.docs.map((doc) {
        return FitnessModel.fromJson(doc.data(), doc.id);
      }).toList();
      emit(state.copyWith(
        status: FavoriteStatus.success,
        favoriteExercises: favorites,
      ));
    }, onError: (error) {
      emit(state.copyWith(
        status: FavoriteStatus.error,
        errorMessage: error.toString(),
      ));
    });
  }
}
