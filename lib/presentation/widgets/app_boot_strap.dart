import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_chat_batepapo/core/providers/firebase_providers.dart';
import 'package:projeto_chat_batepapo/presentation/controllers/auth_controller.dart'
    hide authUserProvider;
import 'package:projeto_chat_batepapo/presentation/pages/enter_name_page.dart';

class AppBootStrap extends ConsumerWidget {
  const AppBootStrap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(autoLoginProvider);
    final authAsync = ref.watch(authUserProvider);

    return authAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text(e.toString()))),
      data: (user) {
        if (user == null) {
          return const SizedBox();
        }
        return const EnterNamepage();
      },
    );
  }
}
