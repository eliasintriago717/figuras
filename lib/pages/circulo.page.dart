import 'dart:math' as math;
import 'package:flutter/material.dart';

class CirculoPage extends StatefulWidget {
  const CirculoPage({super.key});

  @override
  State<CirculoPage> createState() => _CirculoPageState();
}

class _CirculoPageState extends State<CirculoPage> {
  final TextEditingController _radioController = TextEditingController();
  String? _errorMensaje;
  String? _resultadoTexto;

  @override
  void dispose() {
    _radioController.dispose();
    super.dispose();
  }

  double? _leerRadio() {
    final double? r = double.tryParse(_radioController.text.trim());
    if (r == null || r <= 0) {
      setState(() {
        _errorMensaje = 'Ingrese un radio válido mayor a 0.';
        _resultadoTexto = null;
      });
      return null;
    }
    setState(() {
      _errorMensaje = null;
    });
    return r;
  }

  void _calcularArea() {
    final r = _leerRadio();
    if (r != null) {
      final area = math.pi * math.pow(r, 2);
      setState(() {
        _resultadoTexto = 'Área: ${area.toStringAsFixed(2)}';
      });
    }
  }

  void _calcularPerimetro() {
    final r = _leerRadio();
    if (r != null) {
      final perimetro = 2 * math.pi * r;
      setState(() {
        _resultadoTexto = 'Perímetro: ${perimetro.toStringAsFixed(2)}';
      });
    }
  }

  void _limpiar() {
    _radioController.clear();
    setState(() {
      _errorMensaje = null;
      _resultadoTexto = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.circle_outlined, color: colorScheme.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'Calculadora de Círculo',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Ingresa el radio para calcular el área o el perímetro.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _radioController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Radio',
                hintText: 'Ingrese radio',
                prefixIcon: const Icon(Icons.radio_button_checked),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _calcularArea,
                    icon: const Icon(Icons.square_foot),
                    label: const Text('Área'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _calcularPerimetro,
                    icon: const Icon(Icons.timeline),
                    label: const Text('Perímetro'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: _limpiar,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Limpiar'),
              ),
            ),
            if (_errorMensaje != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMensaje!,
                style: TextStyle(
                  color: colorScheme.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
            if (_resultadoTexto != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _resultadoTexto!,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}