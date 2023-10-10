import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppBarSearchBar extends StatefulWidget {
  final bool enabled;
  final ValueChanged<String>? onSearchQueryChange;
  final FocusNode? focusNode;

  const AppBarSearchBar(
      {super.key,
      this.onSearchQueryChange,
      this.enabled = false,
      this.focusNode
      });

  @override
  State<AppBarSearchBar> createState() => _AppBarSearchBarState();
}

class _AppBarSearchBarState extends State<AppBarSearchBar> {

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SizedBox(
      width: 400,
      height: 45,
      child: TextFormField(
        focusNode: widget.focusNode,
        onChanged: widget.onSearchQueryChange,
        enabled: widget.enabled,
        keyboardType: TextInputType.text,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: "search".tr(),
          hintStyle: TextStyle(
            color: theme.colorScheme.secondaryContainer
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(
              color: theme.colorScheme.secondaryContainer,
              width: 1.5,
            ),
          ),
          prefixIcon: Icon(
            Icons.search,
              color: theme.colorScheme.secondaryContainer
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: theme.colorScheme.secondaryContainer,
              width: 1.5,
            ),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: theme.colorScheme.primary,
              width: 1.5,
            ),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          alignLabelWithHint: true,
          contentPadding: EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}
