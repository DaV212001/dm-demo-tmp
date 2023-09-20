import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AddressCard extends StatelessWidget {
  final Address address;

  const AddressCard({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    address.other ??= "";
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${address.city}, ${address.country}",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Text(
            "${address.subCity}, ${address.woreda}",
            style: const TextStyle(color: AppColors.grey, fontSize: 13),
          ),
          const SizedBox(height: 10),
          Visibility(
            visible: address.other != "",
            child: Text(
              address.other!,
              style: const TextStyle(color: AppColors.grey, fontSize: 13),
            ),
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {},
                child: const Text(
                  "Edit",
                  style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.normal,
                      fontSize: 15),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  "Remove",
                  style: TextStyle(
                      color: AppColors.danger,
                      fontWeight: FontWeight.normal,
                      fontSize: 15),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
