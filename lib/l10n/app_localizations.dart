import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp App'**
  String get appTitle;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @agreeAndContinue.
  ///
  /// In en, this message translates to:
  /// **'AGREE AND CONTINUE'**
  String get agreeAndContinue;

  /// No description provided for @welcomeToWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Welcome to WhatsApp'**
  String get welcomeToWhatsApp;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @termsOfServices.
  ///
  /// In en, this message translates to:
  /// **'Terms of Services.'**
  String get termsOfServices;

  /// No description provided for @readOur.
  ///
  /// In en, this message translates to:
  /// **'Read our'**
  String get readOur;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy.'**
  String get privacyPolicy;

  /// No description provided for @tapAgreeContinue.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Agree and continue\" to accept the Terms of Services.'**
  String get tapAgreeContinue;

  /// No description provided for @statusHomePage.
  ///
  /// In en, this message translates to:
  /// **'Status Home Page'**
  String get statusHomePage;

  /// No description provided for @whatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsApp;

  /// No description provided for @chats.
  ///
  /// In en, this message translates to:
  /// **'CHATS'**
  String get chats;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'STATUS'**
  String get status;

  /// No description provided for @calls.
  ///
  /// In en, this message translates to:
  /// **'CALLS'**
  String get calls;

  /// No description provided for @callHomePage.
  ///
  /// In en, this message translates to:
  /// **'Call Home Page'**
  String get callHomePage;

  /// No description provided for @usingWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Hey there! I\'m using WhatsApp'**
  String get usingWhatsApp;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'INVITE'**
  String get invite;

  /// No description provided for @selectContact.
  ///
  /// In en, this message translates to:
  /// **'Select contact'**
  String get selectContact;

  /// No description provided for @counting.
  ///
  /// In en, this message translates to:
  /// **'counting...'**
  String get counting;

  /// No description provided for @newGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get newGroup;

  /// No description provided for @newContact.
  ///
  /// In en, this message translates to:
  /// **'New contact'**
  String get newContact;

  /// No description provided for @encryptedChatMessage.
  ///
  /// In en, this message translates to:
  /// **'Messages and calls are end-to-end encrypted. No one outside of this chat, not even WhatsApp, can read or listen to them. Tap to learn more.'**
  String get encryptedChatMessage;

  /// No description provided for @lastSeen.
  ///
  /// In en, this message translates to:
  /// **'last seen'**
  String get lastSeen;

  /// No description provided for @ago.
  ///
  /// In en, this message translates to:
  /// **'ago'**
  String get ago;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @date17February.
  ///
  /// In en, this message translates to:
  /// **'17th February'**
  String get date17February;

  /// No description provided for @muteNotification.
  ///
  /// In en, this message translates to:
  /// **'Mute notification'**
  String get muteNotification;

  /// No description provided for @customNotification.
  ///
  /// In en, this message translates to:
  /// **'Custom notification'**
  String get customNotification;

  /// No description provided for @mediaVisibility.
  ///
  /// In en, this message translates to:
  /// **'Media visibility'**
  String get mediaVisibility;

  /// No description provided for @encryptedVerifyMessage.
  ///
  /// In en, this message translates to:
  /// **'Messages and calls are end-to-end encrypted, Tap to verify.'**
  String get encryptedVerifyMessage;

  /// No description provided for @disappearingMessages.
  ///
  /// In en, this message translates to:
  /// **'Disappearing messages'**
  String get disappearingMessages;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @createGroupWith.
  ///
  /// In en, this message translates to:
  /// **'Create group with'**
  String get createGroupWith;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'profile'**
  String get profile;

  /// No description provided for @savingUserInfo.
  ///
  /// In en, this message translates to:
  /// **'Saving user info ...'**
  String get savingUserInfo;

  /// No description provided for @verifyingCode.
  ///
  /// In en, this message translates to:
  /// **'Verifiying code ...'**
  String get verifyingCode;

  /// No description provided for @sendingVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Sending a verification code to'**
  String get sendingVerificationCode;

  /// No description provided for @verifyYourNumber.
  ///
  /// In en, this message translates to:
  /// **'Verify your number'**
  String get verifyYourNumber;

  /// No description provided for @registerAttemptMessage.
  ///
  /// In en, this message translates to:
  /// **'You\'ve tried to register before requesting an SMS or Call with your code.'**
  String get registerAttemptMessage;

  /// No description provided for @wrongNumber.
  ///
  /// In en, this message translates to:
  /// **'Wrong number?'**
  String get wrongNumber;

  /// No description provided for @enter6DigitCode.
  ///
  /// In en, this message translates to:
  /// **'Enter 6-digit code'**
  String get enter6DigitCode;

  /// No description provided for @resendSms.
  ///
  /// In en, this message translates to:
  /// **'Resend SMS'**
  String get resendSms;

  /// No description provided for @callMe.
  ///
  /// In en, this message translates to:
  /// **'Call Me'**
  String get callMe;

  /// No description provided for @pleaseProvideUsername.
  ///
  /// In en, this message translates to:
  /// **'Please provide a username'**
  String get pleaseProvideUsername;

  /// No description provided for @usernameLengthError.
  ///
  /// In en, this message translates to:
  /// **'A username length should be between 3-20'**
  String get usernameLengthError;

  /// No description provided for @profilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get profilePhoto;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @profileInfo.
  ///
  /// In en, this message translates to:
  /// **'Profile info'**
  String get profileInfo;

  /// No description provided for @provideNameAndPhoto.
  ///
  /// In en, this message translates to:
  /// **'Please provide your name and an optional profile photo'**
  String get provideNameAndPhoto;

  /// No description provided for @typeYourNameHere.
  ///
  /// In en, this message translates to:
  /// **'Type your name here'**
  String get typeYourNameHere;

  /// No description provided for @pleaseEnterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get pleaseEnterPhoneNumber;

  /// No description provided for @phoneTooShort.
  ///
  /// In en, this message translates to:
  /// **'The phone number you entered is too short for the country:'**
  String get phoneTooShort;

  /// No description provided for @phoneTooLong.
  ///
  /// In en, this message translates to:
  /// **'The phone number you entered is too long for the country:'**
  String get phoneTooLong;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhoneNumber;

  /// No description provided for @verifyNumberInfo.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp will need to verify your number.'**
  String get verifyNumberInfo;

  /// No description provided for @whatIsMyNumber.
  ///
  /// In en, this message translates to:
  /// **'What\'s my number?'**
  String get whatIsMyNumber;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'phone number'**
  String get phoneNumber;

  /// No description provided for @carrierCharges.
  ///
  /// In en, this message translates to:
  /// **'Carrier charges may apply'**
  String get carrierCharges;

  /// No description provided for @noChatsFound.
  ///
  /// In en, this message translates to:
  /// **'No chats found'**
  String get noChatsFound;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @contactsOnWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Contacts on WhatsApp'**
  String get contactsOnWhatsApp;

  /// No description provided for @searchCountryByCodeOrName.
  ///
  /// In en, this message translates to:
  /// **'Search country by code or name'**
  String get searchCountryByCodeOrName;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'hi': return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
