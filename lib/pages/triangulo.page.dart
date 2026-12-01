import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TrianguloPage extends StatefulWidget {
  const TrianguloPage({Key? key}) : super(key: key);

  @override
  _TrianguloPageState createState() => _TrianguloPageState();
}

class _TrianguloPageState extends State<TrianguloPage> {
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();
  double _resultado = 0;

  @override
  void dispose() {
    _baseController.dispose();
    _alturaController.dispose();
    super.dispose();
  }

  (double?, double?) _leerValores() {
    final double? b = double.tryParse(_baseController.text.trim());
    final double? h = double.tryParse(_alturaController.text.trim());
    if (b == null || h == null || b <= 0 || h <= 0) {
      return (null, null);
    }
    return (b, h);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text("Triángulo"),
          const SizedBox(height: 16),
          TextField(
            controller: _baseController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
            decoration: const InputDecoration(
              labelText: "Base",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _alturaController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
            decoration: const InputDecoration(
              labelText: "Altura",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  final (b, h) = _leerValores();
                  if (b == null || h == null) return;

                  setState(() {
                    _resultado = (b * h) / 2;
                  });
                },
                child: const Text("Área"),
              ),
              ElevatedButton(
                onPressed: () {
                  final (b, h) = _leerValores();
                  if (b == null || h == null) return;

                  setState(() {
                    _resultado = b + h + math.sqrt(b * b + h * h);
                  });
                },
                child: const Text("Perímetro"),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text("Resultado: ${_resultado.toStringAsFixed(2)}"),
        ],
      ),
    );
  }
}