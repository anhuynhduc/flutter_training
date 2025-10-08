import 'package:flutter/material.dart';
import 'package:project1/category.dart';
import 'package:project1/constants/colors.dart';
import 'package:project1/pages/updateProfile.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<ProfilePage> {
  bool _faceIdEnabled = false;
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _settingsItems = [
    {
      'icon': Icons.person_outline,
      'title': 'My Account',
      'subtitle': 'Make changes to your account',
      'iconBackgroundColor': Colors.blue.shade50,
      'iconColor': Colors.blue.shade700,
      'showWarning': true,
      'isSwitch': false,
      'onTap': () => print('My Account tapped'),
    },
    {
      'icon': Icons.bookmark_outline,
      'title': 'Saved Beneficiary',
      'subtitle': 'Manage your saved account',
      'iconBackgroundColor': Colors.blue.shade50,
      'iconColor': Colors.blue.shade700,
      'showWarning': false,
      'isSwitch': false,
      'onTap': () => print('Saved Beneficiary tapped'),
    },
    {
      'icon': Icons.lock_outline,
      'title': 'Face ID / Touch ID',
      'subtitle': 'Manage your device security',
      'iconBackgroundColor': Colors.blue.shade50,
      'iconColor': Colors.blue.shade700,
      'showWarning': false,
      'isSwitch': true,
      'value': false,
      'onChanged': (bool value) {},
    },
    {
      'icon': Icons.shield_outlined,
      'title': 'Two-Factor Authentication',
      'subtitle': 'Further secure your account for safety',
      'iconBackgroundColor': Colors.blue.shade50,
      'iconColor': Colors.blue.shade700,
      'showWarning': false,
      'isSwitch': false,
      'onTap': () => print('Two-Factor Authentication tapped'),
    },

    {
      'icon': Icons.logout,
      'title': 'Log out',
      'subtitle': 'Further secure your account for safety',
      'iconBackgroundColor': Colors.blue.shade50,
      'iconColor': Colors.blue.shade700,
      'showWarning': false,
      'isSwitch': false,
      'onTap': () => print('Log out tapped'),
    },
  ];

  final List<Map<String, dynamic>> _supportItems = [
    {
      'icon': Icons.notifications,
      'title': 'Help & Support',
      'subtitle': '',
      'iconBackgroundColor': Colors.blue.shade50,
      'iconColor': Colors.blue.shade700,
      'showWarning': false,
      'isSwitch': false,
      'onTap': () => print('Help & Support tapped'),
    },
    {
      'icon': Icons.help,
      'title': 'About App',
      'subtitle': '',
      'iconBackgroundColor': Colors.blue.shade50,
      'iconColor': Colors.blue.shade700,
      'showWarning': false,
      'isSwitch': false,
      'onTap': () => print('About App tapped'),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Column(
        children: [
          AppBar(
            title: Text('Profile'),
            centerTitle: false,
            titleTextStyle: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            backgroundColor: AppColors.backgroundColor,
            elevation: 0,
          ),
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: CircleAvatar(
                        backgroundImage: AssetImage('assets/anh1.jpg'),
                      ),
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Anthony Huynh',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Software Engineer',
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UpdateprofilePage(),
                      ),
                    );
                  },
                  icon: Icon(Icons.edit, color: Colors.white),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(20, 20, 20, 15),
            height: 320,
            decoration: BoxDecoration(
              color: AppColors.bgCardSetting,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: ListView(
              padding: EdgeInsets.zero,
              children: _settingsItems.map((item) {
                if (item['isSwitch']) {
                  return SettingsMenuItemWithSwitch(
                    icon: item['icon'],
                    title: item['title'],
                    subtitle: item['subtitle'],
                    iconBackgroundColor: item['iconBackgroundColor'],
                    iconColor: item['iconColor'],
                    value: _faceIdEnabled,
                    onChanged: (value) {
                      setState(() {
                        _faceIdEnabled = value;
                      });
                    },
                  );
                } else {
                  return SettingsMenuItem(
                    icon: item['icon'],
                    title: item['title'],
                    subtitle: item['subtitle'],
                    iconBackgroundColor: item['iconBackgroundColor'],
                    iconColor: item['iconColor'],
                    showWarning: item['showWarning'],
                    onTap: item['onTap'],
                  );
                }
              }).toList(),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 0, 0),
              child: Text(
                'More',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textTitleSetting,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(20, 15, 20, 10),
            height: 128,
            decoration: BoxDecoration(
              color: AppColors.bgCardSetting,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: ListView(
              padding: EdgeInsets.zero,
              children: _supportItems.map((item) {
                return SettingsMenuItem(
                  icon: item['icon'],
                  title: item['title'],
                  subtitle: item['subtitle'],
                  iconBackgroundColor: item['iconBackgroundColor'],
                  iconColor: item['iconColor'],
                  showWarning: item['showWarning'],
                  onTap: item['onTap'],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
