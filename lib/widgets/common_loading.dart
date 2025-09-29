// ignore_for_file: must_be_immutable


import 'package:flutter/material.dart';


class CommonLoading extends StatelessWidget {

  double? height;
  double? width;
  CommonLoading(this.width, this.height);

  @override
  Widget build(BuildContext context) {
    return _buildImageView();
  }

  Widget _buildImageView() {
    return  Container(
      height: height,
      width: width,
      child: LinearProgressIndicator(
        color: Colors.grey.shade200,
        backgroundColor: Colors.white,
      ),
    );
  }
}
