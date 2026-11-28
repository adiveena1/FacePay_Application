import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';
import '../models/app_user.dart';

/// Manages the active user session and derives display identity from the
/// authenticated email address. Never stores passwords in local storage.
class AuthSessionService {
  static AppUser? _currentUser;

  /// Whether an authenticated user session is currently active in memory
  static bool get isSignedIn => _currentUser != null;

  /// Active user profile, falling back safely if accessed before login
  static AppUser get currentUser =>
      _currentUser ??
      AppUser(
        id: 'guest_user',
        displayName: extractNameFromEmail('adityaveena1@gmail.com'),
        email: 'adityaveena1@gmail.com',
        createdAt: DateTime.now(),
      );

  /// Extract a readable Title-Case display name from an email's local part.
  /// Examples:
  /// - `john.doe@gmail.com` -> `John Doe`
  /// - `rahul_sharma@upi.in` -> `Rahul Sharma`
  /// - `adityaveena1@gmail.com` -> `Adityaveena1`
  /// - `mary-jane+pay@yahoo.com` -> `Mary Jane`
  static String extractNameFromEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty || !trimmed.contains('@')) {
      return AppConstants.defaultUserName;
    }

    // Extract local part before '@' and ignore '+subaddress' tags
    final localPart = trimmed.split('@').first.split('+').first;
    final tokens = localPart
        .split(RegExp(r'[._\-]+'))
        .where((token) => token.trim().isNotEmpty)
        .toList();

    if (tokens.isEmpty) {
      return AppConstants.defaultUserName;
    }

    final formattedTokens = tokens.map((token) {
      final clean = token.trim();
      if (clean.length == 1) {
        return clean.toUpperCase();
      }
      return '${clean[0].toUpperCase()}${clean.substring(1).toLowerCase()}';
    });

    return formattedTokens.join(' ');
  }

  /// Sanitize email into a valid document-safe user ID for Firestore & keys
  static String deriveUserIdFromEmail(String email) {
    final normalized = email.trim().toLowerCase();
    final sanitized = normalized.replaceAll(RegExp(r'[^a-z0-9]'), '_');
    return sanitized.isEmpty ? 'user_guest' : 'user_$sanitized';
  }

  /// Sign in with email and persist display profile (never stores password)
  static Future<AppUser> signInWithEmail({
    required String email,
    String? customDisplayName,
    bool isDemo = false,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final trimmedCustomName = customDisplayName?.trim();
    final displayName =
        (trimmedCustomName != null && trimmedCustomName.isNotEmpty)
        ? trimmedCustomName
        : extractNameFromEmail(normalizedEmail);

    final user = AppUser(
      id: deriveUserIdFromEmail(normalizedEmail),
      displayName: displayName,
      email: normalizedEmail,
      isDemoAccount: isDemo,
      createdAt: DateTime.now(),
    );

    _currentUser = user;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.prefKeyUserEmail, user.email);
    await prefs.setString(AppConstants.prefKeyUserName, user.displayName);
    await prefs.setString(AppConstants.prefKeyUserId, user.id);
    await prefs.setBool(AppConstants.prefKeyIsDemoUser, user.isDemoAccount);

    return user;
  }

  /// Restore previously signed-in user metadata from local storage
  static Future<AppUser?> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString(AppConstants.prefKeyUserEmail);
    final name = prefs.getString(AppConstants.prefKeyUserName);
    final id = prefs.getString(AppConstants.prefKeyUserId);
    final isDemo = prefs.getBool(AppConstants.prefKeyIsDemoUser) ?? false;

    if (email == null || email.isEmpty) {
      return null;
    }

    _currentUser = AppUser(
      id: id ?? deriveUserIdFromEmail(email),
      displayName: (name != null && name.isNotEmpty)
          ? name
          : extractNameFromEmail(email),
      email: email,
      isDemoAccount: isDemo,
      createdAt: DateTime.now(),
    );

    return _currentUser;
  }

  /// Clear active authentication session
  static Future<void> signOut() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.prefKeyUserEmail);
    await prefs.remove(AppConstants.prefKeyUserName);
    await prefs.remove(AppConstants.prefKeyUserId);
    await prefs.remove(AppConstants.prefKeyIsDemoUser);
  }
}
