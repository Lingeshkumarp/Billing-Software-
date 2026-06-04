import 'package:flutter/material.dart';
import '../models/home_model.dart';
import '../models/menu_item_model.dart';
import 'sidebar_menu.dart';

class MobileDrawer extends StatelessWidget {
  final MenuData menuData;
  final Function(MenuItem) onMenuSelected;
  final MenuItem? selectedMenuItem;

  const MobileDrawer({
    Key? key,
    required this.menuData,
    required this.onMenuSelected,
    this.selectedMenuItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 280,
      child: SafeArea(
        child: SidebarMenu(
          menuData: menuData,
          selectedMenuItem: selectedMenuItem,
          onMenuSelected: (menuItem) {
            onMenuSelected(menuItem);
            Navigator.pop(context); // Close drawer after selection
          },
        ),
      ),
    );
  }
}