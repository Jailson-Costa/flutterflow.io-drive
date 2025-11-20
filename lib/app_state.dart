import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _favoritos = prefs.getBool('ff_favoritos') ?? _favoritos;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _nomeMotorista = '';
  String get nomeMotorista => _nomeMotorista;
  set nomeMotorista(String value) {
    _nomeMotorista = value;
  }

  String _fotoVeiculo = '';
  String get fotoVeiculo => _fotoVeiculo;
  set fotoVeiculo(String value) {
    _fotoVeiculo = value;
  }

  String _marcaVeiculo = '';
  String get marcaVeiculo => _marcaVeiculo;
  set marcaVeiculo(String value) {
    _marcaVeiculo = value;
  }

  String _modeloVeiculo = '';
  String get modeloVeiculo => _modeloVeiculo;
  set modeloVeiculo(String value) {
    _modeloVeiculo = value;
  }

  String _anoveiculo = '';
  String get anoveiculo => _anoveiculo;
  set anoveiculo(String value) {
    _anoveiculo = value;
  }

  String _placaVeiculo = '';
  String get placaVeiculo => _placaVeiculo;
  set placaVeiculo(String value) {
    _placaVeiculo = value;
  }

  String _valorPassagem = '';
  String get valorPassagem => _valorPassagem;
  set valorPassagem(String value) {
    _valorPassagem = value;
  }

  DateTime? _data = DateTime.fromMillisecondsSinceEpoch(1758145800000);
  DateTime? get data => _data;
  set data(DateTime? value) {
    _data = value;
  }

  double _propPrice = 0.0;
  double get propPrice => _propPrice;
  set propPrice(double value) {
    _propPrice = value;
  }

  String _formatarMoeda = '';
  String get formatarMoeda => _formatarMoeda;
  set formatarMoeda(String value) {
    _formatarMoeda = value;
  }

  bool _favoritos = true;
  bool get favoritos => _favoritos;
  set favoritos(bool value) {
    _favoritos = value;
    prefs.setBool('ff_favoritos', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
