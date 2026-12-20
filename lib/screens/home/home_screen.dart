import 'package:flutter/material.dart';

import '../../widgets/common/brand_title.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const BrandTitle()),
    );
  }
}
