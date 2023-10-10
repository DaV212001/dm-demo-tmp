import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/category.dart';
import 'package:flutter/material.dart';

class CategorySideBarCard extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategorySideBarCard(
      {super.key,
      required this.category,
      required this.onTap,
      required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Flexible(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          splashColor: theme.colorScheme.secondaryContainer,
          child: Column(children: [
            CachedImage(
              url: category.image,
              fit: BoxFit.fill,
            ),
            Text(
              category.name,
              textAlign: TextAlign.center,
            ),
            Divider(
              color: isSelected
                  ? theme.primaryColor
                  : theme.colorScheme.inversePrimary,
              thickness: 2,
            )
          ]),
        ),
      ),
    );
  }
}
