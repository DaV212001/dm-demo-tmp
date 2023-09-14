import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppBarSearchBar extends StatelessWidget {
  const AppBarSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: TextFormField(
        enabled: true,
        keyboardType: TextInputType.text,
        decoration: const InputDecoration(
            hintText: "Search",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(
                color: AppColors.grey,
                width: 1.5,
              ),
            ),
            prefixIcon: Icon(
              Icons.search,
              color: AppColors.grey,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.grey,
                width: 1.5,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.grey,
                width: 1.5,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            alignLabelWithHint: true,
            contentPadding: EdgeInsets.symmetric(vertical: 10),),
        textAlignVertical: TextAlignVertical.center,
      ),
    );
  }
}
