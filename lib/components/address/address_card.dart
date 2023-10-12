import 'package:e_commerce/models/address.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AddressCard extends StatelessWidget {
  final Address address;
  final VoidCallback? onTapEdit;
  final VoidCallback? onTapRemove;

  const AddressCard(
      {super.key, required this.address, this.onTapEdit, this.onTapRemove});

  @override
  Widget build(BuildContext context) {
    String header;
    String body;
    if(address.type == Address.TEXT_ADDRESS){
      header = "${address.city}, ${address.country}";
      body = "${address.subCity}, ${address.woreda}";
    } else {
      header = "${address.name}";
      body = address.description ?? "";
    }
    address.other ??= "";
    final ThemeData theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            header,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          Visibility(
            visible: body != "",
            child: Text(
              body,
              style: TextStyle(color: theme.colorScheme.secondaryContainer, fontSize: 13),
            ),
          ),
          Visibility(
            visible: address.other != "",
            child: Text(
              address.other!,
              style: TextStyle(color: theme.colorScheme.secondaryContainer, fontSize: 13),
            ),
          ),
          const Divider(),
          buildButtons(context)
        ],
      ),
    );
  }

  Widget buildButtons(BuildContext context){
    final ThemeData theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: onTapEdit,
          child: Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Text(
              "edit".tr(),
              style: TextStyle(
                color: theme.primaryColor,
                fontWeight: FontWeight.normal,
                fontSize: 15,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: onTapRemove,
          child: Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Text(
              "remove".tr(),
              style: TextStyle(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.normal,
                  fontSize: 15),
            ),
          ),
        )
      ],
    );
  }
}
