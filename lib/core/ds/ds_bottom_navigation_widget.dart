import 'package:flutter/material.dart';

class DsBottomNavigationWidget extends StatelessWidget {
  const DsBottomNavigationWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });
  final int currentIndex;
  final Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      elevation: 8,
      color: Colors.white,
      child: SizedBox(
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomBarItem(icon: Icons.home, label: 'Feed', index: 0),
            _buildBottomBarItem(icon: Icons.search, label: 'Search', index: 1),
            const SizedBox(width: 48),
            _buildBottomBarItem(
                icon: Icons.favorite, label: 'Favorito', index: 3),
            _buildBottomBarItem(icon: Icons.person, label: 'Perfil', index: 4),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBarItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = currentIndex == index;
    final Color selectedColor = Colors.grey[900]!;
    const Color unselectedColor = Colors.grey;

    return InkWell(
      onTap: () => onTap(index),
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? selectedColor : unselectedColor,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w400,
                color: isSelected ? selectedColor : unselectedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
