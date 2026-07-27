import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:googleapis_auth/auth_io.dart' as auth;

class NotificacionesService {
  static const _projectId = 'chatsito1-38bdc';
  static const _scopes = ['https://www.googleapis.com/auth/firebase.messaging'];

  final DatabaseReference _usuariosRef =
      FirebaseDatabase.instance.ref('usuarios');

  auth.AutoRefreshingAuthClient? _client;

  String _sanitizar(String nombre) =>
      nombre.trim().replaceAll(RegExp(r'[.#$\[\]/]'), '_');

  Future<void> registrarToken(String nombre) async {
    final key = _sanitizar(nombre);

    try {
      await FirebaseMessaging.instance.requestPermission();

      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        await _usuariosRef.child(key).child('token').set(token);
      }

      FirebaseMessaging.instance.onTokenRefresh.listen((nuevoToken) {
        _usuariosRef.child(key).child('token').set(nuevoToken);
      });
    } catch (e) {
      // Registrar el token es best-effort: si el dispositivo no tiene
      // Google Play Services disponible (o falla la red), el chat debe
      // seguir funcionando aunque este usuario no reciba push.
    }
  }

  Future<void> notificarOtrosUsuarios({
    required String autor,
    required String texto,
  }) async {
    try {
      final snapshot = await _usuariosRef.get();
      final data = snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) return;

      final autorKey = _sanitizar(autor);

      for (final entry in data.entries) {
        if (entry.key == autorKey) continue;

        final token = (entry.value as Map?)?['token'] as String?;
        if (token == null) continue;

        await _enviarPush(
          token: token,
          titulo: '$autor te ha enviado un mensaje',
          cuerpo: texto,
        );
      }
    } catch (e) {
      // El envío de push es best-effort: si falla no debe romper el chat.
      // Causa más común: assets/service_account.json aún no reemplazado.
    }
  }

  Future<auth.AutoRefreshingAuthClient> _getClient() async {
    if (_client != null) return _client!;

    final jsonStr = await rootBundle.loadString('assets/service_account.json');
    final credentials = auth.ServiceAccountCredentials.fromJson(jsonStr);

    _client = await auth.clientViaServiceAccount(credentials, _scopes);
    return _client!;
  }

  Future<void> _enviarPush({
    required String token,
    required String titulo,
    required String cuerpo,
  }) async {
    final client = await _getClient();
    final url = Uri.parse(
      'https://fcm.googleapis.com/v1/projects/$_projectId/messages:send',
    );

    await client.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'message': {
          'token': token,
          'notification': {'title': titulo, 'body': cuerpo},
        },
      }),
    );
  }
}
