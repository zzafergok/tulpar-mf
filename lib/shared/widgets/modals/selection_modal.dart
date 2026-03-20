import 'dart:ui' show clampDouble;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:google_fonts/google_fonts.dart';

/// Seçim satırlarında kullanılacak ortak option modeli.
class SelectionOption<T> {
  const SelectionOption({required this.label, required this.value, this.icon});

  final String label;
  final T value;
  final IconData? icon;
}

enum BottomSheetColorToken {
  sheetBackground,
  itemDefaultBackground,
  itemDefaultBorder,
  itemSelectedBackground,
  itemSelectedBorder,
  iconContainerDefault,
  iconColorDefault,
  iconContainerSelected,
  iconColorSelected,
  textDefault,
  textSelected,
  checkmark,
  dragHandle,
  title,
  closeButtonBackground,
  closeButtonIcon,
  scrim,
}

/// Bottom sheet giriş animasyonunda kullanılan özel spring eğrisi.
class _BottomSheetSpringCurve extends Curve {
  const _BottomSheetSpringCurve();

  static final SpringSimulation _simulation = SpringSimulation(
    const SpringDescription(mass: 1, stiffness: 380, damping: 29.24),
    0,
    1,
    0,
  );

  @override
  double transformInternal(double t) {
    return clampDouble(_simulation.x(t * 0.28), 0, 1);
  }
}

/// Bottom sheet için özel route. Dış alana tıklanınca dismiss işlemini burada yönetiyoruz.
class _ThemeAwareBottomSheetRoute<T> extends PopupRoute<T> {
  _ThemeAwareBottomSheetRoute({
    required this.builder,
    required this.barrierTint,
  });

  final WidgetBuilder builder;
  final Color barrierTint;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 280);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 220);

  @override
  bool get barrierDismissible => false;

  @override
  Color get barrierColor => barrierTint;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return builder(context);
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: const _BottomSheetSpringCurve(),
      reverseCurve: Curves.easeIn,
    );

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(context).maybePop(),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(curvedAnimation),
            child: child,
          ),
        ),
      ],
    );
  }
}

/// Tema farkındalığı olan, kompakt ve tekrar kullanılabilir seçim bottom sheet'i.
class ThemeAwareBottomSheet<T> extends StatelessWidget {
  const ThemeAwareBottomSheet({
    required this.title,
    required this.options,
    required this.currentSelection,
    required this.onSelected,
    super.key,
  });

  final String title;
  final List<SelectionOption<T>> options;
  final T currentSelection;
  final ValueChanged<T> onSelected;

  /// Light tema için bottom sheet'e özel renk haritası.
  static const Map<BottomSheetColorToken, Color> lightTokens = {
    BottomSheetColorToken.sheetBackground: Color(0xFFFFFFFF),
    BottomSheetColorToken.itemDefaultBackground: Color(0xFFF5F4F2),
    BottomSheetColorToken.itemDefaultBorder: Color(0x00000000),
    BottomSheetColorToken.itemSelectedBackground: Color(0xFFEEECFB),
    BottomSheetColorToken.itemSelectedBorder: Color(0xFF7C6FEE),
    BottomSheetColorToken.iconContainerDefault: Color(0xFFEBEBEB),
    BottomSheetColorToken.iconColorDefault: Color(0xFF6B6A80),
    BottomSheetColorToken.iconContainerSelected: Color(0xFFDDD9F8),
    BottomSheetColorToken.iconColorSelected: Color(0xFF5B52D4),
    BottomSheetColorToken.textDefault: Color(0xFF3D3C52),
    BottomSheetColorToken.textSelected: Color(0xFF1A1A2E),
    BottomSheetColorToken.checkmark: Color(0xFF7C6FEE),
    BottomSheetColorToken.dragHandle: Color(0xFFD0CFC8),
    BottomSheetColorToken.title: Color(0xFF1A1A2E),
    BottomSheetColorToken.closeButtonBackground: Color(0xFFF0EEE9),
    BottomSheetColorToken.closeButtonIcon: Color(0xFF6B6A80),
    BottomSheetColorToken.scrim: Color(0x59000000),
  };

  /// Dark tema için tamamen ayrı ve daha yumuşak bir renk haritası.
  static const Map<BottomSheetColorToken, Color> darkTokens = {
    BottomSheetColorToken.sheetBackground: Color(0xFF1C1B26),
    BottomSheetColorToken.itemDefaultBackground: Color(0xFF252435),
    BottomSheetColorToken.itemDefaultBorder: Color(0x0FFFFFFF),
    BottomSheetColorToken.itemSelectedBackground: Color(0xFF302D52),
    BottomSheetColorToken.itemSelectedBorder: Color(0x8C7C6FEE),
    BottomSheetColorToken.iconContainerDefault: Color(0xFF2E2D3E),
    BottomSheetColorToken.iconColorDefault: Color(0xFF7A7990),
    BottomSheetColorToken.iconContainerSelected: Color(0xFF3D3960),
    BottomSheetColorToken.iconColorSelected: Color(0xFFA89EF0),
    BottomSheetColorToken.textDefault: Color(0xFF8F8EA8),
    BottomSheetColorToken.textSelected: Color(0xFFE8E7F5),
    BottomSheetColorToken.checkmark: Color(0xFFA89EF0),
    BottomSheetColorToken.dragHandle: Color(0x26FFFFFF),
    BottomSheetColorToken.title: Color(0xFFE8E7F5),
    BottomSheetColorToken.closeButtonBackground: Color(0xFF2A2938),
    BottomSheetColorToken.closeButtonIcon: Color(0xFF8F8EA8),
    BottomSheetColorToken.scrim: Color(0xA6000000),
  };

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
  }) {
    return _showRoute<T>(
      context,
      title: title,
      options: options,
      currentSelection: currentSelection,
    );
  }

  /// Mevcut custom bottom sheet route'unu generik icerikler icin de aciyoruz.
  /// Boylece sistem `showModalBottomSheet` yerine ayni overlay katmanini
  /// kullanip alt navigation bar'in da scrim altinda kalmasini garanti ediyoruz.
  static Future<T?> showCustom<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool useRootNavigator = false,
    Color? barrierTint,
    Brightness? brightnessOverride,
    bool showHeader = true,
    String? title,
    EdgeInsetsGeometry? contentPadding,
    double maxHeightFactor = 0.6,
  }) {
    final inheritedTheme = Theme.of(context);
    final effectiveBrightness = brightnessOverride ?? inheritedTheme.brightness;
    final tokens = _tokensFor(effectiveBrightness);
    final themedData = inheritedTheme.copyWith(brightness: effectiveBrightness);

    return Navigator.of(context, rootNavigator: useRootNavigator).push<T>(
      _ThemeAwareBottomSheetRoute<T>(
        barrierTint: barrierTint ?? tokens[BottomSheetColorToken.scrim]!,
        builder: (routeContext) {
          return Theme(
            data: themedData,
            child: _ThemeAwareBottomSheetShell(
              title: title,
              showHeader: showHeader,
              contentPadding: contentPadding,
              maxHeightFactor: maxHeightFactor,
              child: builder(routeContext),
            ),
          );
        },
      ),
    );
  }

  static Future<T?> _showRoute<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
    Brightness? brightnessOverride,
  }) {
    final inheritedTheme = Theme.of(context);
    final effectiveBrightness = brightnessOverride ?? inheritedTheme.brightness;
    final tokens = _tokensFor(effectiveBrightness);

    return showCustom<T>(
      context,
      builder: (routeContext) {
        return ThemeAwareBottomSheet<T>(
          title: title,
          options: options,
          currentSelection: currentSelection,
          onSelected: (value) => Navigator.of(routeContext).pop(value),
        );
      },
      barrierTint: _tokenFor(tokens, BottomSheetColorToken.scrim),
      brightnessOverride: effectiveBrightness,
      title: title,
    );
  }

  static Map<BottomSheetColorToken, Color> _tokensFor(Brightness brightness) {
    return brightness == Brightness.dark ? darkTokens : lightTokens;
  }

  static Color _tokenFor(
    Map<BottomSheetColorToken, Color> tokens,
    BottomSheetColorToken key,
  ) {
    return tokens[key]!;
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final tokens = _tokensFor(brightness);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < options.length; index++) ...[
          _ThemeAwareBottomSheetOption<T>(
            option: options[index],
            isSelected: options[index].value == currentSelection,
            tokens: tokens,
            onTap: () => onSelected(options[index].value),
          ),
          if (index != options.length - 1) const SizedBox(height: 6),
        ],
      ],
    );
  }
}

class _ThemeAwareBottomSheetShell extends StatelessWidget {
  const _ThemeAwareBottomSheetShell({
    required this.child,
    this.title,
    this.showHeader = true,
    this.contentPadding,
    this.maxHeightFactor = 0.6,
  });

  final Widget child;
  final String? title;
  final bool showHeader;
  final EdgeInsetsGeometry? contentPadding;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final tokens = ThemeAwareBottomSheet._tokensFor(brightness);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Material(
      key: const Key('theme-aware-bottom-sheet-shell'),
      color: ThemeAwareBottomSheet._tokenFor(
        tokens,
        BottomSheetColorToken.sheetBackground,
      ),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        child: SafeArea(
          top: false,
          bottom: false,
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 32,
                          height: 4,
                          decoration: BoxDecoration(
                            color: ThemeAwareBottomSheet._tokenFor(
                              tokens,
                              BottomSheetColorToken.dragHandle,
                            ),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ),
                      if (showHeader) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                title ?? '',
                                style: GoogleFonts.inter(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  color: ThemeAwareBottomSheet._tokenFor(
                                    tokens,
                                    BottomSheetColorToken.title,
                                  ),
                                  height: 1.2,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              width: 32,
                              height: 32,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: ThemeAwareBottomSheet._tokenFor(
                                    tokens,
                                    BottomSheetColorToken.closeButtonBackground,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  splashRadius: 16,
                                  onPressed: () =>
                                      Navigator.of(context).maybePop(),
                                  icon: Icon(
                                    Icons.close,
                                    size: 18,
                                    color: ThemeAwareBottomSheet._tokenFor(
                                      tokens,
                                      BottomSheetColorToken.closeButtonIcon,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.sizeOf(context).height *
                        maxHeightFactor,
                  ),
                  child: Padding(
                    padding: contentPadding ??
                        EdgeInsets.fromLTRB(
                          20,
                          showHeader ? 10 : 16,
                          20,
                          16,
                        ),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Seçim satırını tüm token geçişleriyle birlikte çizen yardımcı widget.
class _ThemeAwareBottomSheetOption<T> extends StatelessWidget {
  const _ThemeAwareBottomSheetOption({
    required this.option,
    required this.isSelected,
    required this.tokens,
    required this.onTap,
  });

  final SelectionOption<T> option;
  final bool isSelected;
  final Map<BottomSheetColorToken, Color> tokens;
  final VoidCallback onTap;

  Color _token(BottomSheetColorToken key) => tokens[key]!;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(14);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeOut,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: InkWell(
        key: ValueKey<String>('${option.label}-$isSelected'),
        onTap: onTap,
        borderRadius: borderRadius,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          height: 52,
          padding: const EdgeInsets.only(left: 12, right: 16),
          decoration: BoxDecoration(
            color: isSelected
                ? _token(BottomSheetColorToken.itemSelectedBackground)
                : _token(BottomSheetColorToken.itemDefaultBackground),
            borderRadius: borderRadius,
            border: Border.all(
              color: isSelected
                  ? _token(BottomSheetColorToken.itemSelectedBorder)
                  : _token(BottomSheetColorToken.itemDefaultBorder),
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              // İkon kapsülü.
              if (option.icon != null) ...[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? _token(BottomSheetColorToken.iconContainerSelected)
                        : _token(BottomSheetColorToken.iconContainerDefault),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    option.icon,
                    size: 18,
                    color: isSelected
                        ? _token(BottomSheetColorToken.iconColorSelected)
                        : _token(BottomSheetColorToken.iconColorDefault),
                  ),
                ),
                const SizedBox(width: 12),
              ],

              // Option etiketi.
              Expanded(
                child: Text(
                  option.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? _token(BottomSheetColorToken.textSelected)
                        : _token(BottomSheetColorToken.textDefault),
                    height: 1.2,
                  ),
                ),
              ),

              // Seçili durumda trailing check işareti.
              SizedBox(
                width: 16,
                height: 16,
                child: isSelected
                    ? Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: _token(BottomSheetColorToken.checkmark),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Light preview için örnek helper.
Future<ThemeMode?> showLightThemePreview(BuildContext context) {
  return ThemeAwareBottomSheet._showRoute<ThemeMode>(
    context,
    title: 'Tema ve Görünüm',
    options: const [
      SelectionOption(
        label: 'Açık',
        value: ThemeMode.light,
        icon: Icons.light_mode_outlined,
      ),
      SelectionOption(
        label: 'Koyu',
        value: ThemeMode.dark,
        icon: Icons.dark_mode_outlined,
      ),
    ],
    currentSelection: ThemeMode.light,
    brightnessOverride: Brightness.light,
  );
}

/// Dark preview için örnek helper.
Future<ThemeMode?> showDarkThemePreview(BuildContext context) {
  return ThemeAwareBottomSheet._showRoute<ThemeMode>(
    context,
    title: 'Tema ve Görünüm',
    options: const [
      SelectionOption(
        label: 'Açık',
        value: ThemeMode.light,
        icon: Icons.light_mode_outlined,
      ),
      SelectionOption(
        label: 'Koyu',
        value: ThemeMode.dark,
        icon: Icons.dark_mode_outlined,
      ),
    ],
    currentSelection: ThemeMode.dark,
    brightnessOverride: Brightness.dark,
  );
}
