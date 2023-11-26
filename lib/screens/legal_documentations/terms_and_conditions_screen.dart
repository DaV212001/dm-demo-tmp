import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../components/error_card.dart';
import '../../../../components/loading.dart';
import '../../../../components/main_app_bar.dart';
import '../../../../models/terms_and_conditions.dart';
import '../../../../services/legal_documents_services.dart';
import '../../components/pull_to_refresh.dart';

class TermsAndConditionScreen extends StatefulWidget {
  TermsAndConditionScreen({super.key});

  @override
  State<TermsAndConditionScreen> createState() =>
      _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
  Future? _future;
  List<TermsAndConditions> tac = [];

  Future<dynamic> fetchTermsAndConditions() async {
    LegalDocumentsService service = LegalDocumentsService();
    var res = await service.getTermsAndConditions();
    return res;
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
    return Scaffold(
          appBar: MainAppBar(
            title: "terms_and_conditions".tr(),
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
                        _future = fetchTermsAndConditions();
                      });
                    },
                  ));
                }
                return buildScreen(snapshot.data as TermsAndConditions);
              })
    );
  }

  Widget buildScreen(TermsAndConditions tac) {
    ThemeData theme = Theme.of(context);
    return RefreshWidget(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tac.title.toString(),
              style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.primaryColor),
            ),
            SizedBox(
              height: 5.h,
            ),
            Text(tac.body.toString(),
                style: TextStyle(
                    fontSize: 13.sp))
          ],
        ),
      ),
      onRefresh: ()async{
        setState(() {
          _future = fetchTermsAndConditions();
        });
      },
    );
  }
}
