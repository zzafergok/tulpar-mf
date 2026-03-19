import 'package:flutter/material.dart';

import '../../../core/theme/design_tokens.dart';

class StarkonSwitch extends StatelessWidget {
  const StarkonSwitch({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final isEnabled = onChanged != null;
    final isDark = theme.brightness == Brightness.dark;

    final trackColor = switch ((isDark, value)) {
      (true, true) => tokens.accentPrimaryDim.withValues(alpha: 0.78),
      (true, false) => tokens.bgPrimary,
      (false, true) => const Color(0xFFE4DFFF),
      (false, false) => const Color(0xFFF1EEEA),
    };
    final trackBorderColor = switch ((isDark, value)) {
      (true, true) => tokens.accentPrimary.withValues(alpha: 0.48),
      (true, false) => tokens.borderStrong.withValues(alpha: 0.52),
      (false, true) => tokens.accentPrimary.withValues(alpha: 0.42),
      (false, false) => tokens.borderStrong.withValues(alpha: 0.12),
    };
    final thumbColor = switch ((isDark, value)) {
      (true, true) => tokens.accentPrimary,
      (true, false) => tokens.surfaceRaised,
      (false, true) => tokens.accentPrimaryDim,
      (false, false) => Colors.white,
    };
    final thumbIconColor = switch ((isDark, value)) {
      (true, true) => tokens.textOnAccent,
      (true, false) => tokens.textSecondary,
      (false, true) => tokens.textOnAccent,
      (false, false) => tokens.textSecondary,
    };

    return Semantics(
      button: true,
      toggled: value,
      enabled: isEnabled,
      child: Opacity(
        opacity: isEnabled ? 1 : 0.45,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: isEnabled ? () => onChanged?.call(!value) : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: 46,
            height: 28,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: trackColor,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: trackBorderColor),
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: thumbColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isDark ? 0.18 : 0.10,
                      ),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  value ? Icons.check_rounded : Icons.remove_rounded,
                  size: 12,
                  color: thumbIconColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
