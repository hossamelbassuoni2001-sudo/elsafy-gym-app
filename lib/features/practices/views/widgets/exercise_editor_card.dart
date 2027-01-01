import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../data/models/practice_plan.dart';

/// Mutable form holder for one exercise row in [PracticeBuilderScreen].
class ExerciseDraft {
  final nameCtrl = TextEditingController();
  final setsCtrl = TextEditingController(text: '4');
  final repsCtrl = TextEditingController(text: '10');
  final restCtrl = TextEditingController(text: '60s');
  final notesCtrl = TextEditingController();
  final videoCtrl = TextEditingController();

  PracticeExercise toModel() {
    final video = videoCtrl.text.trim();
    return PracticeExercise(
      name: nameCtrl.text.trim(),
      sets: CurrencyFormatter.parseInt(setsCtrl.text) ?? 3,
      reps: repsCtrl.text.trim().isEmpty ? '10' : repsCtrl.text.trim(),
      rest: restCtrl.text.trim().isEmpty ? '60s' : restCtrl.text.trim(),
      notes: notesCtrl.text.trim(),
      videoUrl: video.isEmpty ? null : video,
    );
  }

  void dispose() {
    nameCtrl.dispose();
    setsCtrl.dispose();
    repsCtrl.dispose();
    restCtrl.dispose();
    notesCtrl.dispose();
    videoCtrl.dispose();
  }
}

class ExerciseEditorCard extends StatelessWidget {
  const ExerciseEditorCard({
    super.key,
    required this.index,
    required this.draft,
    this.onRemove,
  });

  final int index;
  final ExerciseDraft draft;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    return ElSafyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.exerciseNumber(index + 1), style: textTheme.titleMedium),
              if (onRemove != null)
                IconButton(
                  onPressed: onRemove,
                  icon: Icon(
                    Symbols.delete,
                    color: AppSemanticColors.of(context).danger,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppTheme.gutterSm),
          Text(l10n.exerciseNameLabel, style: textTheme.labelSmall),
          const SizedBox(height: AppTheme.gutterXs),
          TextFormField(
            controller: draft.nameCtrl,
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? l10n.errorRequiredField : null,
          ),
          const SizedBox(height: AppTheme.gutterSm),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.setsLabel, style: textTheme.labelSmall),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(
                      controller: draft.setsCtrl,
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.gutterSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.repsLabel, style: textTheme.labelSmall),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(controller: draft.repsCtrl),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.gutterSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.restLabel, style: textTheme.labelSmall),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(controller: draft.restCtrl),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.gutterSm),
          Text(l10n.coachingNotesLabel, style: textTheme.labelSmall),
          const SizedBox(height: AppTheme.gutterXs),
          TextFormField(controller: draft.notesCtrl),
          const SizedBox(height: AppTheme.gutterSm),
          Text(l10n.videoLinkLabel, style: textTheme.labelSmall),
          const SizedBox(height: AppTheme.gutterXs),
          TextFormField(
            controller: draft.videoCtrl,
            keyboardType: TextInputType.url,
            validator: (v) =>
                isValidHttpsVideoUrl(v) ? null : l10n.invalidHttpsUrl,
            decoration: const InputDecoration(
              hintText: 'https://...',
            ),
          ),
        ],
      ),
    );
  }
}
