import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:io';
import 'dart:math';
import 'package:gotrue/gotrue.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class SupabaseService {
  static final SupabaseClient _client = Supabase.instance.client;
  static final GoTrueClient _auth = _client.auth;
  static final SupabaseStorageClient _storage = _client.storage;

  static SupabaseStorageClient get storage => _storage;

  static Future<void> initialize() async {}

  static User? get currentUser => _auth.currentUser;
  static Stream<AuthState> get authStateChanges => _auth.onAuthStateChange;

  static Future<AuthResponse> signInWithEmail(
    String email,
    String password,
  ) async {
    return await _auth.signInWithPassword(email: email, password: password);
  }

  static Future<AuthResponse> signUpWithEmail(
    String email,
    String password,
  ) async {
    final response = await _auth.signUp(
      email: email,
      password: password,
      // Si Confirm Email est désactivé dans le dashboard, l'utilisateur sera loggé auto
    );
    return response;
  }

  static String generateNonce() {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random.secure();
    return List.generate(32, (_) => chars[random.nextInt(chars.length)]).join();
  }

  static Future<AuthResponse> signInWithOAuth({
    required OAuthProvider provider,
    required String idToken,
    String? accessToken,
    String? nonce,
  }) async {
    return await _auth.signInWithIdToken(
      provider: provider,
      idToken: idToken,
      accessToken: accessToken,
      nonce: nonce,
    );
  }

  static String sha256ofString(String input) {
    return sha256.convert(utf8.encode(input)).toString();
  }

  static Future<void> signOut() async {
    await _auth.signOut();
    await Future.delayed(const Duration(milliseconds: 100));
  }

  static Future<void> resetPassword(String email, {String? redirectTo}) async {
    await _auth.resetPasswordForEmail(email, redirectTo: redirectTo);
  }

  static Future<void> resendConfirmationEmail(String email) async {
    await _auth.resend(email: email, type: OtpType.email);
  }

  static Future<List<Map<String, dynamic>>> getTickets({
    int limit = 20,
    int offset = 0,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');
    return await _client
        .from('tickets')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(limit)
        .range(offset, offset + limit - 1);
  }

  // Récupère TOUS les tickets (pagination de 1000 max par requête Supabase)
  static Future<List<Map<String, dynamic>>> getAllTickets() async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');
    final allTickets = <Map<String, dynamic>>[];
    const pageSize = 1000;
    var offset = 0;
    while (true) {
      final page = await _client
          .from('tickets')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false)
          .range(offset, offset + pageSize - 1);
      allTickets.addAll(page);
      if (page.length < pageSize) break;
      offset += pageSize;
    }
    return allTickets;
  }

  static Stream<List<Map<String, dynamic>>> getTicketsStream() {
    return _client.auth.onAuthStateChange.asyncExpand((authState) {
      final userId = authState.session?.user.id;
      if (userId == null) return Stream.value([]);
      return _client
          .from('tickets')
          .stream(primaryKey: ['id'])
          .eq('user_id', userId)
          .order('created_at', ascending: false);
    });
  }

  static Future<Map<String, dynamic>> addTicket(
    Map<String, dynamic> ticketData,
  ) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');
    final ticketWithUser = Map<String, dynamic>.from(ticketData);
    ticketWithUser['user_id'] = userId;
    ticketWithUser['created_at'] = DateTime.now().toIso8601String();
    final response = await _client
        .from('tickets')
        .insert(ticketWithUser)
        .select();
    return response.first;
  }

  static Future<void> updateTicket(
    String ticketId,
    Map<String, dynamic> ticketData,
  ) async {
    await _client.from('tickets').update(ticketData).eq('id', ticketId);
  }

  static Future<void> deleteTicket(String ticketId) async {
    await _client.from('tickets').delete().eq('id', ticketId);
  }

  static Future<List<Map<String, dynamic>>> searchTickets(
    String searchTerm,
  ) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');
    return await _client
        .from('tickets')
        .select()
        .eq('user_id', userId)
        .or('store_name.ilike.%$searchTerm%,category.ilike.%$searchTerm%');
  }

  static Future<String> uploadTicketImage(
    String filePath,
    String fileName,
  ) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');
    try {
      final file = File(filePath);
      final path = 'users/$userId/tickets/$fileName';
      await _storage.from('tickets').upload(path, file);
      return path;
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> deleteTicketImage(String imagePath) async {
    try {
      await _storage.from('tickets').remove([imagePath]);
    } catch (e) {
      print('Error deleting image: $e');
    }
  }

  static String getPublicUrl(String path) {
    if (path.startsWith('http')) return path;
    return _storage.from('tickets').getPublicUrl(path);
  }

  /// Insère le hash dans la table ticket_hashes et renvoie la ligne insérée
  /// (contient le timestamp serveur généré par `now()`).
  static Future<Map<String, dynamic>> storeHash(String hash) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');
    final data = {
      'user_id': userId,
      'hash': hash,
      // created_at sera rempli automatiquement par le DEFAULT now()
    };
    final resp = await _client
        .from('ticket_hashes')
        .insert(data)
        .select() // on veut la ligne retournée (id, created_at, …)
        .single();
    return resp;
  }
}
