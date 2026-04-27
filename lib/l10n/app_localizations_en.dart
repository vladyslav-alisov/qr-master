// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'QR Master';

  @override
  String get welcomeUser => 'Welcome!';

  @override
  String get manageYourQr => 'Manage your QR codes easily';

  @override
  String get scan => 'Scan';

  @override
  String get create => 'Create';

  @override
  String get all => 'All';

  @override
  String get scanned => 'Scanned';

  @override
  String get created => 'Created';

  @override
  String get myCodes => 'My Codes';

  @override
  String get history => 'History';

  @override
  String get english => 'English';

  @override
  String get russian => 'Russian';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get noRecentActivity =>
      'Your recent scans and created QR codes will appear here.';

  @override
  String get qrDetails => 'QR Details';

  @override
  String get scanQr => 'Scan QR';

  @override
  String get quickScan => 'Quick scan';

  @override
  String get createQr => 'Create QR';

  @override
  String get generateNew => 'Generate new';

  @override
  String get myQrCodes => 'My QR Codes';

  @override
  String get savedCodes => 'Saved codes';

  @override
  String get recentScans => 'Recent scans';

  @override
  String get deleteAllHistory => 'Delete all history?';

  @override
  String get deleteAllHistoryMessage =>
      'This will remove every saved history record.';

  @override
  String get deleteRecord => 'Delete this record?';

  @override
  String deleteRecordMessage(String title) {
    return 'This will remove \"$title\" from history.';
  }

  @override
  String get deleteAllRecords => 'Delete all records';

  @override
  String get thisHistoryRecord => 'this history record';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get createQrCodeTitle => 'Create QR Code';

  @override
  String get contentType => 'Content Type';

  @override
  String get urlLabel => 'URL';

  @override
  String get textLabel => 'Text';

  @override
  String get contactLabel => 'Contact';

  @override
  String get wifiLabel => 'Wi-Fi';

  @override
  String get designOptions => 'Design Options';

  @override
  String get color => 'Color';

  @override
  String get addLogo => '+ Add Logo';

  @override
  String get proFeature => 'Pro Feature';

  @override
  String get generating => 'Generating...';

  @override
  String get generateQrCodeButton => 'Generate QR Code';

  @override
  String get errorEnterUrl => 'Please enter a valid URL';

  @override
  String get errorEnterText => 'Please enter some text';

  @override
  String get errorEnterContact => 'Please enter at least one contact detail';

  @override
  String get errorEnterWifi => 'Please enter the network name (SSID)';

  @override
  String get qrCodeReady => 'The QR code is ready';

  @override
  String get share => 'Share';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String get saving => 'Saving...';

  @override
  String get scanQrCodeTitle => 'Scan QR Code';

  @override
  String get alignQrCode => 'Align QR code within frame';

  @override
  String get keepSteady => 'Keep your device steady';

  @override
  String get scannerPaused => 'Scanner paused until this tab is active';

  @override
  String get flash => 'Flash';

  @override
  String get switchCamera => 'Switch';

  @override
  String get gallery => 'Gallery';

  @override
  String get noHistoryYet => 'No history yet';

  @override
  String get noHistoryMessage => 'Saved scan results will appear here.';

  @override
  String get skip => 'Skip';

  @override
  String get scanResultTitle => 'Scan Result';

  @override
  String get passwordCopied => 'Password copied to clipboard';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get onboarding1Heading => 'Welcome';

  @override
  String get onboarding1Title => 'Scan, Create & Manage\\nQR Codes Easily';

  @override
  String get onboarding2Heading => 'Scan QR Codes';

  @override
  String get onboarding2Title => 'Quickly Scan Any QR Code';

  @override
  String get onboarding2Description =>
      'Align QR codes in frame and get instant\\nresults';

  @override
  String get onboarding3Heading => 'Create QR Codes';

  @override
  String get onboarding3Title => 'Generate QR Codes Instantly';

  @override
  String get onboarding3Description =>
      'Enter URL, text, or contact info and get\\nyour custom QR';

  @override
  String get onboarding4Heading => 'Manage & Share';

  @override
  String get onboarding4Title => 'Save, Share, and Track All\\nYour QR Codes';

  @override
  String get onboarding4Description => 'Access My QR Codes and History anytime';

  @override
  String get getStarted => 'Get Started';

  @override
  String get next => 'Next';

  @override
  String get scanSuccessful => 'Scan Successful';

  @override
  String get qrDecodedSuccessfully => 'QR code decoded successfully';

  @override
  String get openLink => 'Open Link';

  @override
  String get connectToWifi => 'Connect to WiFi';

  @override
  String get addToContacts => 'Add to Contacts';

  @override
  String get openContent => 'Open Content';

  @override
  String get connectManually => 'Connect Manually';

  @override
  String get wifiSecurityMessage =>
      'Due to system security, we couldn\'t connect automatically. Please follow these steps:';

  @override
  String get wifiStep1 => 'Go to your device WiFi settings.';

  @override
  String wifiStep2(String name) {
    return 'Select \"$name\" from the list.';
  }

  @override
  String get wifiStep3 => 'Paste the password when prompted.';

  @override
  String get wifiPasswordLabel => 'WiFi Password';

  @override
  String get noPassword => 'No Password';

  @override
  String get gotIt => 'Got it';

  @override
  String get fullContent => 'Full Content';

  @override
  String get scannedAt => 'Scanned';

  @override
  String get justNow => 'Just now';

  @override
  String get typeLabel => 'Type';

  @override
  String get websiteUrl => 'Website URL';

  @override
  String get wifiNetwork => 'WiFi Network';

  @override
  String get contactInfo => 'Contact Info';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get smsMessage => 'SMS Message';

  @override
  String get plainText => 'Plain Text';

  @override
  String get qrContent => 'QR Content';

  @override
  String get unknownNetwork => 'Unknown Network';

  @override
  String get noNameLabel => 'No Name';

  @override
  String get copy => 'Copy';

  @override
  String get qrContentPlaceholder =>
      'Full result screen implementation coming soon!';

  @override
  String get home => 'Home';

  @override
  String get searchHint => 'Search by name';

  @override
  String get edit => 'Edit';

  @override
  String get ready => 'Ready';

  @override
  String get textHint => 'Enter your message';

  @override
  String get contactNameHint => 'Full name';

  @override
  String get contactPhoneHint => 'Phone number';

  @override
  String get contactEmailHint => 'Email address';

  @override
  String get wifiNameHint => 'Network name';

  @override
  String get wifiPasswordHint => 'Password';

  @override
  String get deleteConfirmationTitle => 'Delete this record?';

  @override
  String get wifiSecurityDefault =>
      'Uses WPA/WPA2 by default. Open networks can be added later as an advanced option.';

  @override
  String minutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get genericQrCode => 'QR Code';

  @override
  String get appSlogan => 'Scan • Create • Manage';

  @override
  String get loading => 'Loading...';

  @override
  String get opening => 'Opening...';

  @override
  String get noMatchingResults => 'No matching QR codes';

  @override
  String get noCreatedQrYet => 'No created QR codes yet';

  @override
  String get tryDifferentSearch => 'Try a different name or content type.';

  @override
  String get generatedQrAppearHere =>
      'Generated QR codes you save will appear here.';

  @override
  String version(Object version) {
    return 'Version $version';
  }

  @override
  String get vCard => 'vCard';

  @override
  String get purchasesRestored => 'Purchases restored successfully!';

  @override
  String get noActiveSubscription => 'No active subscription found.';

  @override
  String get restore => 'Restore';

  @override
  String get unlockFullQrTools => 'Unlock Full QR Tools';

  @override
  String get unlockFeaturesDescription =>
      'Unlimited scans, custom QR creation, and full history access.';

  @override
  String get unlimitedScans => 'Unlimited QR Scans';

  @override
  String get unlimitedScansSubtitle => 'Scan as many QR codes as you want';

  @override
  String get createAllQrTypes => 'Create All QR Types';

  @override
  String get createAllQrTypesSubtitle => 'URL, Text, Contact, WiFi, and more';

  @override
  String get noAds => 'No Ads';

  @override
  String get noAdsSubtitle => 'Clean, distraction-free experience';

  @override
  String get cloudBackup => 'Cloud Backup';

  @override
  String get cloudBackupSubtitle => 'Sync across all your devices';

  @override
  String get advancedAnalytics => 'Advanced Analytics';

  @override
  String get advancedAnalyticsSubtitle => 'Track scans and usage patterns';

  @override
  String get tryAgain => 'Try again';

  @override
  String get continueButton => 'Continue';

  @override
  String get autoRenewableCancelAnytime => 'Auto-renewable. Cancel anytime.';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get weekScale => 'week';

  @override
  String get monthScale => 'month';

  @override
  String get threeDayTrial => '3-day free trial';

  @override
  String get cancelAnytime => 'Cancel anytime';

  @override
  String get mostPopular => 'MOST POPULAR';

  @override
  String get editQrCode => 'Edit QR Code';

  @override
  String get updateQrCode => 'Update QR Code';

  @override
  String get updating => 'Updating...';

  @override
  String get qrUpdated => 'QR code updated';

  @override
  String get almostReady => 'Almost ready';

  @override
  String get finishingThingsUp => 'Finishing things up...';

  @override
  String get clearPrefs => 'Clear prefs';

  @override
  String get apphudLogout => 'AppHud logout';

  @override
  String get sharedPreferencesCleared => 'SharedPreferences cleared';

  @override
  String get apphudLoggedOut => 'AppHud logged out';

  @override
  String get errorLoadPlans =>
      'Unable to load subscription plans. Please check your internet connection and try again.';

  @override
  String get errorPurchaseFailed => 'Purchase failed. Please try again.';

  @override
  String get errorRestoreFailed => 'Restore failed. Please try again.';

  @override
  String get errorUnknown => 'An unexpected error occurred. Please try again.';
}
