
import 'package:flutter/material.dart';
import 'widgets/home_content.dart';
import '../../navigation/bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return const MobileHome();
          } else if (constraints.maxWidth < 1024) {
            return const TabletHome();
          } else {
            return const DesktopHome();
          }
        },
      ),
    );
  }
}

class MobileHome extends StatelessWidget {
  const MobileHome({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: HomeContent(isGrid: false),
      ),
    );
  }
}

class TabletHome extends StatelessWidget {
  const TabletHome({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 24),
        child: HomeContent(isGrid: true, crossAxisCount: 2),
      ),
    );
  }
}

class DesktopHome extends StatelessWidget {
  const DesktopHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: const SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 60, vertical: 32),
          child: HomeContent(isGrid: true, crossAxisCount: 3),
        ),
      ),
    );
  }
}
