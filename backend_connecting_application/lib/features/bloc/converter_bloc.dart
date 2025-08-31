import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'converter_event.dart';
part 'converter_state.dart';

class ConverterBloc extends Bloc<ConverterEvent, ConverterState> {
  ConverterBloc() : super(ConverterInitial()){
    on<SubmitClickedEvent>(submitClickedEvent);
  }

  FutureOr<void> submitClickedEvent(SubmitClickedEvent event, Emitter<ConverterState> emit) {
  }
}
