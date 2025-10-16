import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/comparator_cubit.dart';
import '../cubit/comparator_state.dart';
import '../widgets/number_input_field.dart';
import '../widgets/result_display.dart';

class ComparatorPage extends StatefulWidget {
  const ComparatorPage({super.key});

  @override
  State<ComparatorPage> createState() => _ComparatorPageState();
}

class _ComparatorPageState extends State<ComparatorPage> {
  late final TextEditingController _controller1;
  late final TextEditingController _controller2;
  late final TextEditingController _controller3;

  @override
  void initState() {
    super.initState();
    _controller1 = TextEditingController();
    _controller2 = TextEditingController();
    _controller3 = TextEditingController();
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ComparatorCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Comparador de Números'),
        ),
        body: BlocBuilder<ComparatorCubit, ComparatorState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  NumberInputField(
                    controller: _controller1,
                    label: 'Primer número',
                    onChanged: (value) => context.read<ComparatorCubit>().updateNumber1(value),
                  ),
                  const SizedBox(height: 16),
                  NumberInputField(
                    controller: _controller2,
                    label: 'Segundo número',
                    onChanged: (value) => context.read<ComparatorCubit>().updateNumber2(value),
                  ),
                  const SizedBox(height: 16),
                  NumberInputField(
                    controller: _controller3,
                    label: 'Tercer número',
                    onChanged: (value) => context.read<ComparatorCubit>().updateNumber3(value),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () => context.read<ComparatorCubit>().calculateLargestNumber(),
                    child: const Text('Calcular el mayor'),
                  ),
                  const SizedBox(height: 32),
                  ResultDisplay(largestNumber: state.largestNumber),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      context.read<ComparatorCubit>().reset();
                      _controller1.clear();
                      _controller2.clear();
                      _controller3.clear();
                    },
                    child: const Text('Resetear'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
