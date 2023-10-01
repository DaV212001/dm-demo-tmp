import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/models/error_data.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ErrorCard extends StatelessWidget {
  final String errorType;
  final VoidCallback? refresh;

  const ErrorCard({super.key, this.refresh, required this.errorType});

  @override
  Widget build(BuildContext context) {
    print(errorType);
    ErrorData error = ErrorData.getErrorType(errorType);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          error.title,
          width: 300,
          height: 300,
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            error.title,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.greyDarker,
                fontSize: 20,
                fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            error.body,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.greyDarker,
                fontSize: 15,
                fontWeight: FontWeight.bold),
          ),
        ),
        buildButton(error.buttonText)
      ],
    );
  }
  Widget buildButton(String? text){
    if (text == null) {
      return SizedBox.shrink();
    }
    return Button(
      text: text,
      press: refresh!,
    );
  }
}
