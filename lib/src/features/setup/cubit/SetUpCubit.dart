import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widget/GoalWidget.dart';
import 'SetUpState.dart';

class SetupCubit extends Cubit<SetupState> {
  SetupCubit() : super(const SetupState());

  void selectGender(String gender) {
    emit(
      state.copyWith(
        gender: gender,
      ),
    );
  }

  void selectAge(int age) {
    emit(
      state.copyWith(
        age: age,
      ),
    );
  }

  void selectWeight(double weight) {
    emit(
      state.copyWith(
        weight: weight,
      ),
    );
  }

  void selectHeight(double height) {
    emit(
      state.copyWith(
        height: height,
      ),
    );
  }

  void selectGoal(GoalType goal) {
    emit(
      state.copyWith(
        goal: goal,
      ),
    );
  }

  Future<void> submitSetup() async {
    emit(
      state.copyWith(
        status: SetupStatus.loading,
      ),
    );

    try {
      await saveUserSetup();

      emit(
        state.copyWith(
          status: SetupStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SetupStatus.error,
          message: e.toString(),
        ),
      );
    }
  }

  Future<void> saveUserSetup() async {
    if (state.gender == null ||
        state.age == null ||
        state.weight == null ||
        state.height == null ||
        state.goal == null) {
      throw Exception(
        'Please complete all fields',
      );
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception(
        'User not found',
      );
    }

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set(
      {
        'uid': user.uid,
        'email': user.email,
        'gender': state.gender,
        'age': state.age,
        'weight': state.weight,
        'height': state.height,
        'goal': state.goal.toString(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(
        merge: true,
      ),
    );
  }
}