import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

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
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'QR Master'**
  String get appTitle;

  /// No description provided for @welcomeUser.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcomeUser;

  /// No description provided for @manageYourQr.
  ///
  /// In en, this message translates to:
  /// **'Manage your QR codes easily'**
  String get manageYourQr;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @scanned.
  ///
  /// In en, this message translates to:
  /// **'Scanned'**
  String get scanned;

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// No description provided for @myCodes.
  ///
  /// In en, this message translates to:
  /// **'My Codes'**
  String get myCodes;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get russian;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @noRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'Your recent scans and created QR codes will appear here.'**
  String get noRecentActivity;

  /// No description provided for @qrDetails.
  ///
  /// In en, this message translates to:
  /// **'QR Details'**
  String get qrDetails;

  /// No description provided for @scanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get scanQr;

  /// No description provided for @quickScan.
  ///
  /// In en, this message translates to:
  /// **'Quick scan'**
  String get quickScan;

  /// No description provided for @createQr.
  ///
  /// In en, this message translates to:
  /// **'Create QR'**
  String get createQr;

  /// No description provided for @generateNew.
  ///
  /// In en, this message translates to:
  /// **'Generate new'**
  String get generateNew;

  /// No description provided for @myQrCodes.
  ///
  /// In en, this message translates to:
  /// **'My QR Codes'**
  String get myQrCodes;

  /// No description provided for @savedCodes.
  ///
  /// In en, this message translates to:
  /// **'Saved codes'**
  String get savedCodes;

  /// No description provided for @recentScans.
  ///
  /// In en, this message translates to:
  /// **'Recent scans'**
  String get recentScans;

  /// No description provided for @deleteAllHistory.
  ///
  /// In en, this message translates to:
  /// **'Delete all history?'**
  String get deleteAllHistory;

  /// No description provided for @deleteAllHistoryMessage.
  ///
  /// In en, this message translates to:
  /// **'This will remove every saved history record.'**
  String get deleteAllHistoryMessage;

  /// No description provided for @deleteRecord.
  ///
  /// In en, this message translates to:
  /// **'Delete this record?'**
  String get deleteRecord;

  /// No description provided for @deleteRecordMessage.
  ///
  /// In en, this message translates to:
  /// **'This will remove \"{title}\" from history.'**
  String deleteRecordMessage(String title);

  /// No description provided for @deleteAllRecords.
  ///
  /// In en, this message translates to:
  /// **'Delete all records'**
  String get deleteAllRecords;

  /// No description provided for @thisHistoryRecord.
  ///
  /// In en, this message translates to:
  /// **'this history record'**
  String get thisHistoryRecord;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @createQrCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Create QR Code'**
  String get createQrCodeTitle;

  /// No description provided for @contentType.
  ///
  /// In en, this message translates to:
  /// **'Content Type'**
  String get contentType;

  /// No description provided for @urlLabel.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get urlLabel;

  /// No description provided for @textLabel.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get textLabel;

  /// No description provided for @contactLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactLabel;

  /// No description provided for @wifiLabel.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wifiLabel;

  /// No description provided for @designOptions.
  ///
  /// In en, this message translates to:
  /// **'Design Options'**
  String get designOptions;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @addLogo.
  ///
  /// In en, this message translates to:
  /// **'+ Add Logo'**
  String get addLogo;

  /// No description provided for @proFeature.
  ///
  /// In en, this message translates to:
  /// **'Pro Feature'**
  String get proFeature;

  /// No description provided for @generating.
  ///
  /// In en, this message translates to:
  /// **'Generating...'**
  String get generating;

  /// No description provided for @generateQrCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Generate QR Code'**
  String get generateQrCodeButton;

  /// No description provided for @errorEnterUrl.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid URL'**
  String get errorEnterUrl;

  /// No description provided for @errorEnterText.
  ///
  /// In en, this message translates to:
  /// **'Please enter some text'**
  String get errorEnterText;

  /// No description provided for @errorEnterContact.
  ///
  /// In en, this message translates to:
  /// **'Please enter at least one contact detail'**
  String get errorEnterContact;

  /// No description provided for @errorEnterWifi.
  ///
  /// In en, this message translates to:
  /// **'Please enter the network name (SSID)'**
  String get errorEnterWifi;

  /// No description provided for @qrCodeReady.
  ///
  /// In en, this message translates to:
  /// **'The QR code is ready'**
  String get qrCodeReady;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @scanQrCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQrCodeTitle;

  /// No description provided for @alignQrCode.
  ///
  /// In en, this message translates to:
  /// **'Align QR code within frame'**
  String get alignQrCode;

  /// No description provided for @keepSteady.
  ///
  /// In en, this message translates to:
  /// **'Keep your device steady'**
  String get keepSteady;

  /// No description provided for @scannerPaused.
  ///
  /// In en, this message translates to:
  /// **'Scanner paused until this tab is active'**
  String get scannerPaused;

  /// No description provided for @flash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get flash;

  /// No description provided for @switchCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get switchCamera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @noHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get noHistoryYet;

  /// No description provided for @noHistoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved scan results will appear here.'**
  String get noHistoryMessage;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @scanResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Result'**
  String get scanResultTitle;

  /// No description provided for @passwordCopied.
  ///
  /// In en, this message translates to:
  /// **'Password copied to clipboard'**
  String get passwordCopied;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @onboarding1Heading.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get onboarding1Heading;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Scan, Create & Manage\\nQR Codes Easily'**
  String get onboarding1Title;

  /// No description provided for @onboarding2Heading.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Codes'**
  String get onboarding2Heading;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Quickly Scan Any QR Code'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Description.
  ///
  /// In en, this message translates to:
  /// **'Align QR codes in frame and get instant\\nresults'**
  String get onboarding2Description;

  /// No description provided for @onboarding3Heading.
  ///
  /// In en, this message translates to:
  /// **'Create QR Codes'**
  String get onboarding3Heading;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Generate QR Codes Instantly'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Description.
  ///
  /// In en, this message translates to:
  /// **'Enter URL, text, or contact info and get\\nyour custom QR'**
  String get onboarding3Description;

  /// No description provided for @onboarding4Heading.
  ///
  /// In en, this message translates to:
  /// **'Manage & Share'**
  String get onboarding4Heading;

  /// No description provided for @onboarding4Title.
  ///
  /// In en, this message translates to:
  /// **'Save, Share, and Track All\\nYour QR Codes'**
  String get onboarding4Title;

  /// No description provided for @onboarding4Description.
  ///
  /// In en, this message translates to:
  /// **'Access My QR Codes and History anytime'**
  String get onboarding4Description;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @scanSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Scan Successful'**
  String get scanSuccessful;

  /// No description provided for @qrDecodedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'QR code decoded successfully'**
  String get qrDecodedSuccessfully;

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open Link'**
  String get openLink;

  /// No description provided for @connectToWifi.
  ///
  /// In en, this message translates to:
  /// **'Connect to WiFi'**
  String get connectToWifi;

  /// No description provided for @addToContacts.
  ///
  /// In en, this message translates to:
  /// **'Add to Contacts'**
  String get addToContacts;

  /// No description provided for @openContent.
  ///
  /// In en, this message translates to:
  /// **'Open Content'**
  String get openContent;

  /// No description provided for @connectManually.
  ///
  /// In en, this message translates to:
  /// **'Connect Manually'**
  String get connectManually;

  /// No description provided for @wifiSecurityMessage.
  ///
  /// In en, this message translates to:
  /// **'Due to system security, we couldn\'t connect automatically. Please follow these steps:'**
  String get wifiSecurityMessage;

  /// No description provided for @wifiStep1.
  ///
  /// In en, this message translates to:
  /// **'Go to your device WiFi settings.'**
  String get wifiStep1;

  /// No description provided for @wifiStep2.
  ///
  /// In en, this message translates to:
  /// **'Select \"{name}\" from the list.'**
  String wifiStep2(String name);

  /// No description provided for @wifiStep3.
  ///
  /// In en, this message translates to:
  /// **'Paste the password when prompted.'**
  String get wifiStep3;

  /// No description provided for @wifiPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'WiFi Password'**
  String get wifiPasswordLabel;

  /// No description provided for @noPassword.
  ///
  /// In en, this message translates to:
  /// **'No Password'**
  String get noPassword;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @fullContent.
  ///
  /// In en, this message translates to:
  /// **'Full Content'**
  String get fullContent;

  /// No description provided for @scannedAt.
  ///
  /// In en, this message translates to:
  /// **'Scanned'**
  String get scannedAt;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @websiteUrl.
  ///
  /// In en, this message translates to:
  /// **'Website URL'**
  String get websiteUrl;

  /// No description provided for @wifiNetwork.
  ///
  /// In en, this message translates to:
  /// **'WiFi Network'**
  String get wifiNetwork;

  /// No description provided for @contactInfo.
  ///
  /// In en, this message translates to:
  /// **'Contact Info'**
  String get contactInfo;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @smsMessage.
  ///
  /// In en, this message translates to:
  /// **'SMS Message'**
  String get smsMessage;

  /// No description provided for @plainText.
  ///
  /// In en, this message translates to:
  /// **'Plain Text'**
  String get plainText;

  /// No description provided for @qrContent.
  ///
  /// In en, this message translates to:
  /// **'QR Content'**
  String get qrContent;

  /// No description provided for @unknownNetwork.
  ///
  /// In en, this message translates to:
  /// **'Unknown Network'**
  String get unknownNetwork;

  /// No description provided for @noNameLabel.
  ///
  /// In en, this message translates to:
  /// **'No Name'**
  String get noNameLabel;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @qrContentPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Full result screen implementation coming soon!'**
  String get qrContentPlaceholder;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get searchHint;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ready;

  /// No description provided for @textHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your message'**
  String get textHint;

  /// No description provided for @contactNameHint.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get contactNameHint;

  /// No description provided for @contactPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get contactPhoneHint;

  /// No description provided for @contactEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get contactEmailHint;

  /// No description provided for @wifiNameHint.
  ///
  /// In en, this message translates to:
  /// **'Network name'**
  String get wifiNameHint;

  /// No description provided for @wifiPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get wifiPasswordHint;

  /// No description provided for @deleteConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this record?'**
  String get deleteConfirmationTitle;

  /// No description provided for @wifiSecurityDefault.
  ///
  /// In en, this message translates to:
  /// **'Uses WPA/WPA2 by default. Open networks can be added later as an advanced option.'**
  String get wifiSecurityDefault;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute ago} other{{count} minutes ago}}'**
  String minutesAgo(num count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String hoursAgo(num count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(num count);

  /// No description provided for @genericQrCode.
  ///
  /// In en, this message translates to:
  /// **'QR Code'**
  String get genericQrCode;

  /// No description provided for @appSlogan.
  ///
  /// In en, this message translates to:
  /// **'Scan • Create • Manage'**
  String get appSlogan;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening...'**
  String get opening;

  /// No description provided for @noMatchingResults.
  ///
  /// In en, this message translates to:
  /// **'No matching QR codes'**
  String get noMatchingResults;

  /// No description provided for @noCreatedQrYet.
  ///
  /// In en, this message translates to:
  /// **'No created QR codes yet'**
  String get noCreatedQrYet;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try a different name or content type.'**
  String get tryDifferentSearch;

  /// No description provided for @generatedQrAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Generated QR codes you save will appear here.'**
  String get generatedQrAppearHere;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(Object version);

  /// No description provided for @vCard.
  ///
  /// In en, this message translates to:
  /// **'vCard'**
  String get vCard;

  /// No description provided for @purchasesRestored.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored successfully!'**
  String get purchasesRestored;

  /// No description provided for @noActiveSubscription.
  ///
  /// In en, this message translates to:
  /// **'No active subscription found.'**
  String get noActiveSubscription;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @unlockFullQrTools.
  ///
  /// In en, this message translates to:
  /// **'Unlock Full QR Tools'**
  String get unlockFullQrTools;

  /// No description provided for @unlockFeaturesDescription.
  ///
  /// In en, this message translates to:
  /// **'Unlimited scans, custom QR creation, and full history access.'**
  String get unlockFeaturesDescription;

  /// No description provided for @unlimitedScans.
  ///
  /// In en, this message translates to:
  /// **'Unlimited QR Scans'**
  String get unlimitedScans;

  /// No description provided for @unlimitedScansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan as many QR codes as you want'**
  String get unlimitedScansSubtitle;

  /// No description provided for @createAllQrTypes.
  ///
  /// In en, this message translates to:
  /// **'Create All QR Types'**
  String get createAllQrTypes;

  /// No description provided for @createAllQrTypesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'URL, Text, Contact, WiFi, and more'**
  String get createAllQrTypesSubtitle;

  /// No description provided for @noAds.
  ///
  /// In en, this message translates to:
  /// **'No Ads'**
  String get noAds;

  /// No description provided for @noAdsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clean, distraction-free experience'**
  String get noAdsSubtitle;

  /// No description provided for @cloudBackup.
  ///
  /// In en, this message translates to:
  /// **'Cloud Backup'**
  String get cloudBackup;

  /// No description provided for @cloudBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sync across all your devices'**
  String get cloudBackupSubtitle;

  /// No description provided for @advancedAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Advanced Analytics'**
  String get advancedAnalytics;

  /// No description provided for @advancedAnalyticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track scans and usage patterns'**
  String get advancedAnalyticsSubtitle;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @autoRenewableCancelAnytime.
  ///
  /// In en, this message translates to:
  /// **'Auto-renewable. Cancel anytime.'**
  String get autoRenewableCancelAnytime;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @weekScale.
  ///
  /// In en, this message translates to:
  /// **'week'**
  String get weekScale;

  /// No description provided for @monthScale.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get monthScale;

  /// No description provided for @threeDayTrial.
  ///
  /// In en, this message translates to:
  /// **'3-day free trial'**
  String get threeDayTrial;

  /// No description provided for @cancelAnytime.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime'**
  String get cancelAnytime;

  /// No description provided for @mostPopular.
  ///
  /// In en, this message translates to:
  /// **'MOST POPULAR'**
  String get mostPopular;

  /// No description provided for @editQrCode.
  ///
  /// In en, this message translates to:
  /// **'Edit QR Code'**
  String get editQrCode;

  /// No description provided for @updateQrCode.
  ///
  /// In en, this message translates to:
  /// **'Update QR Code'**
  String get updateQrCode;

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get updating;

  /// No description provided for @qrUpdated.
  ///
  /// In en, this message translates to:
  /// **'QR code updated'**
  String get qrUpdated;

  /// No description provided for @almostReady.
  ///
  /// In en, this message translates to:
  /// **'Almost ready'**
  String get almostReady;

  /// No description provided for @finishingThingsUp.
  ///
  /// In en, this message translates to:
  /// **'Finishing things up...'**
  String get finishingThingsUp;

  /// No description provided for @clearPrefs.
  ///
  /// In en, this message translates to:
  /// **'Clear prefs'**
  String get clearPrefs;

  /// No description provided for @apphudLogout.
  ///
  /// In en, this message translates to:
  /// **'AppHud logout'**
  String get apphudLogout;

  /// No description provided for @sharedPreferencesCleared.
  ///
  /// In en, this message translates to:
  /// **'SharedPreferences cleared'**
  String get sharedPreferencesCleared;

  /// No description provided for @apphudLoggedOut.
  ///
  /// In en, this message translates to:
  /// **'AppHud logged out'**
  String get apphudLoggedOut;

  /// No description provided for @errorLoadPlans.
  ///
  /// In en, this message translates to:
  /// **'Unable to load subscription plans. Please check your internet connection and try again.'**
  String get errorLoadPlans;

  /// No description provided for @errorPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed. Please try again.'**
  String get errorPurchaseFailed;

  /// No description provided for @errorRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed. Please try again.'**
  String get errorRestoreFailed;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get errorUnknown;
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
