import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../quiz/presentation/pages/landing_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: const LandingPage(), // Reuse LandingPage content for the dashboard
    );
  }
}
