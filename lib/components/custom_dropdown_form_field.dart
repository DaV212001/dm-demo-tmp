import 'package:flutter/material.dart';

class CustomDropdownFormField extends StatelessWidget {
  final String value;
  final List<String> items;
  final String labelText;
  final void Function(String?) onChanged;

  const CustomDropdownFormField({super.key,
    required this.value,
    required this.items,
    required this.labelText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField(
            decoration: InputDecoration(labelText: labelText),
            value: value,
            items: items.map((val) {
              return DropdownMenuItem(
                value: val,
                child: Text(val),
              );
            }).toList(),
            onChanged: onChanged,
            dropdownColor: Colors.lightBlue,
            iconSize: 34,
            iconEnabledColor: Colors.red,
            isExpanded: true,
          ),
        )
      ],
    );
  }
}
