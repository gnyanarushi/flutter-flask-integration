part of 'converter_bloc.dart';

@immutable
abstract class ConverterEvent {}
class SubmitClickedEvent extends ConverterEvent{
  final String data;

  SubmitClickedEvent({required this.data});
}