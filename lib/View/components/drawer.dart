import 'package:flutter/material.dart';


class MyDrawer extends StatelessWidget {
  final ScrollController scrollController;

  /// Optional: pass a map of section keys so drawer can call Scrollable.ensureVisible.
  /// Example: {'about': aboutKey, 'skill': skillKey, ...}
  final Map<String, GlobalKey>? sectionKeys;

  /// Optional theme callbacks (from main/MyApp)
  final void Function(ThemeMode)? onThemeChanged;
  final ThemeMode? currentThemeMode;

  const MyDrawer({
    super.key,
    required this.scrollController,
    this.sectionKeys,
    this.onThemeChanged,
    this.currentThemeMode,
  });

  // sensible fallback offsets (if you don't use GlobalKeys)
  static const Map<String, double> _fallbackOffsets = {
    'about': 0,
    'skill': 1050,
    'project': 1750,
    'works': 2350,
    'contact': 3750,
  };

  Future<void> _scrollToSection(BuildContext context, String name) async {
    // 1) try GlobalKey -> Scrollable.ensureVisible (best)
    final key = sectionKeys != null ? sectionKeys![name] : null;
    if (key != null && key.currentContext != null) {
      await Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.0,
      );
      Navigator.of(context).maybePop();
      return;
    }

    // 2) fallback to animateTo using offsets (if available)
    final offset = _fallbackOffsets[name] ?? 0;
    try {
      await scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    } catch (_) {}
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final drawerWidth = screenWidth * (screenWidth > 900 ? 0.35 : 0.85);

    return Drawer(
      width: drawerWidth,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    (isDark ? Colors.grey[900]! : const Color(0xFF4756DF))
                        .withOpacity(0.9),
                    (isDark ? Colors.black : Colors.indigo).withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Avatar
                  Container(
                    width: 66,
                    height: 66,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/me.png',
                        fit: BoxFit.cover,
                        errorBuilder:
                            (c, e, s) => Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.white70,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Name + role
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sourav Sanyal',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Flutter Developer',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Close button
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: Icon(Icons.close, color: Colors.white),
                    tooltip: 'Close',
                  ),
                ],
              ),
            ),

            // Menu items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 6),
                children: [
                  const SizedBox(height: 6),
                  _buildListTile(
                    context,
                    Icons.person_outline,
                    'About',
                    'about',
                  ),
                  _buildListTile(context, Icons.star_border, 'Skill', 'skill'),
                  _buildListTile(
                    context,
                    Icons.work_outline,
                    'Project',
                    'project',
                  ),
                  _buildListTile(context, Icons.folder_open, 'Works', 'works'),
                  _buildListTile(
                    context,
                    Icons.mail_outline,
                    'Contact',
                    'contact',
                  ),

                  const Divider(height: 32, thickness: 0.8),

                  // Optional quick actions
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: Text(
                      'Quick Actions',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  _buildActionTile(
                    context,
                    icon: Icons.download_outlined,
                    title: 'Download CV',
                    subtitle: 'PDF',
                    onTap: () {
                      // TODO: hook your CV download logic here
                      Navigator.of(context).maybePop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Download not implemented'),
                        ),
                      );
                    },
                  ),
                  _buildActionTile(
                    context,
                    icon: Icons.email_outlined,
                    title: 'Hire Me',
                    subtitle: 'Send an email',
                    onTap: () {
                      Navigator.of(context).maybePop();
                      // open mailto or other logic
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Email action not implemented'),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  // Theme selector card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Card(
                      elevation: 0,
                      color: theme.cardColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.color_lens_outlined),
                            const SizedBox(width: 10),
                            Expanded(child: Text('Theme')),
                            PopupMenuButton<String>(
                              tooltip: 'Select theme',
                              onSelected: (v) {
                                if (onThemeChanged == null) {
                                  // not provided
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Theme callback not configured',
                                      ),
                                    ),
                                  );
                                  return;
                                }
                                switch (v) {
                                  case 'system':
                                    onThemeChanged!(ThemeMode.system);
                                    break;
                                  case 'light':
                                    onThemeChanged!(ThemeMode.light);
                                    break;
                                  case 'dark':
                                    onThemeChanged!(ThemeMode.dark);
                                    break;
                                }
                                Navigator.of(
                                  context,
                                ).maybePop(); // close drawer after select
                              },
                              itemBuilder:
                                  (_) => [
                                    PopupMenuItem(
                                      value: 'system',
                                      child: Text('System'),
                                    ),
                                    PopupMenuItem(
                                      value: 'light',
                                      child: Text('Light'),
                                    ),
                                    PopupMenuItem(
                                      value: 'dark',
                                      child: Text('Dark'),
                                    ),
                                  ],
                              child: Row(
                                children: [
                                  Text(
                                    currentThemeMode == ThemeMode.dark
                                        ? 'Dark'
                                        : (currentThemeMode == ThemeMode.light
                                            ? 'Light'
                                            : 'System'),
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.keyboard_arrow_down),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Social icons / footer actions
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        _socialButton(
                          context,
                          Icons.linked_camera,
                          'Portfolio',
                          () {
                            Navigator.of(context).maybePop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Open portfolio')),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        _socialButton(context, Icons.code, 'GitHub', () {
                          Navigator.of(context).maybePop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Open GitHub')),
                          );
                        }),
                        const SizedBox(width: 8),
                        _socialButton(context, Icons.message, 'LinkedIn', () {
                          Navigator.of(context).maybePop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Open LinkedIn')),
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 36),
                ],
              ),
            ),

            // Drawer footer
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '© ${DateTime.now().year} Sourav S.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).maybePop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Privacy not implemented'),
                        ),
                      );
                    },
                    child: const Text('Privacy'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context,
    IconData icon,
    String title,
    String keyName,
  ) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      visualDensity: const VisualDensity(vertical: -1),
      onTap: () => _scrollToSection(context, keyName.toLowerCase()),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      hoverColor: theme.primaryColor.withOpacity(0.06),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }

  Widget _buildActionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    );
  }

  Widget _socialButton(
    BuildContext context,
    IconData icon,
    String tooltip,
    VoidCallback onTap,
  ) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).cardColor,
          ),
          child: Icon(icon, size: 18),
        ),
      ),
    );
  }
}
