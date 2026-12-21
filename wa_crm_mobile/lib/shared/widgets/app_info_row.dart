import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Reusable two-column key/value metadata row for detail cards.
class AppInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final double labelWidth;

  const AppInfoRow(
    this.label,
    this.value, {
    super.key,
    this.labelWidth = 110,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: labelWidth,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                color: AppColors.subtitle(context),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
