import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../../auth/data/models/app_user.dart';
import '../../auth/data/models/user_role.dart';
import '../../subscriptions/views/managers/trainees_list_view_model.dart';
import 'managers/practice_builder_view_model.dart';
import 'widgets/exercise_editor_card.dart';

/// Trainer Practice Builder screen matching `design/screens/20-practice-builder`.
class PracticeBuilderScreen extends ConsumerStatefulWidget {
  const PracticeBuilderScreen({super.key});

  @override
  ConsumerState<PracticeBuilderScreen> createState() =>
      _PracticeBuilderScreenState();
}

class _PracticeBuilderScreenState extends ConsumerState<PracticeBuilderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final Set<String> _selectedIds = {};
  DateTime _scheduledDate = DateTime.now();
  final List<ExerciseDraft> _drafts = [ExerciseDraft()];

  @override
  void dispose() {
    _titleCtrl.dispose();
    for (final d in _drafts) {
      d.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _scheduledDate,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _scheduledDate = picked);
    }
  }

  Future<void> _submit(List<AppUser> vipTrainees) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final selected =
        vipTrainees.where((t) => _selectedIds.contains(t.uid)).toList();
    await ref.read(practiceBuilderViewModelProvider.notifier).sendPractice(
          trainees: selected,
          title: _titleCtrl.text,
          scheduledDate: _scheduledDate,
          exercises: _drafts.map((d) => d.toModel()).toList(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final trainees = ref.watch(allTraineesProvider).valueOrNull ?? const [];
    final vipTrainees =
        trainees.where((t) => t.active && t.level == TraineeLevel.vip).toList();
    final actionState = ref.watch(practiceBuilderViewModelProvider);

    ref.listen(practiceBuilderViewModelProvider, (prev, next) {
      if (next is PracticeBuilderSuccess) {
        ref.read(practiceBuilderViewModelProvider.notifier).reset();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.practiceSentMsg)),
        );
        context.pop();
      } else if (next is PracticeBuilderError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.message)),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () => context.pop(),
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Text(l10n.practiceBuilderTitle, style: textTheme.headlineSmall),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.pageMargin),
            child: Center(child: StatusBadge(label: l10n.levelVip)),
          ),
        ],
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 2),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            children: [
              Text(l10n.selectVipTrainees, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              if (vipTrainees.isEmpty)
                Text(l10n.noVipTrainees, style: textTheme.bodySmall)
              else
                Wrap(
                  spacing: AppTheme.gutterSm,
                  runSpacing: AppTheme.gutterXs,
                  children: [
                    for (final t in vipTrainees)
                      FilterChip(
                        label: Text(t.name),
                        selected: _selectedIds.contains(t.uid),
                        selectedColor: scheme.primary,
                        labelStyle: textTheme.labelMedium?.copyWith(
                          color: _selectedIds.contains(t.uid)
                              ? scheme.onPrimary
                              : scheme.onSurface,
                        ),
                        checkmarkColor: scheme.onPrimary,
                        shape: const StadiumBorder(),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedIds.add(t.uid);
                            } else {
                              _selectedIds.remove(t.uid);
                            }
                          });
                        },
                      ),
                  ],
                ),
              const SizedBox(height: AppTheme.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.practiceTitleLabel,
                          style: textTheme.labelMedium,
                        ),
                        const SizedBox(height: AppTheme.gutterXs),
                        TextFormField(
                          controller: _titleCtrl,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? l10n.errorRequiredField
                              : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.scheduledDateLabel,
                          style: textTheme.labelMedium,
                        ),
                        const SizedBox(height: AppTheme.gutterXs),
                        OutlinedButton.icon(
                          onPressed: _pickDate,
                          icon: const Icon(Symbols.calendar_today, size: 16),
                          label: Text(DateFormat.yMMMd(locale).format(_scheduledDate)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterLg),
              for (var i = 0; i < _drafts.length; i++) ...[
                ExerciseEditorCard(
                  index: i,
                  draft: _drafts[i],
                  onRemove: _drafts.length > 1
                      ? () => setState(() {
                            final removed = _drafts.removeAt(i);
                            removed.dispose();
                          })
                      : null,
                ),
                const SizedBox(height: AppTheme.gutterMd),
              ],
              OutlinedButton.icon(
                onPressed: () => setState(() => _drafts.add(ExerciseDraft())),
                icon: const Icon(Symbols.add),
                label: Text(l10n.addExercise),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              ElSafyButton(
                label: l10n.sendPractice,
                icon: Symbols.send,
                isLoading: actionState is PracticeBuilderSubmitting,
                onPressed: () => _submit(vipTrainees),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
