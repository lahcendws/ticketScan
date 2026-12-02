import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/services/supabase_service.dart';
import 'package:ticketscan_new/l10n/app_l10n.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import 'home_page.dart';
import 'forgot_password_page.dart';
import 'home_page.dart';

// Palette de la maquette
const Color _bg = Color(0xFFF8FAFC);
const Color _slate200 = Color(0xFFE2E8F0);
const Color _slate300 = Color(0xFFCBD5E1);
const Color _slate400 = Color(0xFF94A3B8);
const Color _slate500 = Color(0xFF64748B);
const Color _slate700 = Color(0xFF334155);
const Color _slate800 = Color(0xFF1E293B);
const Color _indigo = Color(0xFF4F46E5);
const Color _ink = Color(0xFF161616);

const TextStyle _smallLabelStyle = TextStyle(
  fontSize: 11,
  fontWeight: FontWeight.w600,
  letterSpacing: 0.8,
  color: _slate400,
);

const String _googleSvg = '''
<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
<path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/>
<path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/>
<path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z" fill="#FBBC05"/>
<path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z" fill="#EA4335"/>
</svg>
''';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLogin = true;
  bool _isLoading = false;
  bool _obscurePassword = true;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Support
  // ---------------------------------------------------------------------------

  void _showForgotEmailDialog() {
    final String key = Localizations.localeOf(context).languageCode == 'fr' ? 'forgot_email_title' : 'forgot_email_title';
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppL10n.of(context, key) ?? 'Email oublié ?'),
        content: Text(
          AppL10n.of(context, 'forgot_email_content') ?? 'Instructions pour retrouver votre email...',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppL10n.of(context, 'cancel') ?? 'Fermer'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _contactSupport();
            },
            child: Text(AppL10n.of(context, 'contact_support_button') ?? 'Contacter le support'),
          ),
        ],
      ),
    );
  }

  Future<void> _contactSupport() async {
    final String subject = Uri.encodeComponent(
      "[TicketScan] Aide Connexion / Identifiant oublié",
    );
    final String body = Uri.encodeComponent(
      "Bonjour, je n'arrive pas à retrouver mon identifiant TicketScan. Voici mes informations (Nom, justificatif de paiement si Premium, etc.) : ",
    );
    final Uri emailLaunchUri = Uri.parse(
      "mailto:ticketscan1.help@outlook.fr?subject=$subject&body=$body",
    );

    try {
      if (await canLaunchUrl(emailLaunchUri)) {
        await launchUrl(emailLaunchUri);
      } else {
        throw 'Impossible d\'ouvrir l\'application email';
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Veuillez envoyer un mail à ticketscan1.help@outlook.fr',
            ),
          ),
        );
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Erreurs
  // ---------------------------------------------------------------------------

  String _mapAuthError(String errorMessage) {
    final msg = errorMessage.toLowerCase();
    if (msg.contains('invalid login credentials') ||
        msg.contains('invalid_credentials')) {
      return AppL10n.of(context, 'error_invalid_credentials');
    }
    if (msg.contains('email not confirmed') ||
        msg.contains('email_not_confirmed')) {
      return AppL10n.of(context, 'error_email_not_confirmed');
    }
    if (msg.contains('user not found') || msg.contains('user_not_found')) {
      return AppL10n.of(context, 'error_user_not_found');
    }
    if (msg.contains('weak password') || msg.contains('weak_password')) {
      return AppL10n.of(context, 'error_weak_password');
    }
    if (msg.contains('already registered') ||
        msg.contains('user_already_exists') ||
        msg.contains('already been registered')) {
      return AppL10n.of(context, 'error_email_taken');
    }
    if (msg.contains('rate limit') ||
        msg.contains('too many requests') ||
        msg.contains('over_request_rate_limit')) {
      return AppL10n.of(context, 'error_too_many_requests');
    }
    if (msg.contains('network') ||
        msg.contains('socket') ||
        msg.contains('connection')) {
      return AppL10n.of(context, 'error_network');
    }
    return AppL10n.of(context, 'error_generic');
  }

  // ---------------------------------------------------------------------------
  // Authentification
  // ---------------------------------------------------------------------------

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      if (_isLogin) {
        final response = await SupabaseService.signInWithEmail(
          _emailController.text.trim(),
          _passwordController.text,
        );
        if (response.session != null && mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        } else if (mounted) {
          _showInfoDialog(
            title: AppL10n.of(context, 'success_email_not_confirmed_title') ?? 'Email non confirmé',
            message: AppL10n.of(context, 'success_email_not_confirmed_msg') ?? 'Veuillez vérifier votre boîte mail.',
          );
        }
      } else {
        final response = await SupabaseService.signUpWithEmail(
          _emailController.text.trim(),
          _passwordController.text,
        );
        if (mounted) {
          if (response.session != null) {
            // Confirmation d'email désactivée : connexion automatique
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          } else {
            // Confirmation d'email activée : message avec option de renvoi
            _showInfoDialog(
              title: AppL10n.of(context, 'success_account_created_title') ?? 'Compte créé !',
              message: AppL10n.of(context, 'success_account_created_msg') ?? 'Un email de confirmation vous a été envoyé.',
              onConfirm: () => setState(() => _isLogin = true),
              onResend: () => _resendConfirmationEmail(
                AppL10n.of(context, 'email') ?? _emailController.text.trim(),
              ),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        final errorTitle = _isLogin
            ? AppL10n.of(context, 'error_title')
            : AppL10n.of(context, 'error_signup_title');
        _showErrorDialog(
          title: errorTitle,
          message: _mapAuthError(e.toString()),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _resendConfirmationEmail(String email) async {
    if (email.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Adresse email requise pour renvoyer l\'email de confirmation',
            ),
          ),
        );
      }
      return;
    }

    try {
      await SupabaseService.resendConfirmationEmail(email);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email de confirmation renvoyé')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Échec de l\'envoi de l\'email: $e')),
        );
      }
    }
  }

  Future<void> _signInWithGoogle() async {
    final loc = AppLocalizations.of(context);
    setState(() => _isLoading = true);
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
        clientId: Platform.isIOS ? dotenv.env['GOOGLE_IOS_CLIENT_ID'] : null,
        serverClientId: dotenv.env['GOOGLE_WEB_CLIENT_ID'],
      );

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      // Annulé par l'utilisateur (le finally remet _isLoading à false)
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final String? idToken = googleAuth.idToken;
      final String? accessToken = googleAuth.accessToken;

      if (idToken == null) {
        throw Exception('Google Sign-In failed: no ID token');
      }

      final response = await SupabaseService.signInWithOAuth(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );

      if (response.session != null && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    } catch (e) {
      debugPrint('Google sign-in error: $e');
      if (mounted) {
        _showErrorDialog(
          title: loc?.get('error_title') ?? 'Erreur de connexion',
          message: _mapAuthError(e.toString(), loc),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithApple() async {
    final loc = AppLocalizations.of(context);
    setState(() => _isLoading = true);
    try {
      final rawNonce = SupabaseService.generateNonce();
      final hashedNonce = SupabaseService.sha256ofString(rawNonce);

      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce, // haché pour Apple
      );

      final idToken = appleCredential.identityToken;
      if (idToken == null) {
        throw Exception('Apple Sign-In failed: no ID token');
      }

      final response = await SupabaseService.signInWithOAuth(
        provider: OAuthProvider.apple,
        idToken: idToken,
        nonce: rawNonce, // brut pour Supabase
      );

      if (response.session != null && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code != AuthorizationErrorCode.canceled && mounted) {
        _showErrorDialog(
          title: loc?.get('error_title') ?? 'Erreur de connexion',
          message: _mapAuthError(e.toString(), loc),
        );
      }
    } catch (e) {
      debugPrint('Apple sign-in error: $e');
      if (mounted) {
        _showErrorDialog(
          title: loc?.get('error_title') ?? 'Erreur de connexion',
          message: _mapAuthError(e.toString(), loc),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _toggleAuthMode() {
    setState(() => _isLogin = !_isLogin);
    _animationController.reset();
    _animationController.forward();
  }

  // ---------------------------------------------------------------------------
  // Dialogues
  // ---------------------------------------------------------------------------

  void _showInfoDialog({
    required String title,
    required String message,
    VoidCallback? onConfirm,
    VoidCallback? onResend,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: Icon(
          Icons.check_circle_outline,
          color: Colors.green.shade600,
          size: 48,
        ),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade700,
            height: 1.4,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onResend != null) ...[
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onResend.call();
                  },
                  child: Text(
                    AppL10n.of(context, 'resend_email') ?? 'Renvoyer l\'email',
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  onConfirm?.call();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _indigo,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 32,
                  ),
                ),
                child: Text(AppL10n.of(context, 'ok') ?? 'OK'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showErrorDialog({required String title, required String message}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: Icon(Icons.error_outline, color: Colors.red.shade600, size: 48),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade700,
            height: 1.4,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(AppL10n.of(context, 'ok') ?? 'OK'),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Interface
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: AnimatedBuilder(
            animation: _fadeAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: _fadeAnimation.value,
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 40),
                      // Logo
                      Center(
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/icons/app_icon.png',
                              width: 80,
                              height: 80,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'TicketScan',
                              style: Theme.of(context).textTheme.headlineLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).primaryColor,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 48),
                      CustomTextField(
                        key: const Key('email_field'),
                        controller: _emailController,
                        label: AppL10n.of(context, 'email') ?? 'Email',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.email_outlined,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        key: const Key('password_field'),
                        controller: _passwordController,
                        label: AppL10n.of(context, 'password') ?? 'Mot de passe',
                        obscureText: _obscurePassword,
                        prefixIcon: Icons.lock_outline,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        text: _isLogin
                            ? AppL10n.of(context, 'sign_in') ?? 'Se connecter'
                            : AppL10n.of(context, 'sign_up') ?? 'S\'inscrire',
                        onPressed: _submit,
                        isLoading: _isLoading,
                      ),
                      const SizedBox(height: 24),
                      // BIENVENUE / WELCOME
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            AppL10n.of(context, 'welcome_title') ?? 'Bienvenue !',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              AppL10n.of(context, 'welcome_subtitle') ?? 'Gardez vos tickets et garanties\nau même endroit.',
                              style: const TextStyle(
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Center(
                        child: TextButton(
                          onPressed: _toggleAuthMode,
                          child: Text(
                            _isLogin
                                ? AppL10n.of(context, 'no_account_question') ?? 'Pas encore de compte ? S\'inscrire'
                                : AppL10n.of(context, 'already_account_question') ?? 'Déjà un compte ? Se connecter',
                          ),
                        ),
                      ),
                      if (_isLogin) ...[
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ForgotPasswordPage(),
                              ),
                            ),
                            child: Text(
                              AppL10n.of(context, 'forgot_password') ?? 'Mot de passe oublié ?',
                              style: TextStyle(
                                fontSize: 11,
                                color: Theme.of(
                                  context,
                                ).primaryColor.withOpacity(0.85),
                              ),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 30),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _fieldLabel(loc?.get('password') ?? 'Mot de passe'),
                  TextFormField(
                    key: const Key('password_field'),
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    style: const TextStyle(fontSize: 14, color: _ink),
                    decoration: _inputDecoration(
                      hint: '••••••••',
                      icon: Icons.lock_outline,
                      suffix: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: _slate400,
                          size: 20,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                    ),
                    validator: (value) {
                      final v = value ?? '';
                      if (v.isEmpty) {
                        return loc?.get('error_password_required') ??
                            'Mot de passe requis';
                      }
                      if (!_isLogin && v.length < 6) {
                        return loc?.get('error_weak_password') ??
                            'Le mot de passe doit contenir au moins 6 caractères.';
                      }
                      return null;
                    },
                  ),
                  if (_isLogin) ...[
                    const SizedBox(height: 8),
                    _buildOptionsRow(loc),
                  ],
                  const SizedBox(height: 16),
                  _buildSubmitButton(loc),
                  const SizedBox(height: 24),
                  _buildDivider(
                    loc?.get('or_continue_with') ?? 'Ou continuer avec',
                  ),
                  const SizedBox(height: 20),
                  _buildSocialAuthButtons(loc),
                  const SizedBox(height: 28),
                  _buildToggleFooter(loc),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations? loc) {
    return Column(
      children: [
        const SizedBox(height: 8),
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _indigo.withOpacity(0.14),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset('assets/icons/app_icon.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          loc?.get('welcome') ?? 'Bienvenue',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            height: 1.25,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
            color: _ink,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          loc?.get('sign_in_prompt') ?? 'Connectez-vous à votre compte',
          textAlign: TextAlign.center,
          // même style que « Ou continuer avec », mais sans le gras
          style: _smallLabelStyle.copyWith(fontWeight: FontWeight.w400),
        ),
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
          color: _slate700,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 14, color: _slate400),
      prefixIcon: Icon(icon, color: _slate400, size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      enabledBorder: border(_slate200),
      focusedBorder: border(_indigo, 1.5),
      errorBorder: border(Colors.red.shade400),
      focusedErrorBorder: border(Colors.red.shade400, 1.5),
    );
  }

  Widget _buildOptionsRow(AppLocalizations? loc) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ForgotPasswordPage()),
          ),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            loc?.get('forgot_password') ?? 'Mot de passe oublié ?',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _indigo,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(AppLocalizations? loc) {
    final label = _isLogin
        ? (loc?.get('sign_in') ?? 'Se connecter')
        : (loc?.get('sign_up') ?? 'S\'inscrire');
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: _indigo,
          foregroundColor: Colors.white,
          disabledBackgroundColor: _indigo.withOpacity(0.6),
          disabledForegroundColor: Colors.white,
          elevation: 3,
          shadowColor: _indigo.withOpacity(0.3),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: _isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 18),
                ],
              ),
      ),
    );
  }

  Widget _buildDivider(String text) {
    return Row(
      children: [
        const Expanded(child: Divider(color: _slate200, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            text.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
              color: _slate400,
            ),
          ),
        ),
        const Expanded(child: Divider(color: _slate200, height: 1)),
      ],
    );
  }

  Widget _buildSocialAuthButtons(AppLocalizations? loc) {
  final bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;
  return Column(
    children: [
      // Google : masqué sur iOS
      if (!isIOS)
        _socialButton(
          icon: SvgPicture.string(_googleSvg, width: 20, height: 20),
          label: loc?.get('sign_in_with_google') ?? 'Continuer avec Google',
          onPressed: _isLoading ? null : _signInWithGoogle,
        ),
      // Apple : uniquement sur iOS
      if (isIOS)
        _socialButton(
          icon: const Icon(Icons.apple, size: 24, color: _ink),
          label: loc?.get('sign_in_with_apple') ?? 'Continuer avec Apple',
          onPressed: _isLoading ? null : _signInWithApple,
        ),
    ],
  );
}

  Widget _socialButton({
    required Widget icon,
    required String label,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: _slate800,
          side: const BorderSide(color: _slate200),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: SizedBox(
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(alignment: Alignment.centerLeft, child: icon),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleFooter(AppLocalizations? loc) {
    final question = _isLogin
        ? (loc?.get('no_account_question') ?? 'Pas encore de compte ?')
        : (loc?.get('already_account_question') ?? 'Déjà un compte ?');
    final action = _isLogin
        ? (loc?.get('sign_up') ?? 'S\'inscrire')
        : (loc?.get('sign_in') ?? 'Se connecter');
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(question, style: const TextStyle(fontSize: 14, color: _slate500)),
        TextButton(
          onPressed: _toggleAuthMode,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            action,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _indigo,
            ),
          ),
        ),
      ],
    );
  }
}