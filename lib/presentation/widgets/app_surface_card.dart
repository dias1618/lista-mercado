import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Card de superfície elevada com borda padrão do design system.
class AppSurfaceCard extends StatelessWidget {
  const AppSurfaceCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.margin,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final card = Card(
      margin: margin ?? const EdgeInsets.symmetric(
        horizontal: AppTheme.paddingPagina,
        vertical: AppTheme.espacoSecao / 2,
      ),
      child: Padding(
        padding: padding ??
            const EdgeInsets.symmetric(
              horizontal: AppTheme.paddingPagina,
              vertical: 12,
            ),
        child: child,
      ),
    );
    if (onTap == null) {
      return card;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.raioCard),
      child: card,
    );
  }
}