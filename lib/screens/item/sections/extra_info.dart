import 'package:e_commerce/screens/item/components/dropdown_card.dart';
import 'package:e_commerce/models/extra.dart';
import 'package:flutter/material.dart';

class OtherInfo extends StatelessWidget {
  final List<Extra> extras;

  const OtherInfo({super.key, required this.extras});

  @override
  Widget build(BuildContext context) { //Later make it so that the static data is here
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: extras.length,
          itemBuilder: (BuildContext context, int index) {
            return DropdownCard(
              title: extras[index].title,
              description: extras[index].description,
              body: extras[index].body,
              icon: extras[index].icon,
            );
          }),
    );
  }
}
