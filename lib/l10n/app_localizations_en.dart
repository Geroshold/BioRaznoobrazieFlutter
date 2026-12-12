// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Species Catalog';

  @override
  String get actionToggleTheme => 'Toggle theme';

  @override
  String taxonNumber(Object number) {
    return 'No. $number';
  }

  @override
  String get actionBack => 'Back';

  @override
  String get actionToggleLanguage => 'Switch language';

  @override
  String get rankKingdom => 'Kingdom';

  @override
  String get rankPhylum => 'Phylum';

  @override
  String get rankClass => 'Class';

  @override
  String get rankOrder => 'Order';

  @override
  String get rankFamily => 'Family';

  @override
  String get rankGenus => 'Genus';

  @override
  String get rankSpecies => 'Species';

  @override
  String get rankUnknown => 'Unknown';

  @override
  String get sectionDescription => 'Description';

  @override
  String get sectionChildren => 'Children';

  @override
  String get detailNotFound => 'This taxon was not found';

  @override
  String get pageNotFound => 'Page was not found';

  @override
  String get detailCanonicalName => 'Canonical name';

  @override
  String get detailDescendants => 'Descendants';

  @override
  String get childrenEmpty => 'No child taxons';

  @override
  String get searchHint => 'Search by name';

  @override
  String get actionClearSearch => 'Clear search';

  @override
  String get searchEmpty => 'Nothing found';

  @override
  String get errorNoConnection =>
      'No connection to the server. Check your internet';

  @override
  String get errorTimeout => 'The server is taking too long to respond';

  @override
  String get errorNotFound => 'This record does not exist';

  @override
  String errorServer(Object code) {
    return 'Server error ($code)';
  }

  @override
  String get errorBadResponse => 'The server sent an unexpected response';

  @override
  String get actionRetry => 'Retry';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get actionOpenFavorites => 'Favorites';

  @override
  String get actionAddFavorite => 'Add to favorites';

  @override
  String get actionRemoveFavorite => 'Remove from favorites';

  @override
  String get favoritesEmpty =>
      'No favorites yet. Tap the star on a record page';

  @override
  String get cacheBanner => 'No connection. Showing saved data';

  @override
  String get selectRecordHint => 'Select a record in the list';

  @override
  String get actionExportFavorites => 'Export favorites';

  @override
  String exportSavedTo(String path) {
    return 'File saved: $path';
  }

  @override
  String get exportDownloaded => 'File handed to the browser, check Downloads';

  @override
  String get exportNotSupported =>
      'File export is not available on this platform';

  @override
  String exportFailed(String reason) {
    return 'Could not save the file: $reason';
  }
}
