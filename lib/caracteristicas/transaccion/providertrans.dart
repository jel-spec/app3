import 'package:flutter/material.dart';
import 'modelotrans.dart';
import 'serviciostransaccion.dart';

// ChangeNotifier hace que esta clase pueda "gritar" cuando algo cambie
class ProviderTrans with ChangeNotifier {
  final ServiciosTrans _servicio = ServiciosTrans();

  // CORRECCIÓN 1: Tipo corregido de List<ServiciosTrans> → List<ModeloTrans>
  List<ModeloTrans> _trans = [];
  bool _isLoading = false;

  // CORRECCIÓN 2: _currentPage → _paginaActual | _hasMoreData → _hayMasDatos
  int _paginaActual = 0;
  bool _hayMasDatos = true;

  // CORRECCIÓN 3: getter 'transactions' → 'transacciones' y tipo correcto
  List<ModeloTrans> get transacciones => _trans;
  bool get isLoading => _isLoading;
  bool get hayMasDatos => _hayMasDatos;

  // CORRECCIÓN 4: loadMonthlyTransactions → cargarTransaccionesMensuales
  Future<void> cargarTransaccionesMensuales(
      String profileId, DateTime mes) async {
    _isLoading = true;
    notifyListeners();

    try {
      // CORRECCIÓN 5: month → mes
      final inicio = DateTime(mes.year, mes.month, 1);
      final fin = DateTime(mes.year, mes.month + 1, 0, 23, 59, 59);

      // CORRECCIÓN 6: Llamamos al método con nombre correcto
      _trans = await _servicio.obtenerPorMes(profileId, inicio, fin);
    } catch (e) {
      debugPrint('Error cargando transacciones: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // CORRECCIÓN 7: loadMoreTransactions → cargarMasTransacciones
  Future<void> cargarMasTransacciones(String profileId) async {
    if (!_hayMasDatos || _isLoading) return;

    _isLoading = true;
    notifyListeners();

    try {
      // CORRECCIÓN 8: _service → _servicio (ya no existe _service) | newItems → nuevosElementos
      final nuevosElementos =
      await _servicio.obtenerTransaccionesPaginadas(
        profileId: profileId,
        // CORRECCIÓN 9: page → pagina | _currentPage → _paginaActual
        pagina: _paginaActual,
      );

      if (nuevosElementos.isEmpty) {
        _hayMasDatos = false;
      } else {
        // CORRECCIÓN 10: _transactions → _trans (la variable real que declaramos)
        _trans.addAll(nuevosElementos);
        _paginaActual++;
      }
    } catch (e) {
      debugPrint('Error en paginación: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // CORRECCIÓN 11: saveTransaction → guardarTransaccion | savedTx → txGuardado
  Future<bool> guardarTransaccion(ModeloTrans tx) async {
    try {
      final txGuardado = await _servicio.guardarTransaccion(tx);
      _trans.insert(0, txGuardado);
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error guardando: $e');
      return false;
    }
  }
}
