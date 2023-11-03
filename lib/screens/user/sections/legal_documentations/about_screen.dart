import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../components/main_app_bar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
        appBar: MainAppBar(
          title: tr("about"),
          hasMainIcons: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(tr("welcome_to_the_Digital_Merkato_Platform,where_tradition_meets_technology_for_a_brighter_future_in_buying_and_selling_We_envision_harmoniousl_merging_age_old_Merkato_practices_with_modern_technology_to_empower_individuals,businesses,and_communities.We_are_a_diverse_team_of_innovators,tech_enthusiasts,and_cultural_preservationists,united_by_our_passion_for_revolutionizing_Merkato_markets."),)
            ],
          ),
        ));
  }
}
