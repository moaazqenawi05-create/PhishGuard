import 'package:flutter/material.dart';

/// A premium, reusable [AppBar] that automatically handles back navigation.
///
/// It displays a back button if and only if [Navigator.canPop] is true.
/// The title is displayed at the top left of the AppBar.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// The title text to display in the app bar.
  final String title;

  /// Optional actions to display on the right side of the app bar.
  final List<Widget>? actions;

  /// Optional leading widget to display on the left side of the app bar.
  final Widget? leading;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final bool canPop = Navigator.canPop(context);

    return AppBar(
      title: Text(title),
      centerTitle: false,
      automaticallyImplyLeading: false, // Handle leading widget manually
      leading: leading ??
          (canPop
              ? IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                )
              : null),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
