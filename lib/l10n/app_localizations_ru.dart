// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'QR Master';

  @override
  String get welcomeUser => 'Добро пожаловать!';

  @override
  String get manageYourQr => 'Управляйте своими QR-кодами легко';

  @override
  String get scan => 'Сканировать';

  @override
  String get create => 'Создать';

  @override
  String get all => 'Все';

  @override
  String get scanned => 'Сканированные';

  @override
  String get created => 'Созданные';

  @override
  String get myCodes => 'Мои коды';

  @override
  String get history => 'История';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get recentActivity => 'Недавняя активность';

  @override
  String get noRecentActivity =>
      'Здесь появятся ваши недавние сканы и созданные QR-коды.';

  @override
  String get qrDetails => 'Детали QR';

  @override
  String get scanQr => 'Сканировать';

  @override
  String get quickScan => 'Быстро';

  @override
  String get createQr => 'Создать QR';

  @override
  String get generateNew => 'Создать новый';

  @override
  String get myQrCodes => 'Мои QR коды';

  @override
  String get savedCodes => 'Сохраненные';

  @override
  String get recentScans => 'Недавние сканы';

  @override
  String get deleteAllHistory => 'Удалить всю историю?';

  @override
  String get deleteAllHistoryMessage =>
      'Это удалит все сохраненные записи истории.';

  @override
  String get deleteRecord => 'Удалить запись?';

  @override
  String deleteRecordMessage(String title) {
    return 'Это удалит \"$title\" из истории.';
  }

  @override
  String get deleteAllRecords => 'Удалить все записи';

  @override
  String get thisHistoryRecord => 'эту запись';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get createQrCodeTitle => 'Создать QR-код';

  @override
  String get contentType => 'Тип контента';

  @override
  String get urlLabel => 'URL';

  @override
  String get textLabel => 'Текст';

  @override
  String get contactLabel => 'Контакт';

  @override
  String get wifiLabel => 'Wi-Fi';

  @override
  String get designOptions => 'Опции дизайна';

  @override
  String get color => 'Цвет';

  @override
  String get addLogo => '+ Добавить лого';

  @override
  String get proFeature => 'Pro функция';

  @override
  String get generating => 'Создание...';

  @override
  String get generateQrCodeButton => 'Создать QR-код';

  @override
  String get errorEnterUrl => 'Введите корректный URL';

  @override
  String get errorEnterText => 'Введите какой-нибудь текст';

  @override
  String get errorEnterContact => 'Введите хотя бы одну деталь контакта';

  @override
  String get errorEnterWifi => 'Введите название сети (SSID)';

  @override
  String get qrCodeReady => 'QR-код готов';

  @override
  String get share => 'Поделиться';

  @override
  String get save => 'Сохранить';

  @override
  String get saved => 'Сохранено';

  @override
  String get saving => 'Сохранение...';

  @override
  String get scanQrCodeTitle => 'Сканировать QR-код';

  @override
  String get alignQrCode => 'Выровняйте QR-код в рамке';

  @override
  String get keepSteady => 'Держите устройство неподвижно';

  @override
  String get scannerPaused => 'Сканер приостановлен';

  @override
  String get flash => 'Вспышка';

  @override
  String get switchCamera => 'Переключить';

  @override
  String get gallery => 'Галерея';

  @override
  String get noHistoryYet => 'Истории пока нет';

  @override
  String get noHistoryMessage =>
      'Здесь появятся результаты ваших сканирований.';

  @override
  String get skip => 'Пропустить';

  @override
  String get scanResultTitle => 'Результат сканирования';

  @override
  String get passwordCopied => 'Пароль скопирован в буфер обмена';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get onboarding1Heading => 'Добро пожаловать';

  @override
  String get onboarding1Title =>
      'Сканируйте, создавайте и управляйте\\nQR-кодами легко';

  @override
  String get onboarding2Heading => 'Сканируйте QR-коды';

  @override
  String get onboarding2Title => 'Быстро сканируйте любой QR-код';

  @override
  String get onboarding2Description =>
      'Совместите QR-код с рамкой и получите\\nмгновенный результат';

  @override
  String get onboarding3Heading => 'Создавайте QR-коды';

  @override
  String get onboarding3Title => 'Мгновенно создавайте QR-коды';

  @override
  String get onboarding3Description =>
      'Вводите URL, текст или контактные данные\\nдля создания кастомного QR';

  @override
  String get onboarding4Heading => 'Управляйте и делитесь';

  @override
  String get onboarding4Title =>
      'Сохраняйте, делитесь и отслеживайте\\nваши QR-коды';

  @override
  String get onboarding4Description =>
      'Доступ к Моим кодам и Истории в любое время';

  @override
  String get getStarted => 'Начать';

  @override
  String get next => 'Далее';

  @override
  String get scanSuccessful => 'Сканирование успешно';

  @override
  String get qrDecodedSuccessfully => 'QR-код успешно декодирован';

  @override
  String get openLink => 'Открыть ссылку';

  @override
  String get connectToWifi => 'Подключиться к WiFi';

  @override
  String get addToContacts => 'Добавить в контакты';

  @override
  String get openContent => 'Открыть контент';

  @override
  String get connectManually => 'Подключиться вручную';

  @override
  String get wifiSecurityMessage =>
      'Из-за настроек безопасности мы не смогли подключиться автоматически. Пожалуйста, следуйте этим шагам:';

  @override
  String get wifiStep1 => 'Перейдите в настройки WiFi вашего устройства.';

  @override
  String wifiStep2(String name) {
    return 'Выберите \"$name\" из списка.';
  }

  @override
  String get wifiStep3 => 'Вставьте пароль при появлении запроса.';

  @override
  String get wifiPasswordLabel => 'Пароль WiFi';

  @override
  String get noPassword => 'Без пароля';

  @override
  String get gotIt => 'Понятно';

  @override
  String get fullContent => 'Полный контент';

  @override
  String get scannedAt => 'Сканировано';

  @override
  String get justNow => 'Только что';

  @override
  String get typeLabel => 'Тип';

  @override
  String get websiteUrl => 'Ссылка на сайт';

  @override
  String get wifiNetwork => 'Сеть WiFi';

  @override
  String get contactInfo => 'Контакт';

  @override
  String get emailAddress => 'Эл. почта';

  @override
  String get phoneNumber => 'Номер телефона';

  @override
  String get smsMessage => 'SMS сообщение';

  @override
  String get plainText => 'Обычный текст';

  @override
  String get qrContent => 'Контент QR';

  @override
  String get unknownNetwork => 'Неизвестная сеть';

  @override
  String get noNameLabel => 'Без имени';

  @override
  String get copy => 'Копировать';

  @override
  String get qrContentPlaceholder =>
      'Полная реализация экрана результата скоро появится!';

  @override
  String get home => 'Главная';

  @override
  String get searchHint => 'Поиск по имени';

  @override
  String get edit => 'Изм.';

  @override
  String get ready => 'Готово';

  @override
  String get textHint => 'Введите ваше сообщение';

  @override
  String get contactNameHint => 'Полное имя';

  @override
  String get contactPhoneHint => 'Номер телефона';

  @override
  String get contactEmailHint => 'Эл. почта';

  @override
  String get wifiNameHint => 'Название сети';

  @override
  String get wifiPasswordHint => 'Пароль';

  @override
  String get deleteConfirmationTitle => 'Удалить эту запись?';

  @override
  String get wifiSecurityDefault =>
      'По умолчанию используется WPA/WPA2. Открытые сети можно будет добавить позже.';

  @override
  String minutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минут назад',
      many: '$count минут назад',
      few: '$count минуты назад',
      one: '$count минуту назад',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часов назад',
      many: '$count часов назад',
      few: '$count часа назад',
      one: '$count час назад',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней назад',
      many: '$count дней назад',
      few: '$count дня назад',
      one: '$count день назад',
    );
    return '$_temp0';
  }

  @override
  String get genericQrCode => 'QR-код';

  @override
  String get appSlogan => 'Сканируй • Создавай • Управляй';

  @override
  String get loading => 'Загрузка...';

  @override
  String get opening => 'Открытие...';

  @override
  String get noMatchingResults => 'Совпадений не найдено';

  @override
  String get noCreatedQrYet => 'Созданных QR-кодов пока нет';

  @override
  String get tryDifferentSearch => 'Попробуйте другое имя или тип содержимого.';

  @override
  String get generatedQrAppearHere => 'Сохраненные QR-коды появятся здесь.';

  @override
  String version(Object version) {
    return 'Версия $version';
  }

  @override
  String get vCard => 'vCard';

  @override
  String get purchasesRestored => 'Покупки успешно восстановлены!';

  @override
  String get noActiveSubscription => 'Активных подписок не найдено.';

  @override
  String get restore => 'Восстановить';

  @override
  String get unlockFullQrTools => 'Открой все возможности QR';

  @override
  String get unlockFeaturesDescription =>
      'Безлимитное сканирование, создание любых QR и доступ ко всей истории.';

  @override
  String get unlimitedScans => 'Безлимитное сканирование';

  @override
  String get unlimitedScansSubtitle =>
      'Сканируйте столько QR-кодов, сколько захотите';

  @override
  String get createAllQrTypes => 'Любые типы QR';

  @override
  String get createAllQrTypesSubtitle =>
      'URL, Текст, Контакт, WiFi и многое другое';

  @override
  String get noAds => 'Без рекламы';

  @override
  String get noAdsSubtitle => 'Чистый интерфейс без отвлекающих факторов';

  @override
  String get cloudBackup => 'Облачное копирование';

  @override
  String get cloudBackupSubtitle => 'Синхронизация на всех устройствах';

  @override
  String get advancedAnalytics => 'Продвинутая аналитика';

  @override
  String get advancedAnalyticsSubtitle =>
      'Отслеживайте сканирования и статистику';

  @override
  String get tryAgain => 'Попробовать снова';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get autoRenewableCancelAnytime =>
      'Автопродление. Отмена в любое время.';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get weekScale => 'нед';

  @override
  String get monthScale => 'мес';

  @override
  String get threeDayTrial => '3-дневный пробный период';

  @override
  String get cancelAnytime => 'Отмена в любое время';

  @override
  String get mostPopular => 'ПОПУЛЯРНО';

  @override
  String get editQrCode => 'Редактировать QR-код';

  @override
  String get updateQrCode => 'Обновить QR-код';

  @override
  String get updating => 'Обновление...';

  @override
  String get qrUpdated => 'QR-код обновлён';

  @override
  String get almostReady => 'Почти готово';

  @override
  String get finishingThingsUp => 'Завершаем подготовку...';

  @override
  String get clearPrefs => 'Очистить настройки';

  @override
  String get apphudLogout => 'Выйти из AppHud';

  @override
  String get sharedPreferencesCleared => 'SharedPreferences очищены';

  @override
  String get apphudLoggedOut => 'Выход из AppHud выполнен';

  @override
  String get errorLoadPlans =>
      'Не удалось загрузить подписки. Пожалуйста, проверьте интернет-соединение и попробуйте снова.';

  @override
  String get errorPurchaseFailed =>
      'Ошибка при покупке. Пожалуйста, попробуйте еще раз.';

  @override
  String get errorRestoreFailed =>
      'Ошибка при восстановлении покупок. Пожалуйста, попробуйте еще раз.';

  @override
  String get errorUnknown =>
      'Произошла непредвиденная ошибка. Пожалуйста, попробуйте еще раз.';
}
