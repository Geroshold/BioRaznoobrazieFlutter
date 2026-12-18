import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_catalog/common/settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._supported, this._settings, {required Locale system})
    : super(_resolveInitial(_supported, _settings.locale ?? system));

  final List<Locale> _supported;
  final SettingsStorage _settings;

  static Locale _resolveInitial(List<Locale> supported, Locale candidate) =>
      supported.firstWhere(
        (locale) => locale.languageCode == candidate.languageCode,
        orElse: () => supported.first,
      );

  void toggle() {
    final index = _supported.indexWhere(
      (locale) => locale.languageCode == state.languageCode,
    );
    final next = _supported[(index + 1) % _supported.length];
    emit(next);
    _settings.setLocale(next);
  }
}
