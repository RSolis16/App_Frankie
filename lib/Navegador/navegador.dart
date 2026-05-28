import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pantallas/calendario.dart';
import 'package:flutter_application_1/Pantallas/correo.dart';
import 'package:flutter_application_1/Pantallas/principal.dart';
import 'package:flutter_application_1/Pantallas/ubicacion.dart';
import 'package:flutter_application_1/pantallas/calculadora.dart';

class Navegador extends StatefulWidget {
  const Navegador({super.key});

  @override
  State<Navegador> createState() => _NavegadorState();
}

class _NavegadorState extends State<Navegador> {
  Widget _cuerpo = const Correo(titulo: "Pantalla Principal");
  final List<Widget> _pantallas = [];
  int _indicePantalla = 0;

  void _cambiaPantalla(int value) {
    setState(() {
      _indicePantalla = value;
      _cuerpo = _pantallas[_indicePantalla];
    });
  }

  @override
  void initState() {
    _pantallas.add(const Principal(titulo: "Principal"));
    _pantallas.add(const Correo(titulo: "Correo"));
    _pantallas.add(const calculadora(titulo: "Calculadora"));
    _pantallas.add(calendar(titulo: "Calendario"));
    _pantallas.add(Ubicacion(titulo: "Ubicacion",));
    _cuerpo = _pantallas[_indicePantalla];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _cuerpo,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        currentIndex: _indicePantalla,
        onTap: _cambiaPantalla,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Principal",backgroundColor: const Color.fromARGB(255, 135, 89, 187)
          ),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: "Correo", backgroundColor: const Color.fromARGB(255, 59, 40, 75)),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Calculadora", backgroundColor: const Color.fromARGB(255, 103, 22, 170)
          ),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Calendario",backgroundColor: const Color.fromARGB(255, 202, 157, 228)),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: "Ubicación",backgroundColor: const Color.fromARGB(255, 85, 51, 105))
        ],
      ),
    );
  }
}
