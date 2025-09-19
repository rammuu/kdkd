import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/dropdown/custom_dropdown.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/parent_common/models/child_account_model.dart';

class CollectionAppBar extends StatelessWidget {
  final String selectedValue;
  final Function(String?) onChanged;
  final List<ChildAccountModel> children;

  const CollectionAppBar({
    super.key,
    required this.selectedValue,
    required this.onChanged,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.grayBG,
      pinned: true,
      titleSpacing: 0,
      elevation: 0,
      centerTitle: false,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36.0),
        child: Row(
          children: [
            CustomDropdown<String>(
              value: selectedValue,
              onChanged: onChanged,
              items: children.map((child) {
                return DropdownMenuItem<String>(
                  value: child.childUuid,
                  child: Text(child.childName),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
