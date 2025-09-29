//author : Patrick AMOUSSOU - Suntech - Intram
import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/app_export.dart';


class LoadingWidget extends StatelessWidget {
  String text;

  LoadingWidget({this.text = ""});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        children: [
          SizedBox(
            width: size.width * 0.03,
            height: size.width * 0.03,
            child: CircularProgressIndicator(
              color: ColorConstant.gray30001,
            ),
          ),
          SizedBox(
            width: size.width * 0.04,
          ),
          Text(
            text,
            style: TextStyle(fontSize: size.width * 0.04),
          )
        ],
      ),
    );
  }
}
