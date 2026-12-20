import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_mi_calculadora/services/calculator_services.dart';
import 'package:flutter_mi_calculadora/models/operation.dart';

void main() {
  const service = CalculatorService();

  group('operaciones básicas', () {
    test('addition', () {
      expect(service.calculate(Operation.addition, 2, operand2: 3), 5);
    });

    test('subtraction', () {
      expect(service.calculate(Operation.subtraction, 2, operand2: 5), -3);
    });

    test('multiplication', () {
      expect(service.calculate(Operation.multiplication, 4, operand2: 2.5), 10);
    });

    test('division', () {
      expect(service.calculate(Operation.division, 9, operand2: 2), 4.5);
    });

    test('divide por cero throws', () {
      expect(
        () => service.calculate(Operation.division, 8, operand2: 0),
        throwsA(isA<CalculatorException>()),
      );
    }); //
  });

  group('square root', () {
    test('de un cuadrado perfecto', () {
      expect(service.calculate(Operation.squareRoot, 9), 3);
    });

    test('de un número no exacto', () {
      expect(
        service.calculate(Operation.squareRoot, 2),
        closeTo(1.41421356, 1e-8),
      );
    });

    test('de cero', () {
      expect(service.calculate(Operation.squareRoot, 0), 0);
    });

    test('de un número negativo throws', () {
      expect(
        () => service.calculate(Operation.squareRoot, -4),
        throwsA(isA<CalculatorException>()),
      );
    });
  });

  group('power', () {
    test('exponente positivo', () {
      expect(service.calculate(Operation.power, 2, operand2: 10), 1024);
    });

    test('exponente negativo', () {
      expect(service.calculate(Operation.power, 2, operand2: -1), 0.5);
    });

    test('exponente cero', () {
      expect(service.calculate(Operation.power, 7, operand2: 0), 1);
    });

    test('cero elevado a un exponente negativo lanza throws', () {
      expect(
        () => service.calculate(Operation.power, 0, operand2: -1),
        throwsA(isA<CalculatorException>()),
      );
    });

    test('base negativa con exponente decimal throws', () {
      expect(
        () => service.calculate(Operation.power, -8, operand2: 0.5),
        throwsA(isA<CalculatorException>()),
      );
    });
  });

  group('operaciones binarias necesitan dos operandos', () {
    test('operacion sin segundo operando lanza ArgumentError', () {
      expect(
        () => service.calculate(Operation.addition, 2),
        throwsArgumentError,
      );
    });
  });
  group('format', () {
    test('el entero no tiene decimales', () {
      expect(service.format(5.0), '5');
    });

    test('deja un solo decimal ', () {
      expect(service.format(5.1), '5.1');
    });

    test('0.1 + 0.2 = 0.3', () {
     expect(service.format(0.1 + 0.2), '0.3');
    });

    test('1/3 se recorta a 8 decimales', () {
      expect(service.format(1 / 3), '0.33333333');
      
    });
  
  test('un número negativo se quedará con el signo' , () {
      expect(service.format(-5.0), '-5');
    });
  });
}
