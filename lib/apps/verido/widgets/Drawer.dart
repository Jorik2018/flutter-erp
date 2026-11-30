import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/verido/router.dart';
import 'package:go_router/go_router.dart';

var menus = [
  {
    'name': 'Assignment4',
    'icon': Icons.photo_rounded,
    'route': '/assignment4',
    'active': false,
  },
  {
    'name': 'Assignment5',
    'icon': Icons.people,
    'route': '/assignment5',
    'active': false,
  }
];
var menus2 = [
  {
    'name': 'Help',
    'icon': Icons.help,
    'route': '/assignment5',
    'active': false,
  },
  {
    'name': 'Settings',
    'icon': Icons.settings,
    'route': '/assignment4',
    'active': false,
  }
];

class DrawerWidget extends StatefulWidget {
  final List<dynamic> menuList = menus;
  final List<dynamic> menuList2 = menus2;

  _DrawerWidget createState() => _DrawerWidget();
}

class _DrawerWidget extends State<DrawerWidget> {
  Widget _menuTile(dynamic item, VoidCallback onTap) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.only(left: 10, right: 0, top: 2),
      leading: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Icon(item['icon'], size: 24, color: Colors.grey),
      ),
      title: Text(
        item['name'],
        style: const TextStyle(
          fontSize: 18,
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            color: Colors.teal,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/person.jpg'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    const SizedBox(height: 11),
                    const Text(
                      'Hamza Farooq',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 5),
                      child: Text(
                        'hamza@gmail.com',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          for (final item in widget.menuList)
            _menuTile(item, () {
              context.push('${Configs.path_parent}${item['route']}');
            }),
          const Divider(height: 10, thickness: 2),
          for (final item in widget.menuList2)
            _menuTile(item, () {
              context.push('${Configs.path_parent}${item['route']}');
            }),
        ],
      ),
    );
  }
}
