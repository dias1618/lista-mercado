import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class PageSectionHeader extends StatelessWidget {
  const PageSectionHeader({
    super.key,
    required this.rotulo,
    this.padding,
  });

  final String rotulo;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ??
          const EdgeInsets.only(
            left: AppTheme.paddingPagina,
            right: AppTheme.paddingPagina,
            top: AppTheme.paddingPagina,
            bottom: AppTheme.espacoSecao,
          ),
      child: Text(
        rotulo.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall,
      ),
    );
  }
}