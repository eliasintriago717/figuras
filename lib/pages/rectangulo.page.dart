import 'package:flutter/material.dart';

class RectanguloPage extends StatefulWidget {
  const RectanguloPage({super.key});

  @override
  State<RectanguloPage> createState() => _RectanguloPageState();
}

class _RectanguloPageState extends State<RectanguloPage> {
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();
  String? _errorMensaje;
  String? _resultadoTexto;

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
      setState(() {
        _errorMensaje = 'Ingrese valores numéricos válidos mayores a 0.';
        _resultadoTexto = null;
      });
      return (null, null);
    }
    setState(() {
      _errorMensaje = null;
    });
    return (b, h);
  }

  void _calcularArea() {
    final (b, h) = _leerValores();
    if (b != null && h != null) {
      final area = b * h;
      setState(() {
        _resultadoTexto = 'Área: ${area.toStringAsFixed(2)}';
      });
    }
  }

  void _calcularPerimetro() {
    final (b, h) = _leerValores();
    if (b != null && h != null) {
      final perimetro = 2 * (b + h);
      setState(() {
        _resultadoTexto = 'Perímetro: ${perimetro.toStringAsFixed(2)}';
      });
    }
  }

  void _limpiar() {
    _baseController.clear();
    _alturaController.clear();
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
                Icon(Icons.crop_square, color: colorScheme.primary, size: 28),
                const SizedBox(width: 8),
                Text(
                  'Calculadora de Rectángulo',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Ingresa la base y la altura para calcular el área o el perímetro.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _baseController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Base',
                hintText: 'Ingrese base',
                prefixIcon: const Icon(Icons.straighten),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _alturaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Altura',
                hintText: 'Ingrese altura',
                prefixIcon: const Icon(Icons.height),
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