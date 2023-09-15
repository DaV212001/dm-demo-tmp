import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
class VerifyAccount extends StatefulWidget {
  var label;
  var onpress;
  VerifyAccount({super.key, this.label, this.onpress});

  @override
  State<VerifyAccount> createState() => _VerifyAccountState();
}

class _VerifyAccountState extends State<VerifyAccount> {
  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: AppColors.validation,
      ),
      height: 45,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Expanded(
                child: Visibility(
                  visible: true,
                  replacement: const Text("Verify"),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text("Validate your ${widget.label}", style: TextStyle(color: AppColors.primary, fontSize: 12))),
                      MaterialButton(onPressed: widget.onpress,color:AppColors.primary,
                          height: 30,

                          child: const Text('Validate',style: TextStyle(color: AppColors.card, fontSize: 12)))
                    ],),
                ))
          ],
        ),
      )
    );
  }
}
