import 'package:flutter/material.dart';
import 'package:project1/constants/colors.dart';

class SettingsMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final bool showWarning;

  const SettingsMenuItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.trailing,
    this.iconBackgroundColor,
    this.iconColor,
    this.showWarning = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.circleSetting,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Icon(icon, color: AppColors.iconSetting, size: 26),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textTitleSetting,
              ),
            ),
            if (subtitle.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  subtitle,
                  style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                ),
              ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showWarning)
              Container(
                margin: const EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.warning,
                  color: Colors.red.shade400,
                  size: 20,
                ),
              ),
            trailing ??
                Icon(
                  Icons.chevron_right,
                  color: AppColors.iconRowSetting,
                  size: 28,
                ),
          ],
        ),
      ),
    );
  }
}

class SettingsMenuItemWithSwitch extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? iconBackgroundColor;
  final Color? iconColor;

  const SettingsMenuItemWithSwitch({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    this.onChanged,
    this.iconBackgroundColor,
    this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.circleSetting,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Icon(icon, color: AppColors.iconSetting, size: 26),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textTitleSetting,
              ),
            ),
            if (subtitle.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  subtitle,
                  style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                ),
              ),
          ],
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.iconSetting,
        ),
      ),
    );
  }
}