//Operaciones que va a realizar la aplicacion

enum Operation {
  //Operacion de suma
  addition('+'),
  //Operacion de resta
  subtraction('-'),
  //Operacion de multiplicacion
  multiplication('*'),
  //Operacion de division
  division('÷'),
  //Operacion de potencia
  power('^'),
  //Operacion de raiz cuadrada
  squareRoot('√', esUnaria: true);//Solo requiere un operando

  //Constructor de la clase Operation
  const Operation(this.symbol, {this.esUnaria = false});

  final String symbol;
  final bool esUnaria;
}
