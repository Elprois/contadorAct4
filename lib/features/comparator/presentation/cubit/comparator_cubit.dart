import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'comparator_state.dart';

class ComparatorCubit extends Cubit<ComparatorState> {
  ComparatorCubit() : super(const ComparatorState());

  void updateNumber1(String value) {
    final double? number = double.tryParse(value);
    emit(state.copyWith(number1: number));
  }

  void updateNumber2(String value) {
    final double? number = double.tryParse(value);
    emit(state.copyWith(number2: number));
  }

  void updateNumber3(String value) {
    final double? number = double.tryParse(value);
    emit(state.copyWith(number3: number));
  }

  void calculateLargestNumber() {
    final List<double> numbers = [
      state.number1,
      state.number2,
      state.number3,
    ].whereType<double>().toList();

    if (numbers.isEmpty) {
      emit(state.copyWith(largestNumber: null));
      return;
    }
    
    if (numbers.length < 3) {
      emit(state.copyWith(largestNumber: null));
      return;
    }

    final double largest = numbers.reduce(max);
    emit(state.copyWith(largestNumber: largest));
  }

  void reset() {
    emit(const ComparatorState());
  }
}
