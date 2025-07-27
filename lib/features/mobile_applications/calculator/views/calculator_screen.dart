import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For haptics
import 'package:jay_jawalkar/constants/base_app.dart';
import 'package:jay_jawalkar/constants/constant_widget.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const CalculatorScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final List<String> buttons = [
    'AC',
    '+/-',
    '%',
    '÷',
    '7',
    '8',
    '9',
    'x',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '',
    '0',
    '.',
    '=',
  ];

  String _expression = '';
  String _result = '';
  final List<String> _history = [];

  void _onButtonPressed(String label) {
    HapticFeedback.lightImpact(); // Web-safe, non-blocking

    setState(() {
      if (label == 'AC') {
        _expression = '';
        _result = '';
      } else if (label == '+/-') {
        if (_expression.isNotEmpty && double.tryParse(_expression) != null) {
          double val = double.parse(_expression);
          _expression = (-val).toString();
        }
      } else if (label == '%') {
        if (_expression.isNotEmpty) {
          try {
            double val = double.parse(_expression);
            _expression = (val / 100).toString();
          } catch (_) {}
        }
      } else if (label == '=') {
        _evaluateExpression();
      } else {
        _expression +=
            label == 'x'
                ? '*'
                : label == '÷'
                ? '/'
                : label;
      }
    });
  }

  void _evaluateExpression() {
    try {
      Parser p = Parser();
      Expression exp = p.parse(_expression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      _result = _formatResult(eval);
      _history.insert(0, '$_expression = $_result');
      _expression = _result;
    } catch (e) {
      _result = 'Error';
      _expression = '';
    }
  }

  String _formatResult(double result) {
    if (result % 1 == 0) {
      return result.toInt().toString();
    } else {
      return result
          .toStringAsFixed(6)
          .replaceFirst(RegExp(r'0+$'), '')
          .replaceFirst(RegExp(r'\.$'), '');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BaseAppScreen(
      backButtonColor: Colors.white,
      color: Colors.black,
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: '',
      onBack: widget.onBack,
      child: Column(
        children: [
          // Display history
          if (_history.isNotEmpty)
            SizedBox(
              height: size.height * 0.07,
              child: ListView.builder(
                reverse: true,
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 2,
                    ),
                    child: Text(
                      _history[index],
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  );
                },
              ),
            ),
          // Display expression and result
          Padding(
            padding: const EdgeInsets.all(10),
            child: Align(
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: const TextStyle(color: Colors.white, fontSize: 24),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _result,
                    style: const TextStyle(color: Colors.grey, fontSize: 20),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          // Buttons Grid
          Expanded(
            flex: 5,
            child: GridView.builder(
              itemCount: buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              itemBuilder: (context, index) {
                final label = buttons[index];
                if (label.isEmpty) return const SizedBox.shrink();

                Color buttonColor;
                if (['÷', 'x', '-', '+', '='].contains(label)) {
                  buttonColor = Colors.yellow.shade800;
                } else if (['AC', '+/-', '%'].contains(label)) {
                  buttonColor = Colors.grey.shade600;
                } else {
                  buttonColor = Colors.grey.shade800;
                }

                return AnimatedButton(
                  text: label,
                  color: buttonColor,
                  onTap: () => _onButtonPressed(label),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Wraps button with animated scaling
class AnimatedButton extends StatefulWidget {
  final String text;
  final Color color;
  final VoidCallback onTap;

  const AnimatedButton({
    super.key,
    required this.text,
    required this.color,
    required this.onTap,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  double _scale = 1.0;

  void _onTapDown(_) => setState(() => _scale = 0.93);
  void _onTapUp(_) => setState(() => _scale = 1.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: _button(
          text: widget.text,
          color: widget.color,
          onTap: widget.onTap,
        ),
      ),
    );
  }
}

// Reusable calculator button widget
Widget _button({
  required String text,
  required Color color,
  required VoidCallback onTap,
}) {
  return customContainer(
    bRadius: 40,
    vPadding: 11,
    hPadding: 12,
    vMargin: 4,
    hMargin: 4,
    onTap: onTap,
    containerColor: color,
    borderColor: color,
    child: Center(
      child: Text(
        text,
        style: const TextStyle(fontSize: 24, color: Colors.white),
      ),
    ),
  );
}
