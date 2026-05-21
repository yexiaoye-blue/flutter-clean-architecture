import 'package:core/core.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';

extension FailureX on Failure {

  /// Get app localizations by Failure type.
  String localized(AppLocalizations l10n) => switch (this) {
    NetworkFailure() => l10n.counterAppBarTitle,
    _ => l10n.counterAppBarTitle,
  };
}
