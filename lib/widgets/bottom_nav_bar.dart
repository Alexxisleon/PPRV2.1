import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    const items = [
      Icons.home_filled,
      Icons.search,
      Icons.smart_display_outlined,
      Icons.add_box_outlined,
    ];

    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var index = 0; index < items.length; index++)
              GestureDetector(
                onTap: () => onSelected(index),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    items[index],
                    size: 28,
                    color: selectedIndex == index
                        ? Colors.black
                        : Colors.black87,
                  ),
                ),
              ),
            GestureDetector(
              key: const Key('profile_nav_item'),
              onTap: () => onSelected(4),
              behavior: HitTestBehavior.opaque,
              child: Container(
                key: const Key('profile_nav_container'),
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selectedIndex == 4
                        ? Colors.black
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: const CircleAvatar(
                  backgroundColor: Color(0xFFE1306C),
                  child: Text(
                    'C',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
