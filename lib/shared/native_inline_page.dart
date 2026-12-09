import 'package:flutter/material.dart';

class NativeInlinePage extends StatelessWidget {
  final double height;
  const NativeInlinePage(this.height, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: const SizedBox.shrink(),
    );
  }
}
