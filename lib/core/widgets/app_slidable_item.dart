import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

typedef AppSlidableActionCallback = FutureOr<void> Function();

@immutable
class AppSlidableActionSpec {
  const AppSlidableActionSpec({
    required this.backgroundColor,
    required this.icon,
    required this.label,
    this.onPressed,
    this.removeOnPress = false,
  });

  final Color backgroundColor;
  final IconData icon;
  final String label;
  final AppSlidableActionCallback? onPressed;
  final bool removeOnPress;
}

class AppSlidableItem extends StatefulWidget {
  const AppSlidableItem({
    required this.child,
    this.groupTag,
    this.startActions = const <AppSlidableActionSpec>[],
    this.endActions = const <AppSlidableActionSpec>[],
    this.height = 72,
    this.borderRadius = 14,
    this.startActionExtentRatio = 0.20,
    this.endActionExtentRatio = 0.40,
    super.key,
  });

  final Widget child;
  final Object? groupTag;
  final List<AppSlidableActionSpec> startActions;
  final List<AppSlidableActionSpec> endActions;
  final double height;
  final double borderRadius;
  final double startActionExtentRatio;
  final double endActionExtentRatio;

  @override
  State<AppSlidableItem> createState() => _AppSlidableItemState();
}

class _AppSlidableItemState extends State<AppSlidableItem>
    with TickerProviderStateMixin {
  bool _isRemoving = false;
  bool _didFireSwipeHaptic = false;

  Future<void> _runAction(AppSlidableActionSpec action) async {
    unawaited(HapticFeedback.mediumImpact());

    if (!action.removeOnPress) {
      await Future<void>.sync(() async => action.onPressed?.call());
      return;
    }

    setState(() => _isRemoving = true);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;
    await Future<void>.sync(() async => action.onPressed?.call());
  }

  List<Widget> _buildActions(List<AppSlidableActionSpec> actions) {
    return actions
        .map(
          (action) => CustomSlidableAction(
            padding: EdgeInsets.zero,
            onPressed: (_) => unawaited(_runAction(action)),
            backgroundColor: action.backgroundColor,
            child: _AppSlidableActionContent(
              icon: action.icon,
              label: action.label,
            ),
          ),
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerMove: (event) {
        if (event.delta.dx.abs() > 3 && !_didFireSwipeHaptic) {
          _didFireSwipeHaptic = true;
          unawaited(HapticFeedback.mediumImpact());
        }
      },
      onPointerUp: (_) => _didFireSwipeHaptic = false,
      onPointerCancel: (_) => _didFireSwipeHaptic = false,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: _isRemoving ? 0 : 1,
          child: SizedBox(
            // Sabit yukseklik constraint'i component icinde korunuyor; boylece
            // partial swipe'ta layout kararini her ekran tekrar kurmak zorunda kalmiyor.
            height: _isRemoving ? 0 : widget.height,
            child: ClipRRect(
              // Slidable aksiyonlari card ile sibling cizildigi icin clip'i tum
              // Slidable'a uyguluyoruz; bu geometri kararini merkezi yapiyoruz.
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Slidable(
                groupTag: widget.groupTag,
                startActionPane: widget.startActions.isEmpty
                    ? null
                    : ActionPane(
                        motion: const StretchMotion(),
                        extentRatio: widget.startActionExtentRatio,
                        children: _buildActions(widget.startActions),
                      ),
                endActionPane: widget.endActions.isEmpty
                    ? null
                    : ActionPane(
                        motion: const StretchMotion(),
                        extentRatio: widget.endActionExtentRatio,
                        children: _buildActions(widget.endActions),
                      ),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppSlidableActionContent extends StatelessWidget {
  const _AppSlidableActionContent({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final safeIconSize = availableWidth.clamp(12.0, 18.0);
        final showLabel = availableWidth >= 44;

        // Aksiyon alani partial swipe'ta daraldiginda label'i erken gizleyip
        // ikonu clamp'leyerek her genislikte overflow'u engelliyoruz.
        return ClipRect(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: safeIconSize),
                if (showLabel) ...[
                  const SizedBox(height: 3),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: availableWidth),
                    child: Text(
                      label,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.clip,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
