import 'package:supabase_flutter/supabase_flutter.dart';

class AutenService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // CORRECCIÓN 1: signIn → iniciarSesion
  Future<AuthResponse> iniciarSesion(
      String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // CORRECCIÓN 2: signUp → registrarse
  Future<AuthResponse> registrarse(
      String email, String password) async {
    return await _supabase.auth.signUp(
      email: email,
      password: password,
    );
  }

  // CORRECCIÓN 3: signOut → cerrarSesion
  Future<void> cerrarSesion() async {
    await _supabase.auth.signOut();
  }

  // CORRECCIÓN 4: currentUser → usuarioActual
  User? get usuarioActual => _supabase.auth.currentUser;
}