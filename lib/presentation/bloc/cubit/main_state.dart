part of 'main_cubit.dart';

sealed class MainState {}

final class MainInitial extends MainState {}

final class Loading extends MainState {}

final class Loaded extends MainState {
  List<Car> entities;
  Loaded(this.entities);
}

final class Error extends MainState {
  String message;
  Error(this.message);
}
