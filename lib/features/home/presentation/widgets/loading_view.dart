import 'package:flutter/material.dart';
import 'package:brastlewark/core/ui/widgets/app_loading.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const GnomeLoading(
      message: 'Cargando gnomos...',
    );
  }
}
