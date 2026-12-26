import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class SecurityStatusTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isSafe;
  final bool isWarning;
  final IconData icon;

  SecurityStatusTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isSafe,
    required this.isWarning,
    required this.icon,
  });

  Color getStatusColor() {
    if (isSafe) {
      return AppColors.success;
    }

    if (isWarning) {
      return AppColors.warning;
    }

    return AppColors.danger;
  }

  IconData getStatusIcon() {
    if (isSafe) {
      return Icons.check_circle;
    }

    if (isWarning) {
      return Icons.warning;
    }

    return Icons.cancel;
  }

  @override
  Widget build(BuildContext context) {
    Color statusColor = getStatusColor();

    return Container(
      margin: EdgeInsets.only(
        bottom: 12,
      ),
      padding: EdgeInsets.all(
        16,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(
          16,
        ),
        border: Border.all(
          color: statusColor.withOpacity(
            0.25,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(
                0.12,
              ),
              borderRadius: BorderRadius.circular(
                14,
              ),
            ),
            child: Icon(
              icon,
              color: statusColor,
              size: 24,
            ),
          ),
          SizedBox(
            width: 14,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            getStatusIcon(),
            color: statusColor,
            size: 24,
          ),
        ],
      ),
    );
  }
}
