import 'package:flutter/material.dart';
import 'package:sourav_project/Reposnive/responsive.dart';
import 'package:sourav_project/Utils/text_style.dart';


class TopBar extends StatelessWidget {
  final ScrollController scrollController;

  final GlobalKey aboutKey;
  final GlobalKey skillKey;
  final GlobalKey projectKey;
  final GlobalKey worksKey;
  final GlobalKey contactKey;

  const TopBar({
    super.key,
    required this.scrollController,
    required this.aboutKey,
    required this.skillKey,
    required this.projectKey,
    required this.worksKey,
    required this.contactKey,
  });

  Future<void> scrollTo(GlobalKey key, bool isMobile, BuildContext context) async {
    // Close drawer if mobile
    if (isMobile) Navigator.pop(context);

    await Scrollable.ensureVisible(
      key.currentContext!,
      duration: Duration(milliseconds: isMobile ? 800 : 500),
      curve: Curves.easeInOut,
      alignment: 0.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return isMobile
        ? Column(
      children: _menuItems(context, isMobile),
    )
        : Row(
      children: _menuItems(context, isMobile),
    );
  }

  List<Widget> _menuItems(BuildContext context, bool isMobile) {
    return [
      _item("About", aboutKey, context, isMobile),
      _item("Skill", skillKey, context, isMobile),
      _item("Project", projectKey, context, isMobile),
      _item("Works", worksKey, context, isMobile),
      _item("Contact", contactKey, context, isMobile),
    ];
  }

  Widget _item(String title, GlobalKey key, BuildContext context, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: isMobile ? 20 : 0),
      child: TextButton(
        onPressed: () => scrollTo(key, isMobile, context),
        child: Text(title, style: AppTextStyle.heebo20NorBlue),
      ),
    );
  }
}
