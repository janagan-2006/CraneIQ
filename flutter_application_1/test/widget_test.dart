import 'package:flutter/material.dart';

// Mock versions of your main classes for testing
class MockCraneIQApp extends StatelessWidget {
  const MockCraneIQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CraneIQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const MockAuthScreen(),
    );
  }
}

class MockAuthScreen extends StatelessWidget {
  const MockAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('CraneIQ Authentication',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Login to Dashboard'),
                ),
              ],
            ),
          ),
          // Mock professional bot
          Positioned(
            bottom: 20,
            right: 20,
            child: FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.chat),
            ),
          ),
        ],
      ),
    );
  }
}

class MockDashboard extends StatelessWidget {
  const MockDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CraneIQ Dashboard'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      drawer: const Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Text('CraneIQ Navigation'),
            ),
            ListTile(title: Text('Dashboard')),
            ListTile(title: Text('Machine Management')),
            ListTile(title: Text('Monitoring')),
            ListTile(title: Text('Reports')),
            ListTile(title: Text('Settings')),
          ],
        ),
      ),
      body: const Center(child: Text('Dashboard Overview')),
    );
  }
}