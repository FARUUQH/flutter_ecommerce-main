import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/pages/account_page.dart';
import 'package:flutter_ecommerce/pages/feed_page.dart';
import 'package:flutter_ecommerce/pages/forbidden_page.dart';
import 'package:flutter_ecommerce/pages/home_page.dart';
import 'package:flutter_ecommerce/pages/mail_page.dart';
import 'package:flutter_ecommerce/providers/navigation_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainPage extends ConsumerWidget {
  const MainPage({super.key});

  static const List<Widget> _pages = [
    HomePage(),
    FeedPage(),
    MailPage(),
    ForbiddenPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedNavIndexProvider);

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        indicatorColor: Colors.transparent,
        backgroundColor: Colors.white,
        onDestinationSelected: (index) {
          ref.read(selectedNavIndexProvider.notifier).state = index;
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
            selectedIcon: Icon(Icons.home),
          ),
          NavigationDestination(
            icon: Icon(Icons.feed_outlined),
            label: 'Feed',
            selectedIcon: Icon(Icons.feed),
          ),
          NavigationDestination(
            icon: Icon(Icons.mail_outlined),
            label: 'Mail',
            selectedIcon: Icon(Icons.mail),
          ),
          NavigationDestination(
            icon: Icon(Icons.dangerous_outlined),
            label: 'Forbidden',
            selectedIcon: Icon(Icons.dangerous),
          ),
          NavigationDestination(
            icon: Icon(Icons.person_2_outlined),
            label: 'Account',
            selectedIcon: Icon(Icons.person_2),
          ),
        ],
        
      ),
    );
  }
}
