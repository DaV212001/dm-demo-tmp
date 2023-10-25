
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../components/error_card.dart';
import '../../../../components/loading.dart';
import '../../../../components/main_app_bar.dart';
import '../../../../models/faq.dart';
import '../../../../models/terms_and_conditions.dart';
import '../../../../services/legal_documents_services.dart';

class TermsAndConditionScreen extends StatefulWidget {
  TermsAndConditionScreen({super.key});
  @override
  State<TermsAndConditionScreen> createState() => _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
  Future? _future;
  List<TermsAndConditions> tac = [];

  Future<dynamic> fetchTermsAndConditions() async {
    LegalDocumentsService service = LegalDocumentsService();
    tac = await service.getTermsAndConditions();
    return tac;
  }

  @override
  void initState() {
    super.initState();
    _future = fetchTermsAndConditions();
  }

  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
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
                      _future = fetchTermsAndConditions();
                    });
                  },
                ));
          }
          return buildScreen(snapshot.data as List<TermsAndConditions>);
        });
  }
  Widget buildScreen(List<TermsAndConditions> tac) {
    return
      Scaffold(
        appBar: MainAppBar(
          title: "terms_and_conditions".tr(), // TODO Localisation
          hasMainIcons: false,
        ),
        body: Container(
          padding: const EdgeInsets.all(8),
          child: ListView.builder(
              shrinkWrap: true,
              itemCount: tac.length,
              itemBuilder: (context, index) {
                return ExpansionTile(
                  title: Text(tac[index].title.toString()),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(tac[index].body.toString(),
                          style:
                          Theme.of(context).textTheme.bodyLarge!.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.normal)
                      ),
                    ),
                  ],
                );
              }),
        ),
      );
  }
}
