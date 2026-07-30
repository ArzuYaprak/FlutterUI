import 'package:flutter/material.dart';
import 'package:flutterui/constant/app_constant.dart';

class Customdrawer extends StatelessWidget {
  const Customdrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // ekranın solundaki menu için
      child: ListView(
        padding: EdgeInsets
            .zero, //ListViewun varsayılan üst boşluğunu kaldırır. Böylece Drawer içeriği en üstten başlar.
        children: [
          const DrawerHeader(child: Text(AppConstant.menuText)),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text(AppConstant.anaSayfa),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text(AppConstant.settingText),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
