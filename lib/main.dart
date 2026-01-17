import 'dart:async';

import 'package:flutter/material.dart';
import 'package:stac/stac.dart';

void main() async {
  await Stac.initialize(actionParsers: const [StacShareActionParser()]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple, brightness: .dark),
      ),
      home: const MyPage(url: 'https://rwaytk.com/api/stac/home.json'),
    );
  }
}

class MyPage extends StatelessWidget {
  const MyPage({super.key, required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Stac.fromNetwork(
      context: context,
      request: .new(url: url),
      loadingWidget: (context) => Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      ),
      errorWidget: (context, error) => Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Error')),
      ),
    );
  }
}

class StacShareActionParser implements StacActionParser<Map<String, dynamic>> {
  const StacShareActionParser();

  @override
  String get actionType => 'startPage';

  @override
  FutureOr<dynamic> onCall(BuildContext context, data) async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MyPage(url: data['url'])),
    );
  }

  @override
  Map<String, dynamic> getModel(Map<String, dynamic> json) {
    return json;
  }
}
