import 'package:equatable/equatable.dart';

class ComparatorState extends Equatable {
  final double? number1;
  final double? number2;
  final double? number3;
  final double? largestNumber;

  const ComparatorState({
    this.number1,
    this.number2,
    this.number3,
    this.largestNumber,
  });

  ComparatorState copyWith({
    double? number1,
    double? number2,
    double? number3,
    double? largestNumber,
  }) {
    return ComparatorState(
      number1: number1 ?? this.number1,
      number2: number2 ?? this.number2,
      number3: number3 ?? this.number3,
      largestNumber: largestNumber ?? this.largestNumber,
    );
  }

  @override
  List<Object?> get props => [number1, number2, number3, largestNumber];
}
