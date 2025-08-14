import 'package:flutter/material.dart';
import 'package:veilnet/veilnet.dart';

void main() {
  runApp(VeilNetApp());
}

class VeilNetApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VeilNet',
      theme: ThemeData.dark(),
      home: DecoyModeScreen(), // Показывает "Torrent Client"
    );
  }
}

class DecoyModeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("BitTorrent Client")),
      body: Column(
        children: [
          Text("Downloading: linux.iso"),
          LinearProgressIndicator(value: 0.7),
          ElevatedButton(
            onPressed: () => VeilNet.start(mode: "stealth"),
            child: Text("Connect (hidden)"),
          ),
        ],
      ),
    );
  }
}