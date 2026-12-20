import 'dart:math' as math;

import '../models/operation.dart';

class CalculatorException implements Exception {
  const CalculatorException(this.message);

  final String message;

  @override
  String toString() => message;
}

class CalculatorService {
  const CalculatorService();

  double calculate(Operation operation, double operand1, {double? operand2}) {
    if (!operation.esUnaria && operand2 == null) {
      throw ArgumentError('${operation.name} necesita dos operandos');
    }

    switch (operation) {
      case Operation.addition:
        return operand1 + operand2!;

      case Operation.subtraction:
        return operand1 - operand2!;

      case Operation.multiplication:
        return operand1 * operand2!;

      case Operation.division:
        if (operand2 == 0) {
          throw const CalculatorException('No se puede dividir entre cero');
        }
        return operand1 / operand2!;
      case Operation.power:
        final resultado = math.pow(operand1, operand2!).toDouble();
        if (!resultado.isFinite) {
          throw const CalculatorException(
            'El resultado no es válido o es demasiado grande',
          );
        }
          return resultado;

        
        

      case Operation.squareRoot:
        if (operand1 < 0) {
          throw const CalculatorException(
            'No se puede calcular la raíz cuadrada de un número negativo',
          );
        }
        return math.sqrt(operand1);
    }
  }

  String format(double value) {
    if (value == value.roundToDouble() &&value.abs() < 1e15) {
      return value.toInt().toString();
    }
    var texto=value.toStringAsFixed(8);
    texto=texto.replaceFirst(RegExp(r'0+$'), '');
    texto=texto.replaceFirst(RegExp(r'\.$'), '');
    return texto;
  }
}
