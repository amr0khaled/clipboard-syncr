import 'dart:async';

import 'package:clipboard_syncr/back-ports/discovery.dart';
import 'package:clipboard_syncr/layouts/bottom-navigation.dart';
import 'package:clipboard_syncr/screens/discovery.dart';
import 'package:clipboard_syncr/screens/listen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const android = AndroidInitializationSettings('ic_notification');
  const linux =
      LinuxInitializationSettings(defaultActionName: 'linux_notification');
  const settings = InitializationSettings(android: android, linux: linux);
  await flutterLocalNotificationsPlugin.initialize(settings);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clipboard SyncR',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Clipboard SyncR'),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  int _counter = 0;
  int screenIndex = 0;
  List<Widget> pages = [const DiscoveryUi(), const ListenUi()];

  List<String> labels = ["Discovery", "Listen", '3', '4'];

  void _incrementCounter() {
    flutterLocalNotificationsPlugin.show(
        _counter,
        "Test",
        "",
        const NotificationDetails(
            android: AndroidNotificationDetails('local_chaneel', 'Local',
                channelDescription: 'only',
                importance: Importance.max,
                priority: Priority.high)));
    setState(() => _counter++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: pages[screenIndex],
      bottomNavigationBar: BottomNavigation(
        dests: labels,
        index: screenIndex,
        onDestinationSelected: (e) => setState(() => screenIndex = e),
      ),
    );
  }
}
