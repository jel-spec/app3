import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
// CORRECCIÓN 1: Imports rotos reemplazados por los archivos reales del proyecto
import '../transaccion/serviciostransaccion.dart';
import '../presupuesto/metapresupuestoservice.dart';

class ServicioBackup {
  // CORRECCIÓN 2: TransactionService → ServiciosTrans | BudgetGoalService → MetaPresService
  final ServiciosTrans _servicioTrans = ServiciosTrans();
  final MetaPresService _servicioMetas = MetaPresService();

  // CORRECCIÓN 3: exportUserDataToJson → exportarDatosUsuarioAJson
  Future<File> exportarDatosUsuarioAJson(String profileId) async {
    // 1. Recopilar todos los datos del usuario
    // CORRECCIÓN 4: getAllTransactions → obtenerTodasLasTransacciones (método que ahora existe)
    final transacciones =
    await _servicioTrans.obtenerTodasLasTransacciones(profileId);
    // CORRECCIÓN 5: getAllBudgetGoals → obtenerTodasLasMetas (método que ahora existe)
    final metas = await _servicioMetas.obtenerTodasLasMetas(profileId);

    // 2. Crear la estructura del respaldo
    // CORRECCIÓN 6: backupData → datosRespaldo
    final Map<String, dynamic> datosRespaldo = {
      'timestamp': DateTime.now().toIso8601String(),
      'profile_id': profileId,
      'transactions': transacciones.map((t) => t.toJson()).toList(),
      'budget_goals': metas.map((m) => m.toJson()).toList(),
    };

    // 3. Convertir a String JSON
    final String jsonString = jsonEncode(datosRespaldo);

    // 4. Guardar en el almacenamiento local del dispositivo
    // CORRECCIÓN 7: directory → directorio | file → archivo
    final directorio = await getApplicationDocumentsDirectory();
    final archivo = File(
        '${directorio.path}/finanzas_respaldo_${DateTime.now().millisecondsSinceEpoch}.json');

    return await archivo.writeAsString(jsonString);
  }
}