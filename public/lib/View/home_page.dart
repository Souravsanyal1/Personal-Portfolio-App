import 'package:flutter/material.dart';

import '../Reposnive/responsive.dart';
import '../Utils/text_style.dart';
import 'components/about_me.dart';
import 'components/contact_form.dart';
import 'components/drawer.dart';
import 'components/footer.dart';
import 'components/my_profile_intro.dart';
import 'components/recent_projects.dart';
import 'components/recent_work_experiences.dart';
import 'components/social_icons.dart';
import 'components/top_bar.dart';
import 'components/top_skills.dart';

class HomePage extends StatelessWidget {
  final void Function(ThemeMode)? onThemeChanged;
  final ThemeMode themeMode;

  HomePage({
    Key? key,
    this.onThemeChanged,
    this.themeMode = ThemeMode.system,
  }) : super(key: key);

  // Create GlobalKeys for each section so TopBar/MyDrawer can scroll precisely
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey skillKey = GlobalKey();
  final GlobalKey projectKey = GlobalKey();
  final GlobalKey worksKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _globalKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      key: _globalKey,
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Sourav Sanyal', style: AppTextStyle.heebo26NorBlue.copyWith(color: theme.textTheme.titleLarge?.color)),
        backgroundColor: theme.appBarTheme.backgroundColor ?? theme.scaffoldBackgroundColor,
        toolbarHeight: 70,
        actions: [
          if (Responsive.isMobile(context)) ...[
            IconButton(
              onPressed: () => _globalKey.currentState?.openEndDrawer(),
              icon: Icon(Icons.menu, color: theme.iconTheme.color),
            ),
            _buildThemeMenu(context),
          ] else ...[
            TopBar(
              scrollController: _scrollController,
              aboutKey: aboutKey,
              skillKey: skillKey,
              projectKey: projectKey,
              worksKey: worksKey,
              contactKey: contactKey,
            ),

            const SizedBox(width: 12),
            _buildThemeMenu(context),
          ],
        ],
      ),
      endDrawer: Responsive.isMobile(context)
          ? MyDrawer(
        scrollController: _scrollController,
        sectionKeys: {
          'about': aboutKey,
          'skill': skillKey,
          'project': projectKey,
          'works': worksKey,
          'contact': contactKey,
        },
        onThemeChanged: onThemeChanged,
        currentThemeMode: themeMode,
      )
          : null,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  // Wrap each section with its corresponding key:
                  Container(key: aboutKey, child: MyProfileIntro()),
                  SizedBox(height: Responsive.isMobile(context) ? 40 : 0),
                  Container(key: skillKey, child: AboutMe()),
                  const SizedBox(height: 55),
                  Container(key: projectKey, child: TopSkills()),
                  const SizedBox(height: 55),
                  Container(child: RecentProject()),
                  const SizedBox(height: 55),
                  Container(child: RecentWorkExperiences()),
                  const SizedBox(height: 55),
                  Container(key: contactKey, child: ContactForm()),
                  const SizedBox(height: 55),
                  Footer(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
            const SocialIcons(),
          ],
        ),
      ),
    );
  }

  // Updated _buildThemeMenu with dynamic icon change based on themeMode
  Widget _buildThemeMenu(BuildContext context) {
    IconData icon;

    switch (themeMode) {
      case ThemeMode.light:
        icon = Icons.wb_sunny_outlined; // ☀️ Light
        break;
      case ThemeMode.dark:
        icon = Icons.nights_stay_outlined; // 🌙 Dark
        break;
      default:
        icon = Icons.brightness_auto_outlined; // 🌓 System
    }

    return PopupMenuButton<String>(
      icon: Icon(
        icon,
        color: Theme.of(context).iconTheme.color,
      ),
      onSelected: (value) {
        if (onThemeChanged == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Theme callback not configured')),
          );
          return;
        }

        if (value == 'system') onThemeChanged!(ThemeMode.system);
        if (value == 'light') onThemeChanged!(ThemeMode.light);
        if (value == 'dark') onThemeChanged!(ThemeMode.dark);
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'system', child: Text('System')),
        PopupMenuItem(value: 'light', child: Text('Light')),
        PopupMenuItem(value: 'dark', child: Text('Dark')),
      ],
    );
  }
}
