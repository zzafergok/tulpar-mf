import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';

/// Demo içerikleri hata verse bile explorer ekranını ayakta tutar.
///
/// Widget build/render sırasında fırlayan hataları yalıtıp kullanıcıya kısa
/// bir hata yüzeyi gösterir. Böylece explorer tümüyle çökmez.
class ExplorerErrorBoundary extends StatelessWidget {
  const ExplorerErrorBoundary({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    try {
      return child;
    } catch (error) {
      return AppAlert(
        variant: AppAlertVariant.error,
        title: 'Render Hatası',
        message: error.toString(),
      );
    }
  }
}
