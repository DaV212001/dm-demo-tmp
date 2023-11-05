import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../components/error_card.dart';
import '../../../../components/loading.dart';
import '../../../../components/main_app_bar.dart';
import '../../../../models/privacy_policy.dart';
import '../../../../services/legal_documents_services.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  Future? _future;
  List<PrivacyPolicy> privacy_policy = [];

  Future<dynamic> fetchPrivacyPolicy() async {
    LegalDocumentsService service = LegalDocumentsService();
    var res = await service.getPrivacyPolicy();
    return res;
  }

  @override
  void initState() {
    super.initState();
    _future = fetchPrivacyPolicy();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          title: "privacy_policy".tr(), // TODO Localisation
          hasMainIcons: false,
        ),
        body: FutureBuilder(
            future: _future,
            builder: (context, AsyncSnapshot<dynamic> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Loading();
              }
              if (snapshot.hasError) {
                return Center(
                    child: ErrorCard(
                  errorType: snapshot.error.toString(),
                  refresh: () {
                    setState(() {
                      _future = fetchPrivacyPolicy();
                    });
                  },
                ));
              }
              return buildScreen(snapshot.data as PrivacyPolicy);
            })
    );
  }

  Widget buildScreen(PrivacyPolicy privacy_policy) {
    ThemeData theme = Theme.of(context);
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                privacy_policy.title.toString(),
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor)),
            SizedBox(
              height: 5,
            ),
            Text(privacy_policy.body.toString())
          ],
        ),
      ),
    );
  }
}
