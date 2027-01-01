import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/trainee_bottom_nav.dart';
import '../data/models/practice_plan.dart';
import 'managers/vip_practices_view_model.dart';

/// Trainee Practice Details screen matching `design/screens/25-practice-details`.
class PracticeDetailsScreen extends ConsumerStatefulWidget {
  const PracticeDetailsScreen({
    super.key,
    required this.practiceId,
    this.initialPlan,
  });

  final String practiceId;
  final PracticePlan? initialPlan;

  @override
  ConsumerState<PracticeDetailsScreen> createState() =>
      _PracticeDetailsScreenState();
}

class _PracticeDetailsScreenState extends ConsumerState<PracticeDetailsScreen> {
  final Set<int> _checkedIndices = {};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final planAsync = ref.watch(practiceDetailProvider(widget.practiceId));
    final plan = planAsync.valueOrNull ?? widget.initialPlan;
    final markState = ref.watch(vipPracticesViewModelProvider);

    if (plan == null && planAsync.isLoading) {
      return const Scaffold(body: LoadingView());
    }
    if (plan == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l10n.noPracticesYet)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        shape: Border(
          bottom: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            onPressed: () => context.pop(),
            icon: const Icon(Symbols.arrow_back, size: 20),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${DateFormat.MMMd(locale).format(plan.scheduledDate)} · ${plan.trainerName}',
              style: textTheme.labelSmall,
            ),
            Text(
              plan.title,
              style: textTheme.headlineSmall,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      bottomNavigationBar: const TraineeBottomNav(currentIndex: 2, isVip: true),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    l10n.exercisesChecklist,
                    style: textTheme.labelMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    l10n.completedCounter(
                      _checkedIndices.length,
                      plan.exercises.length,
                    ),
                    style: textTheme.labelMedium?.copyWith(
                      color: AppSemanticColors.of(context).accentHighlight,
                    ),
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.gutterMd),
            for (var i = 0; i < plan.exercises.length; i++) ...[
              _ExerciseCard(
                exercise: plan.exercises[i],
                checked: _checkedIndices.contains(i),
                onToggle: () {
                  setState(() {
                    if (_checkedIndices.contains(i)) {
                      _checkedIndices.remove(i);
                    } else {
                      _checkedIndices.add(i);
                    }
                  });
                },
              ),
              const SizedBox(height: AppTheme.gutterMd),
            ],
            const SizedBox(height: AppTheme.gutterSm),
            ElSafyButton(
              label: plan.isDone ? l10n.markAsNotDone : l10n.markAsDone,
              icon: Symbols.check_circle,
              isLoading: markState is PracticeMarkSubmitting,
              onPressed: () => ref
                  .read(vipPracticesViewModelProvider.notifier)
                  .toggleDone(plan),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({
    required this.exercise,
    required this.checked,
    required this.onToggle,
  });

  final PracticeExercise exercise;
  final bool checked;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final hasValidVideo = exercise.videoUrl != null &&
        exercise.videoUrl!.isNotEmpty &&
        isValidHttpsVideoUrl(exercise.videoUrl);

    return ElSafyCard(
      onTap: onToggle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Checkbox(
                value: checked,
                activeColor: Theme.of(context).colorScheme.primary,
                checkColor: Theme.of(context).colorScheme.onPrimary,
                onChanged: (_) => onToggle(),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exercise.name, style: textTheme.titleMedium),
                    Text(
                      '${exercise.sets} ${l10n.setsLabel} · ${exercise.reps} ${l10n.repsLabel} · ${exercise.rest} ${l10n.restLabel}',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (exercise.notes.isNotEmpty) ...[
            const SizedBox(height: AppTheme.gutterXs),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 48),
              child: Text(exercise.notes, style: textTheme.bodySmall),
            ),
          ],
          if (hasValidVideo) ...[
            const SizedBox(height: AppTheme.gutterSm),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 48),
              child: ActionChip(
                avatar: Icon(
                  Symbols.play_circle,
                  size: 18,
                  color: AppSemanticColors.of(context).accentHighlight,
                ),
                label: Text(l10n.formVideo),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: exercise.videoUrl!));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(exercise.videoUrl!)),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
