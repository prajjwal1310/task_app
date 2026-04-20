import 'package:di_practice/framework/controller/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SwitchCode extends ConsumerWidget {
  const SwitchCode({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeController = ref.watch(homeProviderController);

    return Switch(
      value: homeController.isCompleted,
      onChanged: (value) {
        homeController.toggleSwitch();
      },
    );
  }
}
