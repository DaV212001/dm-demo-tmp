import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../components/error_card.dart';
import '../../../../components/loading.dart';
import '../../../../components/main_app_bar.dart';
import '../../../../models/faq.dart';
import '../../../../services/legal_documents_services.dart';
import '../../components/pull_to_refresh.dart';

class FAQScreen extends StatefulWidget {
  FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  Future? _future;
  List<FAQ> faq = [];

  Future<dynamic> fetchFaq() async {
    LegalDocumentsService service = LegalDocumentsService();
    faq = await service.getFAQ();
    return faq;
  }

  @override
  void initState() {
    super.initState();
    _future = fetchFaq();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          title: "faq".tr(),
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
                          _future = fetchFaq();
                        });
                      },
                    ));
              }
              return buildScreen(snapshot.data as List<FAQ>);
            }),
      );
  }

  Widget buildScreen(List<FAQ> faq) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      child: RefreshWidget(
        child: Visibility(
          visible: faq.isEmpty,
          child: Center(child: Text("No Data"),),
          replacement: ListView.builder(
              shrinkWrap: true,
              itemCount: faq.length,
              itemBuilder: (context, index) {
                return ExpansionTile(
                  title: Text(faq[index].title.toString(),
                      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500)),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                      child: Text(faq[index].body.toString(),
                          style:
                          Theme
                              .of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal)
                      ),
                    ),
                  ],
                );
              }),
        ),
          onRefresh: ()async{
    setState(() {
    _future = fetchFaq();
    });
    }
      ),

    );
  }
}
