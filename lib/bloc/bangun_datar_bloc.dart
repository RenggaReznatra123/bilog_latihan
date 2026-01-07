import 'package:flutter_bloc/flutter_bloc.dart';
import 'bangun_datar_event.dart';
import 'bangun_datar_state.dart';

class BangunDatarBloc extends Bloc<BangunDatarEvent, BangunDatarState> {
  BangunDatarBloc() : super(BangunDatarInitial()) {
    on<HitungLuasEvent>((event, emit) {
      double luas = event.panjang * event.lebar;
      emit(BangunDatarLuas(luas));
    });

    on<HitungKelilingEvent>((event, emit) {
      double keliling = 2 * (event.panjang + event.lebar);
      emit(BangunDatarKeliling(keliling));
    });

    on<ResetEvent>((event, emit) {
      emit(BangunDatarInitial());
    });
  }
}
