import 'package:flutter/material.dart';

class AdCarouselComponent extends StatefulWidget {
  final String? label;
  final String? description;
  final IconButton? icon;

  AdCarouselComponent(
      {super.key, this.label, this.description, this.icon});

  @override
  State<AdCarouselComponent> createState() => _AdCarouselComponentState();
}

class _AdCarouselComponentState extends State<AdCarouselComponent> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Padding(
        //     padding: EdgeInsets.only(left: 17, bottom: 10),
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       mainAxisAlignment: MainAxisAlignment.end,
        //       children: [
        //         Text(
        //           widget.label.toString(),
        //           style: TextStyle(
        //               fontSize: 25,
        //               color: theme.colorScheme.tertiary,
        //               fontWeight: FontWeight.bold),
        //         ),
        //         Text(
        //           widget.description.toString(),
        //           style: const TextStyle(
        //               fontSize: 10,
        //               color: Colors.black,
        //               fontWeight: FontWeight.bold),
        //         ),
        //         const SizedBox(height: 5),
        //         Container(
        //             decoration: BoxDecoration(
        //               borderRadius: BorderRadius.circular(2),
        //               border: Border.all(
        //                   color: theme.colorScheme.primary, width: 2),
        //             ),
        //             child: widget.icon)
        //       ],
        //     ))
      ],
    );
  }
}
