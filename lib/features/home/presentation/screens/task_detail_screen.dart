import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/theme/design_tokens.dart';
import '../widgets/home_placeholders.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the sample_items feature pattern:
/// provider → use case → repository → data source.
class TaskDetailScreen extends StatefulWidget {
  const TaskDetailScreen({super.key});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  bool _isExpanded = false;

  static const _description =
      'The current design system requires a comprehensive architectural audit to ensure scalability across the new Obsidian-inspired interface. '
      'This sprint focuses on refining the "Warm Precision" philosophy, specifically targeting typography weights and the transition from traditional borders to tonal shifts. '
      'The final output should reduce ambiguity across the product surface and make every interaction feel deliberate, legible, and consistent.';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    final screenTokens = _TaskDetailTokens.resolve(theme.brightness);
    final l10n = AppLocalizations.of(context)!;

    // Bu ekranda tüm renk kararları tek bir semantic token kümesinden okunuyor.
    // Widget katmanı light/dark ayrımını bilmez; sadece resolve edilmiş token kullanır.
    final chips = [
      _TagPresentation(
        label: l10n.taskDetailChipDesign,
        backgroundColor: screenTokens.designChipBackground,
        borderColor: screenTokens.designChipBorder,
        textColor: screenTokens.designChipText,
      ),
      _TagPresentation(
        label: l10n.taskDetailChipUrgent,
        backgroundColor: screenTokens.urgentChipBackground,
        borderColor: screenTokens.urgentChipBorder,
        textColor: screenTokens.urgentChipText,
      ),
      _TagPresentation(
        label: l10n.taskDetailChipPriority,
        backgroundColor: screenTokens.priorityChipBackground,
        borderColor: screenTokens.priorityChipBorder,
        textColor: screenTokens.priorityChipText,
      ),
    ];

    // Kart verisi semantik renklerle birlikte hazırlanıyor; kart widget'ında tema koşulu yok.
    final relatedTasks = [
      _RelatedTaskPresentation(
        icon: Icons.token_rounded,
        iconColor: screenTokens.designChipText,
        title: 'Typography Tokens',
        status: 'LIVE',
        statusColor: screenTokens.relatedLiveColor,
      ),
      _RelatedTaskPresentation(
        icon: Icons.palette_rounded,
        iconColor: screenTokens.paletteCardIcon,
        title: 'Color Contrast',
        status: 'QUEUED',
        statusColor: screenTokens.relatedQueuedColor,
      ),
      _RelatedTaskPresentation(
        icon: Icons.layers_rounded,
        iconColor: screenTokens.priorityChipText,
        title: 'Surface Hierarchy',
        status: 'LIVE',
        statusColor: screenTokens.relatedLiveColor,
      ),
      _RelatedTaskPresentation(
        icon: Icons.auto_fix_high_rounded,
        iconColor: screenTokens.urgentChipText,
        title: 'Feedback States',
        status: 'QUEUED',
        statusColor: screenTokens.relatedQueuedColor,
      ),
    ];

    return Scaffold(
      backgroundColor: screenTokens.pageBackground,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 320,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const HomePlaceholderMedia(
                        seed: 'task-detail-hero',
                        icon: Icons.design_services_rounded,
                      ),

                      // Hero görselinin altına ekran zeminine kayan bir fade bırakıyoruz.
                      // Böylece H1 her görselde okunabilir kalıyor.
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              screenTokens.heroOverlaySolid,
                              screenTokens.heroOverlayTransparent,
                            ],
                            stops: const [0.0, 0.45],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -22),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      spacing.s6,
                      0,
                      spacing.s6,
                      screenTokens.bottomBarHeight + spacing.s8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.taskDetailHeroTitle,
                          style: theme.textTheme.displayLarge?.copyWith(
                            fontSize: 32,
                            height: 1.04,
                            letterSpacing: -1.4,
                            fontWeight: FontWeight.w400,
                            color: screenTokens.titleColor,
                          ),
                        ),
                        SizedBox(height: spacing.s5),
                        Wrap(
                          spacing: spacing.s3,
                          runSpacing: spacing.s2,
                          children: chips
                              .map((chip) => _DetailChip(presentation: chip))
                              .toList(),
                        ),
                        SizedBox(height: spacing.s8),

                        // Gövde metni tema bazlı semantic token ile okunaklı tutuluyor.
                        AnimatedSize(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOut,
                          child: Text(
                            _description,
                            maxLines: _isExpanded ? null : 5,
                            overflow: _isExpanded
                                ? TextOverflow.visible
                                : TextOverflow.fade,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: screenTokens.bodyTextColor,
                              height: 1.62,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        SizedBox(height: spacing.s4),
                        TextButton.icon(
                          onPressed: () =>
                              setState(() => _isExpanded = !_isExpanded),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                          ),
                          iconAlignment: IconAlignment.end,
                          icon: AnimatedRotation(
                            turns: _isExpanded ? 0.5 : 0,
                            duration: const Duration(milliseconds: 180),
                            child: Icon(
                              Icons.expand_more_rounded,
                              color: screenTokens.readMoreColor,
                              size: 22,
                            ),
                          ),
                          label: Text(
                            _isExpanded
                                ? l10n.taskDetailActionShowLess
                                : l10n.taskDetailActionReadMore,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: screenTokens.readMoreColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: spacing.s10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              l10n.taskDetailRelatedTasks,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: screenTokens.sectionHeaderColor,
                              ),
                            ),
                            Text(
                              l10n.taskDetailRelatedItemsCount,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: screenTokens.sectionCountColor,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: spacing.s5),

                        // Related task alanı yatay liste değil, iki kolonlu gerçek kart grid'i.
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: relatedTasks.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: spacing.s4,
                                mainAxisSpacing: spacing.s4,
                                childAspectRatio: 0.98,
                              ),
                          itemBuilder: (context, index) {
                            return _RelatedTaskCard(
                              task: relatedTasks[index],
                              tokens: screenTokens,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Geri butonu hero üzerinde bağımsız yüzey olarak kalıyor.
          Positioned(
            top: MediaQuery.of(context).padding.top + spacing.s3,
            left: spacing.s4,
            child: _RoundActionSurface(
              size: 48,
              backgroundColor: screenTokens.backButtonBackground,
              borderColor: screenTokens.backButtonBorder,
              iconColor: screenTokens.backButtonIcon,
              icon: Icons.arrow_back_rounded,
              onTap: () => Navigator.of(context).pop(),
            ),
          ),

          // Alt bar blur sadece kendi alanında çalışıyor; tüm ekranı flu yapmıyor.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: screenTokens.bottomBarBlur,
                  sigmaY: screenTokens.bottomBarBlur,
                ),
                child: Container(
                  padding: EdgeInsets.fromLTRB(
                    12,
                    12,
                    12,
                    MediaQuery.of(context).padding.bottom + 12,
                  ),
                  decoration: BoxDecoration(
                    color: screenTokens.bottomBarBackground,
                    border: Border(
                      top: BorderSide(color: screenTokens.bottomBarBorder),
                    ),
                  ),
                  child: Row(
                    children: [
                      _RoundActionSurface(
                        size: 48,
                        backgroundColor: screenTokens.secondaryButtonBackground,
                        borderColor: screenTokens.secondaryButtonBorder,
                        borderWidth: screenTokens.secondaryButtonBorderWidth,
                        iconColor: screenTokens.secondaryButtonIcon,
                        icon: Icons.share_rounded,
                        radius: 14,
                        onTap: () => _showFeedback(context, l10n.taskDetailActionShare),
                      ),
                      SizedBox(width: spacing.s3),
                      _RoundActionSurface(
                        size: 48,
                        backgroundColor: screenTokens.secondaryButtonBackground,
                        borderColor: screenTokens.secondaryButtonBorder,
                        borderWidth: screenTokens.secondaryButtonBorderWidth,
                        iconColor: screenTokens.secondaryButtonIcon,
                        icon: Icons.bookmark_outline_rounded,
                        radius: 14,
                        onTap: () =>
                            _showFeedback(context, l10n.taskDetailActionBookmark),
                      ),
                      SizedBox(width: spacing.s4),
                      Expanded(
                        child: _PrimaryCtaButton(
                          tokens: screenTokens,
                          label: l10n.taskDetailActionMarkDone,
                          onTap: () =>
                              _showFeedback(context, l10n.taskDetailFeedbackMarkedDone),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({required this.presentation});

  final _TagPresentation presentation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: presentation.backgroundColor,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: presentation.borderColor, width: 1.5),
      ),
      child: Center(
        child: Text(
          presentation.label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: presentation.textColor,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}

class _RelatedTaskCard extends StatelessWidget {
  const _RelatedTaskCard({required this.task, required this.tokens});

  final _RelatedTaskPresentation task;
  final _TaskDetailTokens tokens;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tokens.relatedCardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tokens.relatedCardBorder),
        boxShadow: [
          BoxShadow(
            color: tokens.relatedCardShadowColor,
            blurRadius: tokens.relatedCardShadowBlur,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(task.icon, color: task.iconColor, size: 26),
          const Spacer(),
          Text(
            task.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: tokens.relatedCardTitleColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: task.statusColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                task.status,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: task.statusColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundActionSurface extends StatelessWidget {
  const _RoundActionSurface({
    required this.size,
    required this.backgroundColor,
    required this.borderColor,
    required this.iconColor,
    required this.icon,
    required this.onTap,
    this.radius = 24,
    this.borderWidth = 1,
  });

  final double size;
  final double radius;
  final Color backgroundColor;
  final Color borderColor;
  final Color iconColor;
  final IconData icon;
  final VoidCallback onTap;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: Ink(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: borderColor, width: borderWidth),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
      ),
    );
  }
}

class _PrimaryCtaButton extends StatefulWidget {
  const _PrimaryCtaButton({
    required this.tokens,
    required this.label,
    required this.onTap,
  });

  final _TaskDetailTokens tokens;
  final String label;
  final VoidCallback onTap;

  @override
  State<_PrimaryCtaButton> createState() => _PrimaryCtaButtonState();
}

class _PrimaryCtaButtonState extends State<_PrimaryCtaButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // CTA'nın dark modda daha canlı, light modda ise biraz daha rafine görünmesi token ile sağlanıyor.
    return AnimatedScale(
      duration: const Duration(milliseconds: 120),
      scale: _isPressed ? widget.tokens.primaryCtaPressedScale : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: (pressed) => setState(() => _isPressed = pressed),
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            height: 56,
            decoration: BoxDecoration(
              color: _isPressed
                  ? widget.tokens.primaryCtaBackgroundPressed
                  : widget.tokens.primaryCtaBackground,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: widget.tokens.primaryCtaShadowColor,
                  blurRadius: widget.tokens.primaryCtaShadowBlur,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: widget.tokens.primaryCtaTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 10),
                Icon(
                  Icons.check_circle_rounded,
                  color: widget.tokens.primaryCtaIconColor,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TaskDetailTokens {
  const _TaskDetailTokens._({required this.colors, required this.metrics});

  factory _TaskDetailTokens.resolve(Brightness brightness) {
    return _TaskDetailTokens._(
      colors: brightness == Brightness.dark ? darkColors : lightColors,
      metrics: brightness == Brightness.dark ? darkMetrics : lightMetrics,
    );
  }

  // Bu ekranın light token seti daha yumuşak yüzeyler ve kontrollü accent üretir.
  static const Map<String, Color> lightColors = {
    'surface.page': Color(0xFFF6F5F2),
    'surface.bottomBar': Color(0xEBF6F5F2),
    'surface.secondaryButton': Color(0xFFEBEBEB),
    'surface.backButton': Color(0xF7FFFFFF),
    'surface.relatedCard': Color(0xFFFFFFFF),
    'text.title': Color(0xFF0F0E1A),
    'text.sectionHeader': Color(0xFF1A1A2E),
    'text.sectionCount': Color(0xFF8B8A9B),
    'text.body': Color(0xFF4A4962),
    'text.readMore': Color(0xFF5B52D4),
    'text.relatedCardTitle': Color(0xFF1A1A2E),
    'text.primaryCta': Color(0xFFFFFFFF),
    'text.primaryCtaIcon': Color(0xE6FFFFFF),
    'text.secondaryButtonIcon': Color(0xFF4A4960),
    'text.backButtonIcon': Color(0xFF202038),
    'icon.palette': Color(0xFFD48A12),
    'border.bottomBar': Color(0xFFE2E0DB),
    'border.secondaryButton': Color(0x00000000),
    'border.backButton': Color(0xFFD7D4CF),
    'border.relatedCard': Color(0xFFE8E6E2),
    'accent.primaryCta': Color(0xFF5B52D4),
    'accent.primaryCtaPressed': Color(0xFF4A42B8),
    'shadow.primaryCta': Color(0x595B52D4),
    'shadow.relatedCard': Color(0x12000000),
    'overlay.heroSolid': Color(0xF2F6F5F2),
    'overlay.heroTransparent': Color(0x00F6F5F2),
    'chip.designBackground': Color(0x1A5B52D4),
    'chip.designBorder': Color(0xFF5B52D4),
    'chip.designText': Color(0xFF4A42B8),
    'chip.urgentBackground': Color(0x1ADC2626),
    'chip.urgentBorder': Color(0xFFDC3545),
    'chip.urgentText': Color(0xFFB91C1C),
    'chip.priorityBackground': Color(0x1A059669),
    'chip.priorityBorder': Color(0xFF059669),
    'chip.priorityText': Color(0xFF047857),
    'status.live': Color(0xFF22D3A5),
    'status.queued': Color(0xFF8F8EA8),
  };

  // Dark token seti aynı bileşenleri daha parlak accent ve daha belirgin yüzey farkıyla çözer.
  static const Map<String, Color> darkColors = {
    'surface.page': Color(0xFF0D0D12),
    'surface.bottomBar': Color(0xE00D0D12),
    'surface.secondaryButton': Color(0xFF252434),
    'surface.backButton': Color(0xB80D0D12),
    'surface.relatedCard': Color(0xFF1E1D2C),
    'text.title': Color(0xFFEEEDF6),
    'text.sectionHeader': Color(0xFFD4D3E8),
    'text.sectionCount': Color(0xFF6B6A80),
    'text.body': Color(0xFF9B9AB0),
    'text.readMore': Color(0xFFA89EF0),
    'text.relatedCardTitle': Color(0xFFDDDCEE),
    'text.primaryCta': Color(0xFFFFFFFF),
    'text.primaryCtaIcon': Color(0xF2FFFFFF),
    'text.secondaryButtonIcon': Color(0xFFA0A0B8),
    'text.backButtonIcon': Color(0xFFF2F1F8),
    'icon.palette': Color(0xFFD48A12),
    'border.bottomBar': Color(0x12FFFFFF),
    'border.secondaryButton': Color(0x14FFFFFF),
    'border.backButton': Color(0x29FFFFFF),
    'border.relatedCard': Color(0x17FFFFFF),
    'accent.primaryCta': Color(0xFF7C6FEE),
    'accent.primaryCtaPressed': Color(0xFF6B5EDB),
    'shadow.primaryCta': Color(0x667C6FEE),
    'shadow.relatedCard': Color(0x00000000),
    'overlay.heroSolid': Color(0xF70A0A0F),
    'overlay.heroTransparent': Color(0x000A0A0F),
    'chip.designBackground': Color(0x387C6FEE),
    'chip.designBorder': Color(0x8C7C6FEE),
    'chip.designText': Color(0xFFA89EF0),
    'chip.urgentBackground': Color(0x33FF5E7D),
    'chip.urgentBorder': Color(0x80FF5E7D),
    'chip.urgentText': Color(0xFFFF8FA8),
    'chip.priorityBackground': Color(0x2E00C9A7),
    'chip.priorityBorder': Color(0x7300C9A7),
    'chip.priorityText': Color(0xFF4FDFC4),
    'status.live': Color(0xFF22D3A5),
    'status.queued': Color(0xFF6B6A80),
  };

  // Renk dışı görsel kararlar da resolve edilerek bileşenlerin içinde tema koşulu yazılmıyor.
  static const Map<String, double> lightMetrics = {
    'bottomBar.blur': 16,
    'cta.shadowBlur': 20,
    'cta.pressedScale': 0.97,
    'bottomBar.height': 92,
    'relatedCard.shadowBlur': 8,
    'secondaryButton.borderWidth': 0,
  };

  static const Map<String, double> darkMetrics = {
    'bottomBar.blur': 20,
    'cta.shadowBlur': 24,
    'cta.pressedScale': 0.97,
    'bottomBar.height': 92,
    'relatedCard.shadowBlur': 0,
    'secondaryButton.borderWidth': 1,
  };

  final Map<String, Color> colors;
  final Map<String, double> metrics;

  Color _color(String key) => colors[key]!;
  double _metric(String key) => metrics[key]!;

  Color get pageBackground => _color('surface.page');
  Color get bottomBarBackground => _color('surface.bottomBar');
  Color get secondaryButtonBackground => _color('surface.secondaryButton');
  Color get backButtonBackground => _color('surface.backButton');
  Color get relatedCardBackground => _color('surface.relatedCard');
  Color get titleColor => _color('text.title');
  Color get sectionHeaderColor => _color('text.sectionHeader');
  Color get sectionCountColor => _color('text.sectionCount');
  Color get bodyTextColor => _color('text.body');
  Color get readMoreColor => _color('text.readMore');
  Color get relatedCardTitleColor => _color('text.relatedCardTitle');
  Color get primaryCtaTextColor => _color('text.primaryCta');
  Color get primaryCtaIconColor => _color('text.primaryCtaIcon');
  Color get secondaryButtonIcon => _color('text.secondaryButtonIcon');
  Color get backButtonIcon => _color('text.backButtonIcon');
  Color get paletteCardIcon => _color('icon.palette');
  Color get bottomBarBorder => _color('border.bottomBar');
  Color get secondaryButtonBorder => _color('border.secondaryButton');
  Color get backButtonBorder => _color('border.backButton');
  Color get relatedCardBorder => _color('border.relatedCard');
  Color get primaryCtaBackground => _color('accent.primaryCta');
  Color get primaryCtaBackgroundPressed => _color('accent.primaryCtaPressed');
  Color get primaryCtaShadowColor => _color('shadow.primaryCta');
  Color get relatedCardShadowColor => _color('shadow.relatedCard');
  Color get heroOverlaySolid => _color('overlay.heroSolid');
  Color get heroOverlayTransparent => _color('overlay.heroTransparent');
  Color get designChipBackground => _color('chip.designBackground');
  Color get designChipBorder => _color('chip.designBorder');
  Color get designChipText => _color('chip.designText');
  Color get urgentChipBackground => _color('chip.urgentBackground');
  Color get urgentChipBorder => _color('chip.urgentBorder');
  Color get urgentChipText => _color('chip.urgentText');
  Color get priorityChipBackground => _color('chip.priorityBackground');
  Color get priorityChipBorder => _color('chip.priorityBorder');
  Color get priorityChipText => _color('chip.priorityText');
  Color get relatedLiveColor => _color('status.live');
  Color get relatedQueuedColor => _color('status.queued');
  double get bottomBarBlur => _metric('bottomBar.blur');
  double get primaryCtaShadowBlur => _metric('cta.shadowBlur');
  double get primaryCtaPressedScale => _metric('cta.pressedScale');
  double get bottomBarHeight => _metric('bottomBar.height');
  double get relatedCardShadowBlur => _metric('relatedCard.shadowBlur');
  double get secondaryButtonBorderWidth =>
      _metric('secondaryButton.borderWidth');
}

class _TagPresentation {
  const _TagPresentation({
    required this.label,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
  });

  final String label;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
}

class _RelatedTaskPresentation {
  const _RelatedTaskPresentation({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.status,
    required this.statusColor,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String status;
  final Color statusColor;
}

void _showFeedback(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
