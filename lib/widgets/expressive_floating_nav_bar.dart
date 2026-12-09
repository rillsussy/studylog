import 'package:flutter/material.dart';

import '../motion/motion_tokens.dart';
import '../motion/motion_widgets.dart';
import '../theme/app_theme.dart';

/// Floating, compact Material 3 Expressive bottom navigation bar dengan pil meluncur halus.
class ExpressiveFloatingNavBar extends StatelessWidget {
  static const double barHeight = 58;
  static const double fabBottomPadding = 74;
  static const double scrollBottomPadding = 112;
  static const double scrollBottomPaddingWithFab = 164;

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const ExpressiveFloatingNavBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  static const _destinations = <_NavItem>[
    _NavItem(
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
    ),
    _NavItem(
      label: 'Catatan',
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book,
    ),
    _NavItem(
      label: 'Jadwal',
      icon: Icons.calendar_today_outlined,
      selectedIcon: Icons.calendar_today,
    ),
    _NavItem(
      label: 'Profil',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeBgColor = isDark ? AppTheme.crimson : AppTheme.charcoal;
    final clampedIndex = selectedIndex.clamp(0, _destinations.length - 1);
    final alignX = -1.0 + (clampedIndex / (_destinations.length - 1)) * 2.0;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Center(
          heightFactor: 1.0,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Container(
              height: barHeight,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isDark
                    ? cs.surfaceContainerHigh
                    : cs.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.32 : 0.10),
                    blurRadius: isDark ? 22 : 20,
                    offset: Offset(0, isDark ? 8 : 6),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  AnimatedAlign(
                    alignment: Alignment(alignX, 0),
                    duration: AppMotion.duration(
                      context,
                      AppMotion.navGlideDuration,
                    ),
                    curve: AppMotion.travel,
                    child: FractionallySizedBox(
                      widthFactor: 1 / _destinations.length,
                      heightFactor: 1.0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: activeBgColor,
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      for (var i = 0; i < _destinations.length; i++)
                        Expanded(
                          child: _FloatingNavTab(
                            item: _destinations[i],
                            isSelected: selectedIndex == i,
                            textTheme: tt,
                            inactiveColor: cs.onSurfaceVariant,
                            onTap: () => onDestinationSelected(i),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}

class _FloatingNavTab extends StatelessWidget {
  final _NavItem item;
  final bool isSelected;
  final TextTheme textTheme;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _FloatingNavTab({
    required this.item,
    required this.isSelected,
    required this.textTheme,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final targetColor = isSelected ? AppTheme.offWhite : inactiveColor;
    final colorDuration = AppMotion.duration(
      context,
      AppMotion.navGlideDuration,
    );

    return PressableScale(
      child: Semantics(
        button: true,
        selected: isSelected,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: onTap,
            child: TweenAnimationBuilder<Color?>(
              tween: ColorTween(end: targetColor),
              duration: colorDuration,
              curve: AppMotion.open,
              builder: (context, animatedColor, _) {
                final contentColor = animatedColor ?? targetColor;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isSelected ? item.selectedIcon : item.icon,
                        size: 20,
                        color: contentColor,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelSmall?.copyWith(
                          fontSize: 10.5,
                          height: 1.1,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: contentColor,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
