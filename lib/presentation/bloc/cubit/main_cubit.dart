import 'package:bloc/bloc.dart';
import 'package:geeks_pro/data/mock_data.dart';
import 'package:geeks_pro/domain/entities/car.dart';

part 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitial());

  void loadCars() {
    emit(Loaded(mockData));
  }
}
