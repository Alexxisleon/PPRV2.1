import 'package:flutter/material.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Text(
            'Instagram',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontFamily: 'cursive'),
          ),
          const Spacer(),
          const _TopBarIcon(icon: Icons.add_box_outlined),
          const SizedBox(width: 16),
          const _TopBarIcon(icon: Icons.favorite_border),
          const SizedBox(width: 16),
          const _TopBarIcon(icon: Icons.chat_bubble_outline),
        ],
      ),
    );
  }
}

class _TopBarIcon extends StatelessWidget {
  const _TopBarIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: 26);
  }
}
