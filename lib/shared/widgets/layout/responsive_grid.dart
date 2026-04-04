import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

/// 2026 Standartlarında 4-kolonlu fluid ızgara sistemini uygulayan widget.
/// 
/// Bu widget, platforma özel [AppLayoutTheme] üzerinden margin ve gutter
/// değerlerini alarak çocuklarını ızgara üzerinde hizalar.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.padding,
    this.useSafeArea = true,
  });

  /// Izgara içine yerleştirilecek elemanlar.
  final List<Widget> children;

  /// Ekstra dış boşluk.
  final EdgeInsetsGeometry? padding;

  /// Güvenli alan (Safe Area) kullanımı.
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    final layout = Theme.of(context).layout;
    
    final grid = Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: layout.margin),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double availableWidth = constraints.maxWidth;
          final double gutter = layout.gutter;
          final int columns = layout.columns;

          // Tek bir kolonun genişliği: (Toplam Genişlik - (Gutter Sayısı * Gutter Genişliği)) / Kolon Sayısı
          final double columnWidth = (availableWidth - (gutter * (columns - 1))) / columns;

          return Wrap(
            spacing: gutter,
            runSpacing: gutter, // Vertical spacing between rows
            children: children.map((child) {
              return SizedBox(
                width: columnWidth,
                child: child,
              );
            }).toList(),
          );
        },
      ),
    );

    if (useSafeArea) {
      return SafeArea(child: grid);
    }
    return grid;
  }
}

/// Izgara içinde birden fazla kolon kaplaması gereken elemanlar için yardımcı.
class GridSpan extends StatelessWidget {
  const GridSpan({
    super.key,
    required this.child,
    this.columnSpan = 1,
  });

  final Widget child;
  final int columnSpan;

  @override
  Widget build(BuildContext context) {
    final layout = Theme.of(context).layout;
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final double gutter = layout.gutter;
        final int totalColumns = layout.columns;
        final double availableWidth = constraints.maxWidth;
        
        // Tek bir kolonun hesaplanması (üst seviyeden gelen constraints'e göre)
        final double singleColumnWidth = (availableWidth - (gutter * (totalColumns - 1))) / totalColumns;
        
        // Belirtilen span kadar genişlik: (Span * Kolon Genişliği) + ((Span - 1) * Gutter)
        final double spannedWidth = (columnSpan * singleColumnWidth) + ((columnSpan - 1) * gutter);

        return SizedBox(
          width: spannedWidth,
          child: child,
        );
      },
    );
  }
}
