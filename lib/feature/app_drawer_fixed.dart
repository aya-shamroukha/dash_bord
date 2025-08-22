import 'package:flutter/material.dart';

class _DrawerItem {
  final IconData icon;
  final String title;
  final String route;

  const _DrawerItem(
      {required this.icon, required this.title, required this.route});
}

final _drawerItems = [
  const _DrawerItem(
      icon: Icons.dashboard, title: 'لوحة التحكم', route: '/dash'),
  const _DrawerItem(
      icon: Icons.people, title: 'إدارة المستخدمين', route: '/users'),
  const _DrawerItem(
      icon: Icons.restaurant, title: 'المطابخ', route: '/kitchen'),
  const _DrawerItem(
      icon: Icons.fastfood, title: 'إدارة الطلبات', route: '/order'),
        const _DrawerItem(
      icon: Icons.logout, title: 'تسجيل الخروج', route: '/logout'),

];

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name;
    const navyBlue = Color(0xFF001F3F);
    final selectedColor = Colors.blue.shade700;
    return SizedBox(
      width: 200,
      child: Drawer(
        backgroundColor: navyBlue, // تطبيق اللون الكحلي على الخلفية
        child: ListTileTheme(
          textColor: Colors.white,
          iconColor: Colors.white,
          selectedColor: Colors.white,
          selectedTileColor: selectedColor,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: navyBlue, // توحيد لون رأس القائمة
                ),
                child: Center(
                  child: Text(
                    'لوحة التحكم',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),
              ..._drawerItems.map((item) => ListTile(
                    leading: Icon(item.icon),
                    title: Text(item.title),
                    selected: currentRoute == item.route,
                    onTap: () {
                      // Close the drawer first
                      Navigator.pop(context);
                      // Then navigate if not on the same route
                      if (currentRoute != item.route) {
                        // Use pushNamed instead of pushReplacementNamed to avoid route replacement issues
                        Navigator.of(context).pushNamed(item.route);
                      }
                    },
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
