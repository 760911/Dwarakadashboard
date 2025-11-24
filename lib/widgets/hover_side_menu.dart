// widgets/hover_side_menu.dart
import 'dart:io';
import 'package:flutter/material.dart';

class HoverSideMenu extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onMenuSelect;

  const HoverSideMenu({
    super.key,
    required this.selectedIndex,
    required this.onMenuSelect,
  });

  @override
  State<HoverSideMenu> createState() => _HoverSideMenuState();
}

class _HoverSideMenuState extends State<HoverSideMenu> {
  bool _isHovered = false;

  // widths
  static const double collapsedWidth = 70;
  static const double expandedWidth = 240;

  final List<_MenuItemData> _items = [
    _MenuItemData(icon: Icons.grid_view_rounded, title: "Overview"),
    _MenuItemData(icon: Icons.receipt_long_outlined, title: "Tickets"),
    _MenuItemData(icon: Icons.event_available_outlined, title: "Events"),
    _MenuItemData(icon: Icons.person_outline, title: "Tenants"),
    _MenuItemData(icon: Icons.apartment_outlined, title: "Workspace", trailing: "+"),
    _MenuItemData(icon: Icons.book_outlined, title: "Bookings"),
    _MenuItemData(icon: Icons.alarm_on_outlined, title: "Remainders"),
    _MenuItemData(icon: Icons.insert_chart_outlined, title: "Reports"),
    _MenuItemData(icon: Icons.help_outline, title: "Help"),
  ];

  @override
  Widget build(BuildContext context) {
    final bool expanded = _isHovered;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: expanded ? expandedWidth : collapsedWidth,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFFF8F8F8), // sidebar background (light gray)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------- BLACK LOGO HEADER ----------
            Container(
              width: double.infinity,
              color: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Using uploaded file path as logo image
                  // DEV NOTE: path provided by you
                  // Replace with Image.asset('assets/...') in production if desired
                  SizedBox(
                    width: 36,
                    height: 36,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.file(
                        File('/mnt/data/e5b43507-3cf5-4e65-87c2-73927c889d24.png'),
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const SizedBox(),
                      ),
                    ),
                  ),
                  if (expanded) ...[
                    const SizedBox(width: 10),
                    const Text(
                      "THE HEADQUARTERS",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        height: 1.05,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ---------- MENU ITEMS ----------
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _items.length,
                itemBuilder: (context, i) {
                  // Make a visual divider at the same place as screenshot between Bookings and Remainders
                  if (i == 6) {
                    // show divider before index 6 (Remainders)
                    return Column(
                      children: [
                        _buildMenuTile(context, 5, expanded),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                          child: _buildDottedDivider(expanded),
                        ),
                        _buildMenuTile(context, 6, expanded),
                      ],
                    );
                  }

                  // normal tiles except when handled above or previous index
                  if (i == 5) return _buildMenuTile(context, 5, expanded);
                  if (i > 6) return _buildMenuTile(context, i, expanded);
                  if (i < 5) return _buildMenuTile(context, i, expanded);

                  // fallback
                  return const SizedBox.shrink();
                },
              ),
            ),

            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context, int index, bool expanded) {
    final item = _items[index];
    final bool isSelected = widget.selectedIndex == index;

    return Tooltip(
      message: expanded ? '' : item.title,
      waitDuration: const Duration(milliseconds: 300),
      child: InkWell(
        onTap: () => widget.onMenuSelect(index),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.03),
                      offset: const Offset(0, 2),
                      blurRadius: 6,
                    )
                  ]
                : null,
          ),
          child: Row(
            children: [
              Icon(
                item.icon,
                size: 22,
                color: isSelected ? Colors.black : Colors.grey[600],
              ),
              if (expanded) ...[
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 15,
                      color: isSelected ? Colors.black : Colors.grey[700],
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
                if (item.trailing != null)
                  Text(
                    item.trailing!,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // a simple dotted divider imitation using small dots - scales with expanded state
  Widget _buildDottedDivider(bool expanded) {
    final int dotCount = expanded ? 18 : 6;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(dotCount, (i) {
        return Container(
          width: 6,
          height: 3,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: const Color(0xFF4DA3E8), // light blue color for divider
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}

class _MenuItemData {
  final IconData icon;
  final String title;
  final String? trailing;
  const _MenuItemData({required this.icon, required this.title, this.trailing});
}
