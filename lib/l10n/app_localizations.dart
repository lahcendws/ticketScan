import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'TicketScan'**
  String get appName;

  /// OK button
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Delete ticket action
  ///
  /// In en, this message translates to:
  /// **'Delete ticket'**
  String get deleteTicket;

  /// Edit button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Search action
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Sign in button
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// Sign up button
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No account prompt
  ///
  /// In en, this message translates to:
  /// **'No account yet? Sign up'**
  String get noAccountPrompt;

  /// Already has account prompt
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get alreadyAccountPrompt;

  /// Welcome message
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// Or continue with text
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// Remember me checkbox
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No account question
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccountQuestion;

  /// Already has account question
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyAccountQuestion;

  /// Sign out action
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Tickets label
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get tickets;

  /// Search tickets placeholder
  ///
  /// In en, this message translates to:
  /// **'Search for a ticket'**
  String get searchTickets;

  /// Scan tab
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// Profile tab
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Home tab
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Quick search label
  ///
  /// In en, this message translates to:
  /// **'Quick search'**
  String get quickSearch;

  /// Search hint text
  ///
  /// In en, this message translates to:
  /// **'Type a store name...'**
  String get searchHint;

  /// Recent searches label
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get recentSearches;

  /// No recent searches message
  ///
  /// In en, this message translates to:
  /// **'No recent searches'**
  String get noRecentSearches;

  /// My tickets tab
  ///
  /// In en, this message translates to:
  /// **'My tickets'**
  String get myTickets;

  /// Registered tickets label
  ///
  /// In en, this message translates to:
  /// **'Registered tickets'**
  String get registeredTickets;

  /// Free offer limit message
  ///
  /// In en, this message translates to:
  /// **'Free offer limit: 3 tickets max'**
  String get freeOfferLimit;

  /// Premium ticket access
  ///
  /// In en, this message translates to:
  /// **'Premium ticket access'**
  String get premiumTicketAccess;

  /// Export PDF action
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// Ticket actions menu
  ///
  /// In en, this message translates to:
  /// **'Ticket actions'**
  String get ticketActions;

  /// No tickets message
  ///
  /// In en, this message translates to:
  /// **'No tickets recorded'**
  String get noTickets;

  /// Ticket details title
  ///
  /// In en, this message translates to:
  /// **'Ticket details'**
  String get ticketDetails;

  /// Store name label
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get storeName;

  /// Purchase date label
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// Total amount label
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get totalAmount;

  /// Products label
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// Warranty label
  ///
  /// In en, this message translates to:
  /// **'Warranty'**
  String get warranty;

  /// Warranty end date label
  ///
  /// In en, this message translates to:
  /// **'Warranty end date'**
  String get warrantyEndDate;

  /// Settings title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Privacy policy link
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// About page title
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// Upgrade to premium button
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get upgradePremium;

  /// Premium plan label
  ///
  /// In en, this message translates to:
  /// **'Premium plan'**
  String get premiumPlan;

  /// Best value badge
  ///
  /// In en, this message translates to:
  /// **'Best value'**
  String get bestValueBadge;

  /// Unlimited scans feature
  ///
  /// In en, this message translates to:
  /// **'Unlimited scans'**
  String get unlimitedScans;

  /// Monthly limit reached message
  ///
  /// In en, this message translates to:
  /// **'Monthly limit reached.'**
  String get monthlyLimit;

  /// Later button
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// Per month label
  ///
  /// In en, this message translates to:
  /// **'/ Month'**
  String get perMonth;

  /// Per year label
  ///
  /// In en, this message translates to:
  /// **'/ Year'**
  String get perYear;

  /// Limit reached message
  ///
  /// In en, this message translates to:
  /// **'You have used your 3 free tickets.'**
  String get limitReachedMsg;

  /// Limit reached subscription message
  ///
  /// In en, this message translates to:
  /// **'Your access is limited. Subscribe now for full access.'**
  String get limitReachedSub;

  /// Subscribe button
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscribe;

  /// Terms of service link
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get termsOfService;

  /// Yearly subscription detail
  ///
  /// In en, this message translates to:
  /// **'Yearly subscription'**
  String get premiumYearlyDetail;

  /// Monthly subscription detail
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription'**
  String get premiumMonthlyDetail;

  /// Manage unlimited tickets
  ///
  /// In en, this message translates to:
  /// **'Manage all your tickets without limit'**
  String get manageUnlimited;

  /// Yearly period
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// Monthly period
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// Premium unlock message
  ///
  /// In en, this message translates to:
  /// **'Unlock all features'**
  String get premiumUnlockMsg;

  /// Google Play payment security note
  ///
  /// In en, this message translates to:
  /// **'Payment will be processed securely by Google Play. You can cancel anytime in your Google Play settings.'**
  String get paymentSecureNoteGooglePlay;

  /// App Store payment security note
  ///
  /// In en, this message translates to:
  /// **'Payment will be processed securely by the App Store. You can cancel anytime in your settings.'**
  String get paymentSecureNoteAppStore;

  /// Google Play payment button
  ///
  /// In en, this message translates to:
  /// **'Pay via Google Play'**
  String get paymentButtonGooglePlay;

  /// App Store payment button
  ///
  /// In en, this message translates to:
  /// **'Pay via the App Store'**
  String get paymentButtonAppStore;

  /// Payment unsupported message
  ///
  /// In en, this message translates to:
  /// **'Payment not supported'**
  String get paymentButtonUnsupported;

  /// Google Play unavailable message
  ///
  /// In en, this message translates to:
  /// **'Google Play is not available at the moment. Please try again.'**
  String get paymentServiceUnavailableGooglePlay;

  /// App Store unavailable message
  ///
  /// In en, this message translates to:
  /// **'The App Store is not available at the moment. Please try again.'**
  String get paymentServiceUnavailableAppStore;

  /// Payment platform unsupported
  ///
  /// In en, this message translates to:
  /// **'Subscription payment is not supported on this platform.'**
  String get paymentPlatformUnsupported;

  /// Generic payment error
  ///
  /// In en, this message translates to:
  /// **'Payment failed. Please try again.'**
  String get paymentErrorGeneric;

  /// Premium activated message
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You are now Premium 🚀'**
  String get premiumActivated;

  /// Live environment label
  ///
  /// In en, this message translates to:
  /// **'Live environment'**
  String get liveEnv;

  /// Premium banner message
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get premiumBannerMsg;

  /// Contact support link
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupport;

  /// Delete account action
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccount;

  /// Delete account warning
  ///
  /// In en, this message translates to:
  /// **'Warning: this action is irreversible. All your data will be deleted.'**
  String get deleteAccountWarning;

  /// Delete account premium warning
  ///
  /// In en, this message translates to:
  /// **'Your subscription will continue to be billed by Apple/Google,\ncancel it here: [subscription management link]'**
  String get deleteAccountPremiumWarning;

  /// Delete account premium warning iOS
  ///
  /// In en, this message translates to:
  /// **'Your subscription will continue to be billed by Apple,\nyou can cancel it here: [subscription management link]'**
  String get deleteAccountPremiumWarningIos;

  /// Delete account premium warning Android
  ///
  /// In en, this message translates to:
  /// **'Your subscription will continue to be billed by Google,\nyou can cancel it here: [subscription management link]'**
  String get deleteAccountPremiumWarningAndroid;

  /// Dark mode setting
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// Light theme option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark theme option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// System theme option
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// Language setting
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// French language option
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageFrench;

  /// English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Forgot password link
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// Forgot email link
  ///
  /// In en, this message translates to:
  /// **'Forgot email/username?'**
  String get forgotEmail;

  /// Resend email button
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get resendEmail;

  /// Reset password title
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// Send reset link button
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// New password field
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// Confirm password field
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// Passwords don't match error
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDontMatch;

  /// Password reset success message
  ///
  /// In en, this message translates to:
  /// **'Your password has been successfully reset!'**
  String get passwordResetSuccess;

  /// Reset link sent message
  ///
  /// In en, this message translates to:
  /// **'A reset link has been sent to your email address.'**
  String get resetLinkSent;

  /// Forgot email dialog title
  ///
  /// In en, this message translates to:
  /// **'Forgot email?'**
  String get forgotEmailTitle;

  /// Forgot email content
  ///
  /// In en, this message translates to:
  /// **'To recover your account, we invite you to:\n\n1. Search for \"TicketScan\" in your email boxes to find the sign-up email.\n\n2. If you have an active Premium subscription, contact support with your proof to recover your account.'**
  String get forgotEmailContent;

  /// Contact support button
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupportButton;

  /// Error dialog title
  ///
  /// In en, this message translates to:
  /// **'Sign in error'**
  String get errorTitle;

  /// Invalid credentials error
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password. Please check your credentials and try again.'**
  String get errorInvalidCredentials;

  /// Email not confirmed error
  ///
  /// In en, this message translates to:
  /// **'Your email has not yet been confirmed. Please check your inbox.'**
  String get errorEmailNotConfirmed;

  /// User not found error
  ///
  /// In en, this message translates to:
  /// **'No account found with this email address.'**
  String get errorUserNotFound;

  /// Weak password error
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get errorWeakPassword;

  /// No description provided for @errorEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email address.'**
  String get errorEmailTaken;

  /// Too many requests error
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a few minutes before trying again.'**
  String get errorTooManyRequests;

  /// Network error
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your internet connection and try again.'**
  String get errorNetwork;

  /// Generic error
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again.'**
  String get errorGeneric;

  /// Signup error title
  ///
  /// In en, this message translates to:
  /// **'Sign up error'**
  String get errorSignupTitle;

  /// Email not confirmed success title
  ///
  /// In en, this message translates to:
  /// **'Email not confirmed'**
  String get successEmailNotConfirmedTitle;

  /// Email not confirmed success message
  ///
  /// In en, this message translates to:
  /// **'Please check your email and click the confirmation link.'**
  String get successEmailNotConfirmedMsg;

  /// Account created success title
  ///
  /// In en, this message translates to:
  /// **'Account created !'**
  String get successAccountCreatedTitle;

  /// Account created success message
  ///
  /// In en, this message translates to:
  /// **'A confirmation email has been sent to you.'**
  String get successAccountCreatedMsg;

  /// No warranty title
  ///
  /// In en, this message translates to:
  /// **'No warranted product'**
  String get noWarrantyTitle;

  /// Edit ticket action
  ///
  /// In en, this message translates to:
  /// **'Edit ticket'**
  String get editTicket;

  /// Sign in prompt
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account to continue'**
  String get signInPrompt;

  /// Sign in with Google button
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInWithGoogle;

  /// Sign in with Apple button
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get signInWithApple;

  /// Delete ticket confirmation
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete this ticket?'**
  String get deleteTicketWarning;

  /// Ticket deleted confirmation
  ///
  /// In en, this message translates to:
  /// **'Ticket deleted'**
  String get ticketDeleted;

  /// No warranty edit message
  ///
  /// In en, this message translates to:
  /// **'This ticket has no warranty date. Would you like to add one?'**
  String get noWarrantyEditMsg;

  /// Delete invalid ticket confirmation
  ///
  /// In en, this message translates to:
  /// **'This ticket has no valid data. Would you like to delete it?'**
  String get deleteInvalidTicket;

  /// Edit warranty action
  ///
  /// In en, this message translates to:
  /// **'Edit warranty'**
  String get editWarranty;

  /// Share action
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// App info description
  ///
  /// In en, this message translates to:
  /// **'TicketScan allows you to scan your receipts, automatically extract information and track your warranties.'**
  String get appInfoDescription;

  /// Support page title
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportTitle;

  /// Message sent success
  ///
  /// In en, this message translates to:
  /// **'Your message has been sent successfully!'**
  String get successMessageSent;

  /// Write us button
  ///
  /// In en, this message translates to:
  /// **'Write us'**
  String get writeUs;

  /// Support description
  ///
  /// In en, this message translates to:
  /// **'A question, a problem? Our team is here to help.'**
  String get supportDescription;

  /// Name field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Name hint
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get nameHint;

  /// Field required error
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errorFieldRequired;

  /// Subject field
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// Subject hint
  ///
  /// In en, this message translates to:
  /// **'Subject of your message'**
  String get subjectHint;

  /// Message field
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// Message hint
  ///
  /// In en, this message translates to:
  /// **'Describe your issue...'**
  String get messageHint;

  /// Send button
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendButton;

  /// FAQ title
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// Invalid date format error
  ///
  /// In en, this message translates to:
  /// **'Invalid date format'**
  String get invalidDateFormat;

  /// Error prefix
  ///
  /// In en, this message translates to:
  /// **'Error: '**
  String get errorPrefix;

  /// No warranty message
  ///
  /// In en, this message translates to:
  /// **'No warranty detected for this ticket.'**
  String get noWarrantyMsg;

  /// Abandon scan button
  ///
  /// In en, this message translates to:
  /// **'Abandon scan'**
  String get abandonScan;

  /// Edit products warranty action
  ///
  /// In en, this message translates to:
  /// **'Edit products and warranties'**
  String get editProductsWarranty;

  /// No warranty banner
  ///
  /// In en, this message translates to:
  /// **'No warranty for this product'**
  String get noWarrantyBanner;

  /// Verification dialog title
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verificationTitle;

  /// Image load error
  ///
  /// In en, this message translates to:
  /// **'Error loading image'**
  String get errorImage;

  /// No products detected
  ///
  /// In en, this message translates to:
  /// **'No products detected'**
  String get noProductsDetected;

  /// Product name hint
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get productHint;

  /// Price hint
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceHint;

  /// Date label
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// Warranty years label
  ///
  /// In en, this message translates to:
  /// **'Warranty years'**
  String get warrantyYearsLabel;

  /// Premium features list title
  ///
  /// In en, this message translates to:
  /// **'Premium Features'**
  String get premiumFeaturesListTitle;

  /// Premium badge
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumBadge;

  /// Free tier label
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// Premium active status
  ///
  /// In en, this message translates to:
  /// **'Premium active'**
  String get premiumActiveStatus;

  /// Manage subscription action
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get manageSubscription;

  /// Expired status
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// Premium days remaining
  ///
  /// In en, this message translates to:
  /// **'days remaining'**
  String get premiumDaysRemaining;

  /// Not a valid receipt error
  ///
  /// In en, this message translates to:
  /// **'This is not a valid receipt.'**
  String get scanNotAReceipt;

  /// Quota exceeded error
  ///
  /// In en, this message translates to:
  /// **'Scan quota exceeded.'**
  String get scanQuotaExceeded;

  /// Technical scan error
  ///
  /// In en, this message translates to:
  /// **'Technical error during scan.'**
  String get scanTechnicalError;

  /// Access denied error
  ///
  /// In en, this message translates to:
  /// **'Access denied.'**
  String get scanAccessDenied;

  /// Invalid request error
  ///
  /// In en, this message translates to:
  /// **'Invalid request.'**
  String get scanInvalidRequest;

  /// Service unavailable error
  ///
  /// In en, this message translates to:
  /// **'Service unavailable.'**
  String get scanServiceUnavailable;

  /// Server error
  ///
  /// In en, this message translates to:
  /// **'Server error.'**
  String get scanServerError;

  /// Multi image scan error
  ///
  /// In en, this message translates to:
  /// **'Error during multi-image analysis.'**
  String get scanMultiImageError;

  /// Unexpected scan error
  ///
  /// In en, this message translates to:
  /// **'Unexpected error.'**
  String get scanUnexpectedError;

  /// Save scan error
  ///
  /// In en, this message translates to:
  /// **'Error saving scan.'**
  String get scanSaveError;

  /// PDF warranty certificate title
  ///
  /// In en, this message translates to:
  /// **'PDF Warranty Certificate'**
  String get pdfWarrantyCertificate;

  /// PDF footer text
  ///
  /// In en, this message translates to:
  /// **'Generated by TicketScan'**
  String get pdfFooter;

  /// PDF purchase date label
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get pdfPurchaseDate;

  /// PDF category label
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get pdfCategory;

  /// PDF total amount label
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get pdfTotalAmount;

  /// PDF warranty valid until label
  ///
  /// In en, this message translates to:
  /// **'Warranty Valid Until'**
  String get pdfWarrantyValidUntil;

  /// PDF items detail label
  ///
  /// In en, this message translates to:
  /// **'Items Detail'**
  String get pdfItemsDetail;

  /// PDF warranted label
  ///
  /// In en, this message translates to:
  /// **'Warrantied'**
  String get pdfWarrantied;

  /// PDF purchase proof label
  ///
  /// In en, this message translates to:
  /// **'Purchase Proof'**
  String get pdfPurchaseProof;

  /// PDF preview title
  ///
  /// In en, this message translates to:
  /// **'PDF Preview'**
  String get pdfPreview;

  /// My account label
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get myAccount;

  /// Help page title
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// Premium active label
  ///
  /// In en, this message translates to:
  /// **'Premium Active'**
  String get premiumActive;

  /// Short upgrade label
  ///
  /// In en, this message translates to:
  /// **'Short Upgrade'**
  String get upgradeShort;

  /// Full access label
  ///
  /// In en, this message translates to:
  /// **'Full Access'**
  String get fullAccess;

  /// Premium features label
  ///
  /// In en, this message translates to:
  /// **'Premium Features'**
  String get premiumFeatures;

  /// Unlimited tickets feature
  ///
  /// In en, this message translates to:
  /// **'Unlimited tickets'**
  String get featUnlimitedTickets;

  /// Export feature
  ///
  /// In en, this message translates to:
  /// **'PDF Export'**
  String get featExport;

  /// Warranty reminders feature
  ///
  /// In en, this message translates to:
  /// **'Warranty reminders'**
  String get featReminders;

  /// Warranty tracking feature
  ///
  /// In en, this message translates to:
  /// **'Warranty tracking'**
  String get featWarranty;

  /// Premium page title
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumTitle;

  /// Welcome title
  ///
  /// In en, this message translates to:
  /// **'Welcome to TicketScan'**
  String get welcomeTitle;

  /// Welcome subtitle
  ///
  /// In en, this message translates to:
  /// **'Scan your tickets, track your warranties'**
  String get welcomeSubtitle;

  /// Scan ticket action
  ///
  /// In en, this message translates to:
  /// **'Scan a ticket'**
  String get scanTicketAction;

  /// Choose image action
  ///
  /// In en, this message translates to:
  /// **'Choose an image'**
  String get chooseImageAction;

  /// Security section title
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityTitle;

  /// Security description
  ///
  /// In en, this message translates to:
  /// **'Your data is encrypted and stored securely.'**
  String get securityDescription;

  /// Premium description
  ///
  /// In en, this message translates to:
  /// **'Access all features without limits.'**
  String get premiumDescription;

  /// Onboarding slide 1 title
  ///
  /// In en, this message translates to:
  /// **'Scan your tickets'**
  String get onboardingTitle1;

  /// Onboarding slide 1 description
  ///
  /// In en, this message translates to:
  /// **'Take a photo of a receipt, AI automatically extracts store, date, products and prices.'**
  String get onboardingDesc1;

  /// Onboarding slide 2 title
  ///
  /// In en, this message translates to:
  /// **'Track your warranties'**
  String get onboardingTitle2;

  /// Onboarding slide 2 description
  ///
  /// In en, this message translates to:
  /// **'Warranties for High-Tech, appliances, tools, furniture detected and tracked automatically.'**
  String get onboardingDesc2;

  /// Onboarding slide 3 title
  ///
  /// In en, this message translates to:
  /// **'Everything in one place'**
  String get onboardingTitle3;

  /// Onboarding slide 3 description
  ///
  /// In en, this message translates to:
  /// **'Tickets organized, accessible anytime, with warranty expiry reminders.'**
  String get onboardingDesc3;

  /// Onboarding slide 4 title (freemium)
  ///
  /// In en, this message translates to:
  /// **'Free up to 3 tickets, Premium to go further'**
  String get onboardingTitle4;

  /// Onboarding slide 4 description (freemium)
  ///
  /// In en, this message translates to:
  /// **'Enjoy the app free for 3 tickets. Upgrade to Premium for unlimited access.'**
  String get onboardingDesc4;

  /// Onboarding skip button
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// Onboarding next button
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// Onboarding get started button
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingGetStarted;

  /// Short tickets label
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get ticketsShort;

  /// Subscription section
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// Alerts page title
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alertsTitle;

  /// No alerts title
  ///
  /// In en, this message translates to:
  /// **'No alerts'**
  String get noAlertsTitle;

  /// No alerts description
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any warranty alerts at the moment.'**
  String get noAlertsDescription;

  /// Warranty until label
  ///
  /// In en, this message translates to:
  /// **'Warranty until'**
  String get warrantyUntil;

  /// Upcoming alerts
  ///
  /// In en, this message translates to:
  /// **'Upcoming alerts'**
  String get alertsUpcoming;

  /// Upcoming label
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// Products under warranty
  ///
  /// In en, this message translates to:
  /// **'Products under warranty'**
  String get productsUnderWarranty;

  /// Under warranty label
  ///
  /// In en, this message translates to:
  /// **'Under warranty'**
  String get underWarranty;

  /// Tickets label
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get ticketsLabel;

  /// Unlimited label
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// Premium access label
  ///
  /// In en, this message translates to:
  /// **'Premium Access'**
  String get premiumAccess;

  /// Tickets remaining label
  ///
  /// In en, this message translates to:
  /// **'Tickets remaining'**
  String get ticketsRemaining;

  /// See all link
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// Update required title
  ///
  /// In en, this message translates to:
  /// **'Update Required'**
  String get updateRequiredTitle;

  /// Update required message
  ///
  /// In en, this message translates to:
  /// **'A new version of the app is available. Please update to continue.'**
  String get updateRequiredMessage;

  /// Update button
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateButton;

  /// Maintenance title
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenanceTitle;

  /// Maintenance message
  ///
  /// In en, this message translates to:
  /// **'The app is under maintenance. Please try again later.'**
  String get maintenanceMessage;

  /// Scan error title
  ///
  /// In en, this message translates to:
  /// **'Scan Error'**
  String get scanErrorTitle;

  /// Total label
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// Price label
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// Product name label
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get productName;

  /// Alerts tab
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alerts;

  /// Account tab
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// Menu tooltip
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
