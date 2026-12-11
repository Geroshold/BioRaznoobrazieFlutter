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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
  /// In ru, this message translates to:
  /// **'Каталог видов'**
  String get appTitle;

  /// No description provided for @actionToggleTheme.
  ///
  /// In ru, this message translates to:
  /// **'Переключить тему'**
  String get actionToggleTheme;

  /// No description provided for @taxonNumber.
  ///
  /// In ru, this message translates to:
  /// **'No. {number}'**
  String taxonNumber(Object number);

  /// No description provided for @actionBack.
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get actionBack;

  /// No description provided for @actionToggleLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Переключить язык'**
  String get actionToggleLanguage;

  /// No description provided for @rankKingdom.
  ///
  /// In ru, this message translates to:
  /// **'Царство'**
  String get rankKingdom;

  /// No description provided for @rankPhylum.
  ///
  /// In ru, this message translates to:
  /// **'Тип'**
  String get rankPhylum;

  /// No description provided for @rankClass.
  ///
  /// In ru, this message translates to:
  /// **'Класс'**
  String get rankClass;

  /// No description provided for @rankOrder.
  ///
  /// In ru, this message translates to:
  /// **'Отряд'**
  String get rankOrder;

  /// No description provided for @rankFamily.
  ///
  /// In ru, this message translates to:
  /// **'Семейство'**
  String get rankFamily;

  /// No description provided for @rankGenus.
  ///
  /// In ru, this message translates to:
  /// **'Род'**
  String get rankGenus;

  /// No description provided for @rankSpecies.
  ///
  /// In ru, this message translates to:
  /// **'Вид'**
  String get rankSpecies;

  /// No description provided for @rankUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Неизвестный'**
  String get rankUnknown;

  /// No description provided for @sectionDescription.
  ///
  /// In ru, this message translates to:
  /// **'Описание'**
  String get sectionDescription;

  /// No description provided for @sectionChildren.
  ///
  /// In ru, this message translates to:
  /// **'Дочерние таксоны'**
  String get sectionChildren;

  /// No description provided for @detailNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Таксон не был найден'**
  String get detailNotFound;

  /// No description provided for @pageNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Страница не найдена'**
  String get pageNotFound;

  /// No description provided for @detailCanonicalName.
  ///
  /// In ru, this message translates to:
  /// **'Каноническое название'**
  String get detailCanonicalName;

  /// No description provided for @detailDescendants.
  ///
  /// In ru, this message translates to:
  /// **'Количество потомков'**
  String get detailDescendants;

  /// No description provided for @childrenEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Дочерних таксонов нет'**
  String get childrenEmpty;

  /// No description provided for @searchHint.
  ///
  /// In ru, this message translates to:
  /// **'Поиск по имени'**
  String get searchHint;

  /// No description provided for @actionClearSearch.
  ///
  /// In ru, this message translates to:
  /// **'Очистить поиск'**
  String get actionClearSearch;

  /// No description provided for @searchEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get searchEmpty;

  /// No description provided for @errorNoConnection.
  ///
  /// In ru, this message translates to:
  /// **'Нет связи с сервером. Проверьте интернет'**
  String get errorNoConnection;

  /// No description provided for @errorTimeout.
  ///
  /// In ru, this message translates to:
  /// **'Сервер долго не отвечает'**
  String get errorTimeout;

  /// No description provided for @errorNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Такой записи нет'**
  String get errorNotFound;

  /// No description provided for @errorServer.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка сервера ({code})'**
  String errorServer(Object code);

  /// No description provided for @errorBadResponse.
  ///
  /// In ru, this message translates to:
  /// **'Сервер прислал непонятный ответ'**
  String get errorBadResponse;

  /// No description provided for @actionRetry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get actionRetry;

  /// No description provided for @notSpecified.
  ///
  /// In ru, this message translates to:
  /// **'Не указано'**
  String get notSpecified;

  /// No description provided for @actionOpenFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Избранное'**
  String get actionOpenFavorites;

  /// No description provided for @actionAddFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Добавить в избранное'**
  String get actionAddFavorite;

  /// No description provided for @actionRemoveFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Убрать из избранного'**
  String get actionRemoveFavorite;

  /// No description provided for @favoritesEmpty.
  ///
  /// In ru, this message translates to:
  /// **'В избранном пока пусто. Нажмите звезду на странице записи'**
  String get favoritesEmpty;

  /// No description provided for @cacheBanner.
  ///
  /// In ru, this message translates to:
  /// **'Нет связи с сервером. Показаны сохранённые данные'**
  String get cacheBanner;

  /// No description provided for @selectRecordHint.
  ///
  /// In ru, this message translates to:
  /// **'Выберите запись в списке'**
  String get selectRecordHint;

  /// No description provided for @actionExportFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Экспортировать избранное'**
  String get actionExportFavorites;

  /// No description provided for @exportSavedTo.
  ///
  /// In ru, this message translates to:
  /// **'Файл сохранён: {path}'**
  String exportSavedTo(String path);

  /// No description provided for @exportDownloaded.
  ///
  /// In ru, this message translates to:
  /// **'Файл отдан браузеру, он в загрузках'**
  String get exportDownloaded;

  /// No description provided for @exportNotSupported.
  ///
  /// In ru, this message translates to:
  /// **'На этой платформе экспорт файла недоступен'**
  String get exportNotSupported;

  /// No description provided for @exportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить файл: {reason}'**
  String exportFailed(String reason);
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
