import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

class PortfolioNavbar extends StatelessWidget {
  const PortfolioNavbar({required this.onNavigate, super.key});

  final ValueChanged<String> onNavigate;

  static const _items = [
    ('About', 'about'),
    ('Skills', 'skills'),
    ('Projects', 'projects'),
    ('Education', 'education'),
    ('Contact', 'contact'),
  ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final compact = constraints.maxWidth < 840;
      final tight = constraints.maxWidth < 300;
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.background.withValues(alpha: .82),
          border: const Border(bottom: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: [
            _Brand(compact: tight),
            const Spacer(),
            if (!compact)
              for (final (label, id) in _items)
                TextButton(
                  onPressed: () => onNavigate(id),
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
            else
              PopupMenuButton<String>(
                tooltip: 'Open navigation menu',
                color: const Color(0xFF171D2C),
                icon: const Icon(Icons.menu_rounded, color: AppColors.text),
                onSelected: onNavigate,
                itemBuilder: (context) => [
                  for (final (label, id) in _items)
                    PopupMenuItem(value: id, child: Text(label)),
                ],
              ),
          ],
        ),
      );
    },
  );
}

class _Brand extends StatelessWidget {
  const _Brand({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: compact ? 30 : 34,
        height: compact ? 30 : 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(11),
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        child: const Text(
          'A',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
        ),
      ),
      SizedBox(width: compact ? 8 : 11),
      Text(
        AppConstants.name,
        style: TextStyle(
          fontSize: compact ? 11 : 13,
          fontWeight: FontWeight.w800,
        ),
      ),
    ],
  );
}
