import 'package:flutter/material.dart';

import 'app_state_panel.dart';

class InfoView extends StatelessWidget {
  const InfoView({
    required this.title,
    required this.message,
    super.key,
    this.icon = Icons.info_outline,
    this.action,
  });

  final String title;
  final String message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return AppStatePanel(
      title: title,
      message: message,
      icon: icon,
      action: action,
    );
  }
}
