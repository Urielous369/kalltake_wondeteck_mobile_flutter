import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class RouteMapWebScreen extends StatefulWidget {
  final double latitude;
  final double longitude;

  RouteMapWebScreen({required this.latitude, required this.longitude});

  @override
  State<RouteMapWebScreen> createState() => _RouteMapWebScreenState();
}

class _RouteMapWebScreenState extends State<RouteMapWebScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    
    
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://www.google.com/maps/dir/?api=1&destination=${widget.latitude},${widget.longitude}'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Itinéraire vers le client'),
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}