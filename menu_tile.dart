import 'package:flutter/material.dart';
import '../models/menu_item_model.dart';
import '../utils/constants.dart';

class MenuTile extends StatelessWidget {
  final MenuItem menuItem;
  final VoidCallback onTap;
  final bool isSelected;

  const MenuTile({
    Key? key,
    required this.menuItem,
    required this.onTap,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(AppConstants.primaryColor).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? Border.all(color: const Color(AppConstants.primaryColor).withOpacity(0.3)) : null,
        ),
        child: Row(
          children: [
            Icon(
              _getIconForMenu(menuItem.menuName),
              size: 18,
              color: isSelected ? const Color(AppConstants.primaryColor) : const Color(AppConstants.textSecondaryColor),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                menuItem.menuName,
                style: TextStyle(
                  fontSize: 13,
                  color: isSelected ? const Color(AppConstants.primaryColor) : const Color(AppConstants.textPrimaryColor),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForMenu(String menuName) {
    final Map<String, IconData> iconMap = {
      'Dashboard': Icons.dashboard_outlined,
      'Acc Year Master': Icons.calendar_today_outlined,
      'Bill Copy Master': Icons.copy_outlined,
      'HSN Code Master': Icons.qr_code_outlined,
      'Unit Type Master': Icons.straighten_outlined,
      'Item Master': Icons.inventory_2_outlined,
      'Ledgers': Icons.book_outlined,
      'Voucher Type Master': Icons.receipt_outlined,
      'Credit Note': Icons.note_add_outlined,
      'Debit Note': Icons.note_outlined,
      'Delivery Note': Icons.local_shipping_outlined,
      'Sales': Icons.point_of_sale_outlined,
      'Voucher Report': Icons.assessment_outlined,
      'DC Report': Icons.description_outlined,
      'GSTR - I': Icons.account_balance_outlined,
      'TDS Sales Report': Icons.monetization_on_outlined,
      'View Transactions': Icons.view_list_outlined,
      'Tally Export': Icons.upload_file_outlined,
      'Company Info': Icons.business_outlined,
      'Company Image': Icons.image_outlined,
      'User Rights': Icons.admin_panel_settings_outlined,
    };
    return iconMap[menuName] ?? Icons.circle_outlined;
  }
}