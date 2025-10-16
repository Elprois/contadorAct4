import 'package:flutter/material.dart';

class ResultDisplay extends StatelessWidget {
  final double? largestNumber;

  const ResultDisplay({super.key, this.largestNumber});

  @override
  Widget build(BuildContext context) {
    return Text(
      largestNumber != null
          ? 'El número más grande es: ${largestNumber!.toStringAsFixed(2)}'
          : 'Esperando el cálculo...',
      style: Theme.of(context).textTheme.headlineSmall,
      textAlign: TextAlign.center,
    );
  }
}
