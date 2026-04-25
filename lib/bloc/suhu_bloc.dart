import 'package:flutter_bloc/flutter_bloc.dart';
import 'suhu_event.dart';
import 'suhu_state.dart';

class SuhuBloc extends Bloc<SuhuEvent, SuhuState> {
  SuhuBloc() : super(SuhuInitial()) {
    on<ConvertSuhu>((event, emit) {
      final hasil = (event.nilai * 9 / 5) + 32;
      emit(SuhuResult(hasil));
    });
  }
}