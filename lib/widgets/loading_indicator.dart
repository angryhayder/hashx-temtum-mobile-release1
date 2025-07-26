import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 25,
        height: 25,
        child: Platform.isIOS
            ? const CupertinoActivityIndicator(color: Colors.white)
            : const CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}
