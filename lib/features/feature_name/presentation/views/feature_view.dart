import 'package:flutter/material.dart';

class FeatureView extends StatelessWidget {
  const FeatureView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feature View'),
      ),
      body: const Center(
        child: Text('This is the feature view'),
      ),
    );
  }
}
