import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calculadora(),
    );
  }
}

class Calculadora extends StatefulWidget {
  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  String display = "0";
  double num1 = 0;
  double num2 = 0;
  String operacion = "";

  void presionarBoton(String valor) {
    setState(() {
      if (valor == "C") {
        display = "0";
        num1 = 0;
        num2 = 0;
        operacion = "";
      } else if (valor == "+" || valor == "-" || valor == "x" || valor == "/") {
        operacion = valor;
        num1 = double.parse(display);
        display = "0";
      } else if (valor == "=") {
        num2 = double.parse(display);
        calcular();
      } else {
        if (display == "0") {
          display = valor;
        } else {
          display += valor;
        }
      }
    });
  }

  void calcular() {
    switch (operacion) {
      case "+":
        display = (num1 + num2).toString();
        break;
      case "-":
        display = (num1 - num2).toString();
        break;
      case "x":
        display = (num1 * num2).toString();
        break;
      case "/":
        if (num2 == 0) {
          display = "Error";
        } else {
          display = (num1 / num2).toString();
        }
        break;
    }
    operacion = "";
  }

  Widget _boton(String texto,
      {Color? color, bool esNumero = false, VoidCallback? onPressed}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[200],
            padding: const EdgeInsets.symmetric(vertical: 25),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
          ),
          onPressed: onPressed,
          child: Text(
            texto,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: esNumero ? Colors.black : Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(20),
                child: Text(
                  display,
                  style: const TextStyle(color: Colors.white, fontSize: 48),
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Column(
                children: [
                  Row(
                    children: [
                      _boton("7", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("7")),
                      _boton("8", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("8")),
                      _boton("9", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("9")),
                      _boton("/", color: Colors.orange, onPressed: () => presionarBoton("/")),
                    ],
                  ),
                  Row(
                    children: [
                      _boton("4", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("4")),
                      _boton("5", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("5")),
                      _boton("6", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("6")),
                      _boton("x", color: Colors.orange, onPressed: () => presionarBoton("x")),
                    ],
                  ),
                  Row(
                    children: [
                      _boton("1", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("1")),
                      _boton("2", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("2")),
                      _boton("3", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("3")),
                      _boton("-", color: Colors.orange, onPressed: () => presionarBoton("-")),
                    ],
                  ),
                  Row(
                    children: [
                      _boton("0", esNumero: true, color: Colors.white, onPressed: () => presionarBoton("0")),
                      _boton("C", color: Colors.red, onPressed: () => presionarBoton("C")),
                      _boton("=", color: Colors.purple, onPressed: () => presionarBoton("=")),
                      _boton("+", color: Colors.orange, onPressed: () => presionarBoton("+")),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
