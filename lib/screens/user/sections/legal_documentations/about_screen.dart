import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../components/main_app_bar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          title: "Orders", // TODO Localisation
          hasMainIcons: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text("About")
            ],
          ),
        ));
  }
}
