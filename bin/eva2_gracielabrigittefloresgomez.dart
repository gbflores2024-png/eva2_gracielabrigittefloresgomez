import 'package:eva2_gracielabrigittefloresgomez/eva2_gracielabrigittefloresgomez.dart' as eva2_gracielabrigittefloresgomez;

import 'dart:ffi';





enum TipoVehiculo { automovil,motocicleta,camioneta}

class Vehiculo {
  String? _nombre;
  int _cantidadDeRuedas;
  int _pesoEnKilogramos;
  int _velocidadMaximaEnKilogramos;
  int _anioDeFabricacion;
  double _precio ;
  TipoVehiculo _tipo;
  bool _disponible;


  Vehiculo (
      this._nombre,
      this._cantidadDeRuedas,
      this._pesoEnKilogramos,
      this._velocidadMaximaEnKilogramos,
      this._anioDeFabricacion,
      this._precio ,
      this._tipo,
      this._disponible,
      );



  String? get nombre =>_nombre;
  int get cantidadDeRuedas => _cantidadDeRuedas;
  int get pesoenkilogramos => _velocidadMaximaEnKilogramos;
  int get aniodefabricacion => _anioDeFabricacion;
  int get velocidadMaxima=> _velocidadMaximaEnKilogramos;
  double get precio =>_precio;
  bool get disponible =>_disponible;


  set nombre (String? nom) => _nombre = nom;
  set cantidadDeRuedas (int cantrue) => _cantidadDeRuedas = cantrue;
  set pesoenkilogramos (int pesokl) => _velocidadMaximaEnKilogramos = pesokl;
  set aniodefabricacion (int anio)  => _anioDeFabricacion = anio;
  set velocidadMaxima (int velMax)  => _velocidadMaximaEnKilogramos = velMax;
  set precio (double prec) =>_precio = prec;
  set disponible (bool dis) => _disponible = dis;


  void imprimir() {
    print('Nombre: $_nombre');
    print('Satélites: $_cantidadDeRuedas');
    print('Masa: $_pesoEnKilogramos');
    print('Volumen: $_velocidadMaximaEnKilogramos');
    print('Diámetro: $_anioDeFabricacion');
    print('Distancia al Sol: $_precio');
    print('Tipo: $_tipo');
    print('Observable: $_disponible');
  }

  void add(Vehiculo vehiculo) {}
}
class ServicioVehiculo {
  double calcularRelacion(Vehiculo vehiculo) {
    return vehiculo._velocidadMaximaEnKilogramos/ vehiculo._pesoEnKilogramos;
  }

  bool esMoedrno(Vehiculo vehiculo) {
    return vehiculo._anioDeFabricacion >= 2020;
  }
}

class SistemaVehiculo {
  final List<Vehiculo> vehiculos = [];
  final ServicioVehiculo servicio = ServicioVehiculo();

  void agregarVehiculo(Vehiculo vehiculo) {
    vehiculo.add(vehiculo);
  }
  void MostrarVehiculos(Vehiculo vehiculo) {
    vehiculo.add(vehiculo);
  }

  void mostrarVehiculos() {
    for (var vehiculo in vehiculos) {
      vehiculo.imprimir();
      print('*********************************************************');
      print('cantidad de vehiculos: ${servicio.esMoedrno(vehiculo)}');
      print('promedio de precios: ${servicio.calcularRelacion(vehiculo)}');
      print('*********************************************************');
    }
  }
}

