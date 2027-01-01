import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import 'managers/trainers_management_view_model.dart';
import 'widgets/trainer_card.dart';

/// Admin trainers management screen matching `design/screens/09-trainers-management`.
class TrainersManagementScreen extends ConsumerStatefulWidget {
  const TrainersManagementScreen({super.key});

  @override
  ConsumerState<TrainersManagementScreen> createState() =>
      _TrainersManagementScreenState();
}

class _TrainersManagementScreenState
    extends ConsumerState<TrainersManagementScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _createTrainer() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(trainersManagementViewModelProvider.notifier).createTrainer(
          name: _nameCtrl.text,
          email: _emailCtrl.text,
          phone: _phoneCtrl.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final trainersAsync = ref.watch(trainersListProvider);
    final actionState = ref.watch(trainersManagementViewModelProvider);

    ref.listen(trainersManagementViewModelProvider, (prev, next) {
      if (next is TrainersActionSuccess && next.temporaryPassword != null) {
        _nameCtrl.clear();
        _emailCtrl.clear();
        _phoneCtrl.clear();
        final temp = next.temporaryPassword!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.trainerCreated}: $temp'),
            action: SnackBarAction(
              label: l10n.copy,
              onPressed: () => Clipboard.setData(ClipboardData(text: temp)),
            ),
          ),
        );
        ref.read(trainersManagementViewModelProvider.notifier).resetState();
      } else if (next is TrainersActionError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.message)),
        );
      }
    });

    final activeCount = trainersAsync.valueOrNull
            ?.where((t) => t.active)
            .length ??
        0;

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(RouteNames.adminDashboard);
              }
            },
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Text(l10n.trainersTitle, style: textTheme.headlineSmall),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.pageMargin),
            child: Center(
              child: Text(
                l10n.activeCount(activeCount),
                style: textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 4),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            trainersAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: AppTheme.gutterXl),
                child: LoadingView(),
              ),
              error: (err, _) => ErrorView(
                message: l10n.errorGeneric,
                onRetry: () => ref.invalidate(trainersListProvider),
                retryLabel: l10n.retry,
              ),
              data: (trainers) {
                if (trainers.isEmpty) {
                  return EmptyView(
                    title: l10n.noTrainersYet,
                    icon: Symbols.badge,
                  );
                }
                return Column(
                  children: [
                    for (final trainer in trainers) ...[
                      TrainerCard(
                        trainer: trainer,
                        onToggleActive: () => ref
                            .read(trainersManagementViewModelProvider.notifier)
                            .toggleTrainerActive(trainer),
                      ),
                      const SizedBox(height: AppTheme.gutterMd),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyCard(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.addTrainer, style: textTheme.titleLarge),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(l10n.fullName, style: textTheme.labelMedium),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(
                      controller: _nameCtrl,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.errorRequiredField
                          : null,
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(l10n.emailAddress, style: textTheme.labelMedium),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => (v == null || !v.contains('@'))
                          ? l10n.errorRequiredField
                          : null,
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(l10n.phoneNumber, style: textTheme.labelMedium),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(
                      controller: _phoneCtrl,
                      keyboardType: TextInputType.phone,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.errorRequiredField
                          : null,
                    ),
                    const SizedBox(height: AppTheme.gutterLg),
                    ElSafyButton(
                      label: l10n.createTrainerAccount,
                      icon: Symbols.person_add,
                      isLoading: actionState is TrainersActionSubmitting,
                      onPressed: _createTrainer,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
