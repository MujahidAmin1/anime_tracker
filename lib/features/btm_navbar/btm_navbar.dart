import 'package:anime_tracker/features/ongoing_seasons/view/ongoing_view.dart';
import 'package:anime_tracker/features/upcoming/view/upcoming_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class BtmNavbar extends ConsumerWidget {
  const BtmNavbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var currentScreen = ref.watch(currentScreenProvider);
    List<Widget> screens = [
     OngoingAnimeView(),
     UpcomingAnimeView(),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Anime Tracker')),
      body: IndexedStack(
        index: currentScreen,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentScreen ?? 0,
        onDestinationSelected: (value) {
          navigateTo(ref, value);
        },
        destinations: [
           const NavigationDestination(
            selectedIcon: Icon(Icons.run_circle_outlined),
            icon: Icon(Icons.run_circle),
            label: 'Ongoing',
          ),
           const NavigationDestination(
            selectedIcon: Icon(Icons.policy_outlined),
            icon: Icon(Icons.phone_forwarded),
            label: 'Upcoming',
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.search_outlined),
            icon: Icon(Icons.search),
            label: 'Search',
          ),
        ]
        ),
    );
  }
}


var currentScreenProvider = StateProvider.autoDispose<int?>(
 (ref) => 0
);

void navigateTo(WidgetRef ref, int screen) {
  if (screen != ref.watch(currentScreenProvider)) {
    ref.read(currentScreenProvider.notifier).state = screen;
  }
}

