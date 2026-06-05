import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'autenservice.dart';

class Autenprovider with ChangeNotifier {
  // CORRECCIÓN 1: _authService → _servicioAuten
  final AutenService _servicioAuten = AutenService();

  bool _isLoading = false;
  // CORRECCIÓN 2: _errorMessage → _mensajeError
  String? _mensajeError;

  bool get isLoading => _isLoading;
  // CORRECCIÓN 3: get errorMessage → get mensajeError
  String? get mensajeError => _mensajeError;

  Future<bool> registrarse(String email, String password) async {
    _isLoading = true;
    _mensajeError = null;
    notifyListeners();
    try {
      await _servicioAuten.registrarse(email, password);
      return true;
    } catch (e) {
      _mensajeError = 'Error al registrar: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // CORRECCIÓN 4: login → iniciarSesion
  Future<bool> iniciarSesion(String email, String password) async {
    _isLoading = true;
    _mensajeError = null;
    notifyListeners();

    try {
      // CORRECCIÓN 5: _authService.signIn → _servicioAuten.iniciarSesion
      await _servicioAuten.iniciarSesion(email, password);
      _isLoading = false;
      notifyListeners();
      return true;
    } on AuthException catch (e) {
      _mensajeError = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Nuevo: expone cerrarSesion al resto de la app (usado en DashboardScreen)
  Future<void> cerrarSesion() async {
    await _servicioAuten.cerrarSesion();
    notifyListeners();
  }
}