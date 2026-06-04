import 'package:flutter/material.dart';
import '../models/menu_item_model.dart';
import '../models/home_model.dart';
import '../utils/constants.dart';
import 'menu_tile.dart';

class SidebarMenu extends StatefulWidget {
  final MenuData menuData;
  final Function(MenuItem) onMenuSelected;
  final MenuItem? selectedMenuItem;

  const SidebarMenu({
    Key? key,
    required this.menuData,
    required this.onMenuSelected,
    this.selectedMenuItem,
  }) : super(key: key);

  @override
  State<SidebarMenu> createState() => _SidebarMenuState();
}

class _SidebarMenuState extends State<SidebarMenu> {
  Set<String> expandedSections = {'Dashboard'};

  void _toggleSection(String sectionName) {
    setState(() {
      if (expandedSections.contains(sectionName)) {
        expandedSections.remove(sectionName);
      } else {
        expandedSections.add(sectionName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(AppConstants.primaryColor), Color(AppConstants.secondaryColor)],
              ),
            ),
            child: const Row(
              children: [
                Icon(Icons.menu, color: Colors.white, size: 24),
                SizedBox(width: 12),
                Text(
                  'Menu',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                if (widget.menuData.dashBoard.isNotEmpty)
                  _buildMenuSection('Dashboard', Icons.dashboard_customize_outlined, widget.menuData.dashBoard),
                if (widget.menuData.master.isNotEmpty)
                  _buildMenuSection('Master', Icons.storage_outlined, widget.menuData.master),
                if (widget.menuData.transactions.isNotEmpty)
                  _buildMenuSection('Transactions', Icons.swap_horiz_outlined, widget.menuData.transactions),
                if (widget.menuData.searchReports.isNotEmpty)
                  _buildMenuSection('Search Reports', Icons.search_outlined, widget.menuData.searchReports),
                if (widget.menuData.reports.isNotEmpty)
                  _buildMenuSection('Reports', Icons.bar_chart_outlined, widget.menuData.reports),
                if (widget.menuData.utilities.isNotEmpty)
                  _buildMenuSection('Utilities', Icons.settings_outlined, widget.menuData.utilities),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection(String title, IconData icon, List<MenuItem> items) {
    final isExpanded = expandedSections.contains(title);

    return Column(
      children: [
        InkWell(
          onTap: () => _toggleSection(title),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isExpanded ? const Color(AppConstants.primaryColor).withOpacity(0.05) : Colors.transparent,
              border: Border(
                left: BorderSide(
                  color: isExpanded ? const Color(AppConstants.primaryColor) : Colors.transparent,
                  width: 3,
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: isExpanded ? const Color(AppConstants.primaryColor) : const Color(AppConstants.textSecondaryColor)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isExpanded ? FontWeight.w600 : FontWeight.w500,
                      color: isExpanded ? const Color(AppConstants.primaryColor) : const Color(AppConstants.textPrimaryColor),
                    ),
                  ),
                ),
                Icon(
                  isExpanded ? Icons.expand_less : Icons.expand_more,
                  size: 20,
                  color: isExpanded ? const Color(AppConstants.primaryColor) : const Color(AppConstants.textSecondaryColor),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          child: isExpanded
              ? Column(
            children: items.map<Widget>((item) {
              return MenuTile(
                menuItem: item,
                isSelected: widget.selectedMenuItem?.menuName == item.menuName,
                onTap: () => widget.onMenuSelected(item),
              );
            }).toList(),
          )
              : const SizedBox.shrink(),
        ),
        const Divider(height: 1),
      ],
    );
  }
}