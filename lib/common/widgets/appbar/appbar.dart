import 'package:flutter/material.dart';
import 'package:spotify_clone/common/widgets/appbar/appbar_action_button.dart';

class BasicAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? leading;
  final List<AppbarActionButton>? actions;
  final VoidCallback? onBack;
  final bool showBackButton;
  final bool centerTitle;

  const BasicAppbar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.onBack,
    this.showBackButton = true,
    this.centerTitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: centerTitle,
        automaticallyImplyLeading: false,

        leadingWidth: 56,

        leading: showBackButton
            ? _BackButton(
                onPressed: onBack ?? () => Navigator.maybePop(context),
              )
            : leading,

        actionsPadding: const EdgeInsets.only(right: 16),

        title: title ?? Text(""),

        actions: actions,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _BackButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _BackButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onPressed,
      icon: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: colorScheme.onSurface.withValues(alpha: 0.04),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.arrow_back_ios_new,
          size: 15,
          color: colorScheme.onSurface,
        ),
      ),
    );
  }
}
