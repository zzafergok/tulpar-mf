import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

// MEVCUT ÇALIŞAN MODAL ANALİZİ:
// 1. Çalışan theme selector, `lib/features/home/presentation/screens/settings_screen.dart`
//    içinden açılıyor; asıl modal mekanizması `lib/core/widgets/compound/app_bottom_sheet.dart`
//    dosyasındaki `_AppBottomSheetRoute` ve `_AppBottomSheetShell` üzerinden tanımlıydı.
// 2. Flutter mekanizması olarak `Navigator.of(context, rootNavigator: true).push()`
//    ile açılan custom `PopupRoute` kullanılıyor.
// 3. Bottom nav bar'ı kapatabilmesinin teknik sebebi, sheet'in `Scaffold` içine
//    gömülmemesi ve root navigator overlay katmanına route olarak push edilmesi.
//    Böylece scrim ve sheet, shell scaffold'un tamamını bottom nav dahil kaplıyor.
// 4. Eski animasyon `SlideTransition` + custom spring curve ile çalışıyordu;
//    giriş 280ms, çıkış 220ms idi. Bu servis aynı route mekanizmasını koruyup
//    istenen yeni süre ve curve değerlerini merkezileştiriyor.
// 5. Scrim, route'un tam ekran transition stack'i içinde uygulanıyordu; tüm
//    ekranı saran gesture katmanı ve fade animasyonlu karartma birlikte
//    çalışarak sheet dışına tıklamada dismiss davranışı sağlıyordu.

/// Bottom sheet açılışlarını tek route mekanizması altında merkezileştirir.
///
/// Uygulamadaki tüm sheet benzeri overlay'ler bu servis üzerinden açılır.
/// Böylece nav bar kapsama, animasyon ve dismiss davranışı her çağrı noktasında
/// aynı kalır.
class BottomSheetService {
  BottomSheetService._();

  /// Uygulama genelinde tek instance kullanılır.
  static final BottomSheetService instance = BottomSheetService._();

  final List<Route<dynamic>> _openRoutes = <Route<dynamic>>[];

  /// Temel modal açma metodudur.
  Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isDismissible = true,
    double initialHeightFraction = 0.5,
    double maxHeightFraction = 0.92,
  }) async {
    final theme = Theme.of(context);
    final route = _BottomSheetRoute<T>(
      isDismissible: isDismissible,
      brightness: theme.brightness,
      builder: builder,
      initialHeightFraction: initialHeightFraction,
      maxHeightFraction: maxHeightFraction,
    );

    _openRoutes.add(route);
    try {
      return await Navigator.of(context, rootNavigator: true).push<T>(route);
    } finally {
      _openRoutes.remove(route);
    }
  }

  /// Sabit yükseklikli modal açar.
  Future<T?> showFixed<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isDismissible = true,
  }) {
    return show<T>(
      context: context,
      builder: builder,
      isDismissible: isDismissible,
      maxHeightFraction: 0.5,
    );
  }

  /// Açık tüm bottom sheet route'larını kapatır.
  void closeAll() {
    final routes = List<Route<dynamic>>.from(_openRoutes);
    for (final route in routes) {
      final navigator = route.navigator;
      if (navigator == null) continue;
      navigator.removeRoute(route);
    }
    _openRoutes.clear();
  }
}

class _BottomSheetRoute<T> extends PopupRoute<T> {
  _BottomSheetRoute({
    required this.builder,
    required this.isDismissible,
    required this.brightness,
    required this.initialHeightFraction,
    required this.maxHeightFraction,
  });

  final WidgetBuilder builder;
  final bool isDismissible;
  final Brightness brightness;
  final double initialHeightFraction;
  final double maxHeightFraction;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 320);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 260);

  @override
  bool get barrierDismissible => false;

  @override
  Color get barrierColor => Colors.transparent;

  @override
  String? get barrierLabel => 'Bottom sheet dismiss';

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
    final scrimAnimation = CurvedAnimation(
      parent: animation,
      curve: const Interval(0, 0.875, curve: Curves.easeOut),
      reverseCurve: Curves.easeInCubic,
    );
    final sheetAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final scrimColor = Colors.black.withValues(
      alpha: brightness == Brightness.dark ? 0.60 : 0.45,
    );

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: isDismissible ? () => navigator?.maybePop() : null,
            child: FadeTransition(
              opacity: scrimAnimation,
              child: ColoredBox(color: scrimColor),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(sheetAnimation),
            child: _BottomSheetGestureViewport(
              isDismissible: isDismissible,
              initialHeightFraction: initialHeightFraction,
              maxHeightFraction: maxHeightFraction,
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}

class _BottomSheetGestureViewport extends StatefulWidget {
  const _BottomSheetGestureViewport({
    required this.child,
    required this.isDismissible,
    required this.initialHeightFraction,
    required this.maxHeightFraction,
  });

  final Widget child;
  final bool isDismissible;
  final double initialHeightFraction;
  final double maxHeightFraction;

  @override
  State<_BottomSheetGestureViewport> createState() =>
      _BottomSheetGestureViewportState();
}

class _BottomSheetGestureViewportState
    extends State<_BottomSheetGestureViewport>
    with SingleTickerProviderStateMixin {
  late final AnimationController _dragController;
  final GlobalKey _sheetKey = GlobalKey();
  double _sheetHeight = 0;

  static const SpringDescription _spring = SpringDescription(
    mass: 1,
    stiffness: 500,
    damping: 28,
  );

  @override
  void initState() {
    super.initState();
    _dragController = AnimationController.unbounded(vsync: this);
  }

  @override
  void dispose() {
    _dragController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderBox =
          _sheetKey.currentContext?.findRenderObject() as RenderBox?;
      final nextHeight = renderBox?.size.height ?? 0;
      if (nextHeight != _sheetHeight && mounted) {
        setState(() => _sheetHeight = nextHeight);
      }
    });

    return AnimatedPadding(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
      child: GestureDetector(
        onVerticalDragUpdate: _handleDragUpdate,
        onVerticalDragEnd: _handleDragEnd,
        behavior: HitTestBehavior.translucent,
        child: AnimatedBuilder(
          animation: _dragController,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _dragController.value * _sheetHeight),
              child: child,
            );
          },
          child: ConstrainedBox(
            key: _sheetKey,
            constraints: BoxConstraints(
              minHeight: screenHeight * widget.initialHeightFraction,
              maxHeight: screenHeight * widget.maxHeightFraction,
              minWidth: mediaQuery.size.width,
              maxWidth: mediaQuery.size.width,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (!widget.isDismissible || _sheetHeight <= 0) return;
    if (details.delta.dy <= 0) return;

    final nextValue = (_dragController.value + details.delta.dy / _sheetHeight)
        .clamp(0.0, 1.0);
    _dragController.value = nextValue;
  }

  Future<void> _handleDragEnd(DragEndDetails details) async {
    if (!widget.isDismissible || _sheetHeight <= 0) return;

    if (_dragController.value >= 0.3) {
      await Navigator.of(context).maybePop();
      return;
    }

    final velocity = _sheetHeight == 0
        ? 0
        : -(details.primaryVelocity ?? 0) / _sheetHeight;
    final simulation = SpringSimulation(
      _spring,
      _dragController.value,
      0,
      velocity.toDouble(),
    );
    await _dragController.animateWith(simulation);
  }
}
