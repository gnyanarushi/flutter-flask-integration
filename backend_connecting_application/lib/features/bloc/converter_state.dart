part of 'converter_bloc.dart';

@immutable
abstract class ConverterState {}

class ConverterInitial extends ConverterState {}

class ConvertedDataLoadedState extends ConverterState{
  final String ouput;
  ConvertedDataLoadedState({required this.ouput});
}
