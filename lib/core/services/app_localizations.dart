import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const Map<String, String> _fr = {
    'app_name': 'TicketScan',
    'ok': 'OK',
    'cancel': 'Annuler',
    'save': 'Enregistrer',
    'delete': 'Supprimer',
    'delete_ticket': 'Supprimer le ticket',
    'edit': 'Modifier',
    'search': 'Rechercher',
    'sign_in': 'Se connecter',
    'sign_up': 'S\'inscrire',
    'no_account_prompt': 'Pas encore de compte ? S\'inscrire',
    'already_account_prompt': 'Déjà un compte ? Se connecter',
    'welcome': 'Bienvenue',
    'or_continue_with': 'Ou continuer avec',
    'remember_me': 'Se souvenir de moi',
    'no_account_question': 'Pas encore de compte ?',
    'already_account_question': 'Déjà un compte ?',
    'sign_out': 'Se déconnecter',
    'email': 'Email',
    'password': 'Mot de passe',
    'tickets': 'Tickets',
    'search_tickets': 'Rechercher un ticket',
    'scan': 'Scanner',
    'profile': 'Profil',
    'home': 'Accueil',
    'quick_search': 'Recherche rapide',
    'search_hint': 'Tapez un nom de magasin...',
    'recent_searches': 'Recherches récentes',
    'no_recent_searches': 'Aucune recherche récente',
    'my_tickets': 'Mes tickets',
    'registered_tickets': 'Tickets enregistrés',
    'free_offer_limit': 'Offre gratuite : 3 tickets max',
    'premium_ticket_access': 'Tickets illimités',
    'export_pdf': 'Exporter PDF',
    'ticket_actions': 'Actions du ticket',
    'no_tickets': 'Aucun ticket enregistré',
    'ticket_details': 'Détails du ticket',
    'store_name': 'Magasin',
    'date': 'Date d\'achat',
    'total_amount': 'Montant total',
    'products': 'Articles',
    'warranty': 'Garantie',
    'warranty_end_date': 'Fin de garantie',
    'settings': 'Paramètres',
    'privacy_policy': 'Politique de confidentialité',
    'about': 'À propos',
    'upgrade_premium': 'Passer au Premium',
    'premium_plan': 'Version Premium',
    'best_value_badge': 'Meilleure valeur',
    'unlimited_scans': 'Scans illimités',
    'monthly_limit': 'Limite de 3 tickets atteinte.',
    'later': 'Plus tard',
    'per_month': '/ Mois',
    'per_year': '/ An',
    'limit_reached_msg': 'Vous avez utilisé vos 3 tickets gratuits.',
    'limit_reached_sub':
        'Votre accès est limité. Abonnez-vous dès maintenant pour bénéficier d\'un accès complet.',
    'subscribe': 'Souscrire',
    'terms_of_service': 'Conditions d\'utilisation',
    'premium_yearly_detail': 'Abonnement annuel',
    'premium_monthly_detail': 'Abonnement mensuel',
    'manage_unlimited': 'Gérez tous vos tickets sans limite',
    'yearly': 'Annuel',
    'monthly': 'Mensuel',
    'premium_unlock_msg': 'Accès illimité à toutes les fonctions',
    'payment_secure_note_google_play':
        'Le paiement sera traité de manière sécurisée par Google Play. Vous pouvez annuler à tout moment dans vos paramètres Google Play.',
    'payment_secure_note_app_store':
        'Le paiement sera traité de manière sécurisée par l\'App Store. Vous pouvez annuler à tout moment dans vos réglages.',
    'payment_button_google_play': 'Payer via Google Play',
    'payment_button_app_store': 'Payer via l\'App Store',
    'payment_button_unsupported': 'Paiement non disponible',
    'payment_service_unavailable_google_play':
        'Google Play n\'est pas disponible pour le moment. Veuillez réessayer.',
    'payment_service_unavailable_app_store':
        'L\'App Store n\'est pas disponible pour le moment. Veuillez réessayer.',
    'payment_platform_unsupported':
        'Le paiement d\'abonnement n\'est pas disponible sur cette plateforme.',
    'payment_error_generic':
        'Le paiement n\'a pas pu aboutir. Veuillez réessayer.',
    'premium_activated': 'Félicitations ! Vous êtes maintenant Premium 🚀',
    'live_env': 'Environnement en direct',
    'premium_banner_msg': 'Passez à la version Premium',
    'contact_support': 'Contacter le support',
    'delete_account': 'Supprimer mon compte',
    'delete_account_warning':
        'Attention : cette action est irréversible. Toutes vos données seront supprimées.',
    'delete_account_premium_warning':
        'Ton abonnement continuera d\'être facturé par Apple/Google,\nrésilie-le d\'ici : [lien gestion abonnement]',
    'delete_account_premium_warning_ios':
        'Votre abonnement continuera d\'être facturé par Apple, vous pouvez le résilier ici : [lien gestion abonnement]',
    'delete_account_premium_warning_android':
        'Votre abonnement continuera d\'être facturé par Google, vous pouvez le résilier ici : [lien gestion abonnement]',
    'dark_mode': 'Thème',
    'theme_light': 'Clair',
    'theme_dark': 'Sombre',
    'theme_system': 'Système',
    'language': 'Langue',
    'language_french': 'Français',
    'language_english': 'English',
    'forgot_password': 'Mot de passe oublié ?',
    'forgot_email': 'Identifiant / Email oublié ?',
    'resend_email': 'Renvoyer l\'email',
    'reset_password': 'Réinitialiser le mot de passe',
    'send_reset_link': 'Envoyer le lien de réinitialisation',
    'new_password': 'Nouveau mot de passe',
    'confirm_password': 'Confirmer le mot de passe',
    'passwords_dont_match': 'Les mots de passe ne correspondent pas',
    'password_reset_success':
        'Votre mot de passe a été réinitialisé avec succès !',
    'reset_link_sent':
        'Un lien de réinitialisation a été envoyé à votre adresse email.',
    'forgot_email_title': 'Email oublié ?',
    'forgot_email_content':
        'Pour retrouver votre compte, nous vous invitons à :\n\n1. Rechercher "TicketScan" dans vos boîtes mail pour retrouver l\'email d\'inscription.\n\n2. Si vous avez un abonnement Premium actif, contactez le support avec votre justificatif pour retrouver votre compte.',
    'contact_support_button': 'Contacter le support',
    // Auth error messages
    'error_title': 'Erreur de connexion',
    'error_invalid_credentials':
        'Email ou mot de passe incorrect. Veuillez vérifier vos identifiants et réessayer.',
    'error_email_not_confirmed':
        'Votre adresse email n\'a pas encore été confirmée. Veuillez vérifier votre boîte de réception.',
    'error_user_not_found': 'Aucun compte trouvé avec cette adresse email.',
    'error_weak_password':
        'Le mot de passe doit contenir au moins 6 caractères.',
    'error_email_taken': 'Un compte existe déjà avec cette adresse email.',
    'error_too_many_requests':
        'Trop de tentatives. Veuillez patienter quelques minutes avant de réessayer.',
    'error_network':
        'Erreur de connexion réseau. Vérifiez votre connexion internet et réessayez.',
    'error_generic': 'Une erreur est survenue. Veuillez réessayer.',
    'error_signup_title': 'Erreur d\'inscription',
    // Auth success messages
    'success_email_not_confirmed_title': 'Email non confirmé',
    'success_email_not_confirmed_msg':
        'Veuillez vérifier votre boîte mail et cliquer sur le lien de confirmation.',
    'success_account_created_title': 'Compte créé !',
    'success_account_created_msg':
        'Un email de confirmation vous a été envoyé.',
    'no_warranty_title': 'Aucun produit sous garantie',
    'edit_ticket': 'Modifier le ticket',
    'sign_in_prompt': 'Connectez-vous à votre compte',
    // Social auth buttons
    'sign_in_with_google': 'Continuer avec Google',
    'sign_in_with_apple': 'Continuer avec Apple',
  };

  static const Map<String, String> _en = {
    'app_name': 'TicketScan',
    'ok': 'OK',
    'cancel': 'Cancel',
    'save': 'Save',
    'delete': 'Delete',
    'delete_ticket': 'Delete ticket',
    'edit': 'Edit',
    'search': 'Search',
    'sign_in': 'Sign in',
    'sign_up': 'Sign up',
    'no_account_prompt': 'No account yet? Sign up',
    'already_account_prompt': 'Already have an account? Sign in',
    'welcome': 'Welcome',
    'or_continue_with': 'Or continue with',
    'remember_me': 'Remember me',
    'no_account_question': 'No account yet?',
    'already_account_question': 'Already have an account?',
    'sign_out': 'Sign out',
    'email': 'Email',
    'password': 'Password',
    'tickets': 'Tickets',
    'search_tickets': 'Search for a ticket',
    'scan': 'Scan',
    'profile': 'Profile',
    'home': 'Home',
    'quick_search': 'Quick search',
    'search_hint': 'Type a store name...',
    'recent_searches': 'Recent searches',
    'no_recent_searches': 'No recent searches',
    'my_tickets': 'My tickets',
    'registered_tickets': 'Registered tickets',
    'free_offer_limit': 'Free offer limit: 3 tickets max',
    'premium_ticket_access': 'Premium ticket access',
    'export_pdf': 'Export PDF',
    'ticket_actions': 'Ticket actions',
    'no_tickets': 'No tickets recorded',
    'ticket_details': 'Ticket details',
    'store_name': 'Store name',
    'date': 'Date',
    'total_amount': 'Total amount',
    'products': 'Products',
    'warranty': 'Warranty',
    'warranty_end_date': 'Warranty end date',
    'settings': 'Settings',
    'privacy_policy': 'Privacy policy',
    'about': 'About',
    'upgrade_premium': 'Upgrade to Premium',
    'premium_plan': 'Premium plan',
    'best_value_badge': 'Best value',
    'unlimited_scans': 'Unlimited scans',
    'monthly_limit': 'Monthly limit reached.',
    'later': 'Later',
    'per_month': '/ Month',
    'per_year': '/ Year',
    'limit_reached_msg': 'You have used your 3 free tickets.',
    'limit_reached_sub':
        'Your access is limited. Subscribe now for full access.',
    'subscribe': 'Subscribe',
    'terms_of_service': 'Terms of service',
    'premium_yearly_detail': 'Yearly subscription',
    'premium_monthly_detail': 'Monthly subscription',
    'manage_unlimited': 'Manage all your tickets without limit',
    'yearly': 'Yearly',
    'monthly': 'Monthly',
    'premium_unlock_msg': 'Unlock all features',
    'payment_secure_note_google_play':
        'Payment will be processed securely by Google Play. You can cancel anytime in your Google Play settings.',
    'payment_secure_note_app_store':
        'Payment will be processed securely by the App Store. You can cancel anytime in your settings.',
    'payment_button_google_play': 'Pay via Google Play',
    'payment_button_app_store': 'Pay via the App Store',
    'payment_button_unsupported': 'Payment not supported',
    'payment_service_unavailable_google_play':
        'Google Play is not available at the moment. Please try again.',
    'payment_service_unavailable_app_store':
        'The App Store is not available at the moment. Please try again.',
    'payment_platform_unsupported':
        'Subscription payment is not supported on this platform.',
    'payment_error_generic': 'Payment failed. Please try again.',
    'premium_activated': 'Congratulations! You are now Premium 🚀',
    'live_env': 'Live environment',
    'premium_banner_msg': 'Upgrade to Premium',
    'contact_support': 'Contact support',
    'delete_account': 'Delete my account',
    'delete_account_warning':
        'Warning: this action is irreversible. All your data will be deleted.',
    'delete_account_premium_warning':
        'Your subscription will continue to be billed by Apple/Google,\ncancel it here: [subscription management link]',
    'delete_account_premium_warning_ios':
        'Your subscription will continue to be billed by Apple,\nyou can cancel it here: [subscription management link]',
    'delete_account_premium_warning_android':
        'Your subscription will continue to be billed by Google,\nyou can cancel it here: [subscription management link]',
    'dark_mode': 'Dark mode',
    'theme_light': 'Light',
    'theme_dark': 'Dark',
    'theme_system': 'System',
    'language': 'Language',
    'language_french': 'French',
    'language_english': 'English',
    'forgot_password': 'Forgot password?',
    'forgot_email': 'Forgot email/username?',
    'resend_email': 'Resend email',
    'reset_password': 'Reset password',
    'send_reset_link': 'Send reset link',
    'new_password': 'New password',
    'confirm_password': 'Confirm password',
    'passwords_dont_match': 'Passwords do not match',
    'password_reset_success': 'Your password has been successfully reset!',
    'reset_link_sent': 'A reset link has been sent to your email address.',
    'forgot_email_title': 'Forgot email?',
    'forgot_email_content':
        'To recover your account, we invite you to:\n\n1. Search for "TicketScan" in your email boxes to find the sign-up email.\n\n2. If you have an active Premium subscription, contact support with your proof to recover your account.',
    'contact_support_button': 'Contact support',
    // Auth error messages
    'error_title': 'Sign in error',
    'error_invalid_credentials':
        'Invalid email or password. Please check your credentials and try again.',
    'error_email_not_confirmed':
        'Your email has not yet been confirmed. Please check your inbox.',
    'error_user_not_found': 'No account found with this email address.',
    'error_weak_password': 'Password must be at least 6 characters.',
    'error_email_taken': 'An account already exists with this email address.',
    'error_too_many_requests':
        'Too many attempts. Wait a few minutes before trying again.',
    'error_network':
        'Network error. Check your internet connection and try again.',
    'error_generic': 'An error occurred. Please try again.',
    'error_signup_title': 'Sign up error',
    // Auth success messages
    'success_email_not_confirmed_title': 'Email not confirmed',
    'success_email_not_confirmed_msg':
        'Please check your email and click the confirmation link.',
    'success_account_created_title': 'Account created !',
    'success_account_created_msg': 'A confirmation email has been sent to you.',
    'no_warranty_title': 'No warranted product',
    'edit_ticket': 'Edit ticket',
    // Social auth buttons
    'sign_in_with_google': 'Continue with Google',
    'sign_in_with_apple': 'Continue with Apple',
    'sign_in_prompt': 'Sign in to your account to continue',
  };

  String get(String key) {
    Map<String, String> translations = (locale.languageCode == 'en')
        ? _en
        : _fr;
    return translations[key] ?? key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();
  @override
  bool isSupported(Locale locale) => ['en', 'fr'].contains(locale.languageCode);
  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);
  @override
  bool shouldReload(LocalizationsDelegate<AppLocalizations> old) => false;
}
