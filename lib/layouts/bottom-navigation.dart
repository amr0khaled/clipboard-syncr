import 'package:flutter/material.dart';

class BottomNavigation extends StatelessWidget {
  BottomNavigation(
      {super.key,
      required this.dests,
      required this.index,
      required this.onDestinationSelected});
  final List<String> dests;
  final void Function(int) onDestinationSelected;
  int index;

  List<Widget> icons = [
    const Icon(Icons.key),
    const Icon(Icons.build),
    const Icon(Icons.mp),
    const Icon(Icons.hd),
  ];

  List<NavigationDestination> _dests() {
    return List.generate(4, (i) {
      return NavigationDestination(
        label: dests[i],
        icon: icons[i],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: index,
      destinations: _dests(),
      backgroundColor: Colors.black38,
      onDestinationSelected: onDestinationSelected,
    );
  }
}
