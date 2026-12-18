import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_catalog/common/locale/locale_cubit.dart';
import 'package:my_catalog/common/navigation/app_router.dart';
import 'package:my_catalog/common/network/dio_client.dart';
import 'package:my_catalog/common/settings/settings_storage.dart';
import 'package:my_catalog/common/theme/app_theme.dart';
import 'package:my_catalog/common/theme/theme_cubit.dart';
import 'package:my_catalog/features/taxon/data/api/taxon_api.dart';
import 'package:my_catalog/features/taxon/data/data_sources/local_taxon_data_source.dart';
import 'package:my_catalog/features/taxon/data/data_sources/network_taxon_data_source.dart';
import 'package:my_catalog/features/taxon/data/favorites_repository.dart';
import 'package:my_catalog/features/taxon/data/taxon_repository.dart';
import 'package:my_catalog/features/taxon/domain/i_favorites_repository.dart';
import 'package:my_catalog/features/taxon/domain/i_taxon_repository.dart';
import 'package:my_catalog/features/taxon/presentation/cubit/favorites/favorites_cubit.dart';
import 'package:my_catalog/features/taxon/presentation/cubit/list/taxon_list_cubit.dart';
import 'package:my_catalog/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatelessWidget {
  const App({super.key, required this.settings});

  final SettingsStorage settings;

  @override
  Widget build(BuildContext context) {
    final local = LocalTaxonDataSource(SharedPreferencesAsync());
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ITaxonRepository>(
          create: (_) => TaxonRepository(
            NetworkTaxonDataSource(TaxonApi(DioClient.create())),
            local,
          ),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (_) => FavoritesRepository(local),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                TaxonListCubit(context.read<ITaxonRepository>())..load(),
          ),
          BlocProvider(
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>())..load(),
          ),
          BlocProvider(create: (_) => ThemeCubit(settings)),
          BlocProvider(
            create: (_) => LocaleCubit(
              AppLocalizations.supportedLocales.toList(),
              settings,
              system: PlatformDispatcher.instance.locale,
            ),
          ),
        ],
        child: BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) => BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) => MaterialApp.router(
              routerConfig: AppRouter.router,
              onGenerateTitle: (context) =>
                  AppLocalizations.of(context).appTitle,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            ),
          ),
        ),
      ),
    );
  }
}
