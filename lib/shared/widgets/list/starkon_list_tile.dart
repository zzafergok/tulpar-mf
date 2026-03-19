import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

class StarkonListTile extends StatelessWidget {
  const StarkonListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.padding,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return InkWell(
      onTap: onTap,
      splashColor: tokens.accentPrimarySubtle,
      highlightColor: Colors.transparent,
      child: Padding(
        padding: padding ?? EdgeInsets.symmetric(horizontal: spacing.s6, vertical: spacing.s3),
        child: Row(
          children: [
            if (leading != null) ...[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: tokens.surfaceRaised,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: IconTheme(
                    data: IconThemeData(
                      color: tokens.textSecondary,
                      size: 20,
                    ),
                    child: leading!,
                  ),
                ),
              ),
              SizedBox(width: spacing.s4),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle.merge(
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    DefaultTextStyle.merge(
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: tokens.textSecondary,
                        fontSize: 13,
                      ),
                      child: subtitle!,
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[
              SizedBox(width: spacing.s4),
              DefaultTextStyle.merge(
                style: theme.textTheme.labelSmall?.copyWith(
                  color: tokens.textTertiary,
                ),
                child: trailing!,
              ),
            ] else if (onTap != null) ...[
              SizedBox(width: spacing.s4),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: tokens.textTertiary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class StarkonGroupedListSection extends StatelessWidget {
  const StarkonGroupedListSection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.s6, vertical: spacing.s2),
          child: Text(
            title.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.textTertiary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: spacing.s6),
          decoration: BoxDecoration(
            color: tokens.bgSecondary,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: theme.brightness == Brightness.dark ? Border.all(color: tokens.bgTertiary) : null,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: children.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: tokens.borderDefault,
                indent: spacing.s6,
              ),
              itemBuilder: (context, index) => children[index],
            ),
          ),
        ),
        SizedBox(height: spacing.s8),
      ],
    );
  }
}
