# Биоразнообразие — каталог видов (Flutter)

Каталог таксонов на данных [GBIF API](https://api.gbif.org/v1/species/search): поиск, пагинация, деталь таксона с переходом на дочерние таксоны, светлая и тёмная тема, русский и английский интерфейс, локальное хранилище настроек и кэша, избранное, адаптивная раскладка и экспорт избранного в CSV.

## Запуск

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter run -d edge --web-port 8080
flutter run -d windows
```

`--web-port 8080` обязателен для браузера: без него порт при каждом запуске новый, а у нового адреса своё пустое хранилище (`localStorage`).

Второй таргет:
- Windows: `flutter run -d windows`
- Android (при необходимости): проверьте `flutter devices` и запустите `flutter run -d <device_id>`

## Проверка ARB

```bash
dart run tool/check_arb.dart
```

## Устройство

- `lib/main.dart` — инициализация `SettingsStorage` до `runApp`, чтобы тема и язык применялись с первого кадра
- `lib/common/settings` — `SettingsStorage` на `SharedPreferencesWithCache` для темы и языка
- `lib/common/layout` — порог ширины `840` (`Breakpoints`) и двухколоночный каркас (`AdaptiveShell`)
- `lib/common/platform` — условный экспорт файла (`file_export_web.dart` / `file_export_io.dart`) и `ExportResult`
- `lib/common/navigation` — маршруты `go_router` внутри `ShellRoute`
- `lib/features/taxon/data` — сетевой и локальный (`SharedPreferencesAsync`) датасорсы, `StoredTaxonDto`, мапперы, `TaxonRepository` и `FavoritesRepository`
- `lib/features/taxon/domain` — модели (`TaxonModel`, `TaxonPageModel`, `TaxonRank`) и интерфейсы репозиториев
- `lib/features/taxon/presentation` — Cubit (`TaxonListCubit`, `TaxonDetailCubit`, `FavoritesCubit`), экраны и виджеты

State manager — `flutter_bloc` (Cubit с методами и `emit` состояний).
