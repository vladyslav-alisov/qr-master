import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/features/create_qr/presentation/controllers/create_qr_controller.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/create_qr_form.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/create_qr_result_view.dart';

class CreateQrTab extends ConsumerStatefulWidget {
  const CreateQrTab({super.key});

  @override
  ConsumerState<CreateQrTab> createState() => _CreateQrTabState();
}

class _CreateQrTabState extends ConsumerState<CreateQrTab> {
  final TextEditingController _primaryController = TextEditingController();
  final TextEditingController _secondaryController = TextEditingController();
  final TextEditingController _tertiaryController = TextEditingController();

  @override
  void dispose() {
    _primaryController.dispose();
    _secondaryController.dispose();
    _tertiaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createQrControllerProvider);

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.025),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: state.hasGeneratedQr
            ? CreateQrResultView(
                key: const ValueKey('create-qr-result'),
                value: state.generatedValue!,
                isSaving: state.isSaving,
                isSaved: state.isSaved,
              )
            : CreateQrForm(
                key: const ValueKey('create-qr-form'),
                primaryController: _primaryController,
                secondaryController: _secondaryController,
                tertiaryController: _tertiaryController,
              ),
      ),
    );
  }
}
