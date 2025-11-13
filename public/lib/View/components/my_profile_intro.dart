import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sourav_project/Reposnive/responsive.dart';
import 'package:sourav_project/Utils/text_style.dart';


class MyProfileIntro extends StatelessWidget {
  const MyProfileIntro({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);
    final theme = Theme.of(context);
    final avatarSize = isMobile ? 140.0 : 220.0;

    // make card width responsive but bounded
    final screenW = MediaQuery.of(context).size.width;
    final cardWidth = isMobile ? screenW * 0.92 : min(screenW * 0.45, 520.0);

    // Primary highlight color (theme-aware)
    final accent = theme.colorScheme.primary;

    // Info text
    const introText =
        "I'm Sourav Sanyal Joy,\na Student &\nSpecializing in Flutter App Development and UI Design.";

    // Use Column for mobile to avoid horizontal overflow
    if (isMobile) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar
            Container(
              width: avatarSize,
              height: avatarSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 10,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/me.png',
                  fit: BoxFit.cover,
                  semanticLabel: 'Profile picture of Sourav Sanyal',
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: theme.dividerColor,
                      child: Icon(Icons.person, size: avatarSize * 0.6),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Info Card
            Container(
              width: cardWidth,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello!',
                    style: TextStyle(
                      fontSize: 32,
                      color: accent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    introText,
                    style: AppTextStyle.heebo20Norwhite.copyWith(
                      color: theme.textTheme.bodyLarge?.color,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Desktop / wider screens: use Row
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: Avatar
          Flexible(
            flex: 1,
            child: Center(
              child: Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/me.png',
                    fit: BoxFit.cover,
                    semanticLabel: 'Profile picture of Sourav Sanyal',
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: theme.dividerColor,
                        child: Icon(Icons.person, size: avatarSize * 0.6),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 28),

          // Right: Intro Card
          Flexible(
            flex: 1,
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: cardWidth),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello!',
                        style: TextStyle(
                          fontSize: 40,
                          color: accent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        introText,
                        style: AppTextStyle.heebo20Norwhite.copyWith(
                          color: theme.textTheme.bodyLarge?.color,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
