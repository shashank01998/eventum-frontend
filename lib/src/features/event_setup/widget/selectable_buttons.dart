import 'package:components/common_widget/app_button.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SelectableButtons extends StatefulWidget {
  const SelectableButtons({super.key});

  @override
  SelectableButtonsState createState() => SelectableButtonsState();
}

class SelectableButtonsState extends State<SelectableButtons> {
  final List<Item> items = [
    Item(label: "Tickets", isSelected: true),
    Item(label: "Invoice", isSelected: true),
    Item(label: "Networking dinner", isSelected: false),
    Item(label: "Merchandise", isSelected: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12.0,
      runSpacing: 12.0,
      children: items.map((item) {
        return InkWell(
          onTap: () {
            setState(() {
              item.isSelected = !item.isSelected;
            });
          },
          child: AppButton(
            item.label,
            isLeftIcon: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: item.isSelected ?AppColors.primaryColor:AppColors.lightPrimary),
            ),
            backgroundColor:  item.isSelected ? Colors.white: AppColors.lightPrimary,
            textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.primaryColor,
                ),
            icon: Icon(
              item.isSelected ? Icons.check : Icons.add,
              color: Colors.purple,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class Item {
  final String label;
  bool isSelected;

  Item({required this.label, this.isSelected = false});
}

void main() {
  runApp(const MaterialApp(
    home: SelectableButtons(),
  ));
}
