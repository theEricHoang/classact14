import 'package:flutter/material.dart';
import 'package:classact14/services/fcm_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FCMService _fcmService = FCMService();
  String statusText = 'Waiting for a cloud message';
  String imagePath = 'assets/images/default.png';

  @override
  void initState() {
    super.initState();
    _fcmService.initialize(
      onData: (message) {
        setState(() {
          statusText = message.notification?.title ?? 'Payload received';
          imagePath = 'assets/images/${message.data['asset'] ?? 'default'}.png';
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ClassAct')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath, width: 200, height: 200),
            const SizedBox(height: 24),
            Text(statusText, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
