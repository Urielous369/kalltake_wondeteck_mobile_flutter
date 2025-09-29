import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/show_link_controller.dart';

class ShowLinkView extends GetView<ShowLinkController> {
  const ShowLinkView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShowLinkView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'ShowLinkView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
