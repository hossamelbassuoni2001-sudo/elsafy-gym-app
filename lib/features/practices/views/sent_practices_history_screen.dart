import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import 'managers/practice_builder_view_model.dart';

/// Trainer Sent Practices History screen matching `design/screens/21-sent-practices-history`.
class SentPracticesHistoryScreen extends ConsumerWidget {
  const SentPracticesHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final sentAsync = ref.watch(sentPracticesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
              ),
              child: const Icon(
                Icons.fitness_center_rounded,
                size: 18,
                color: AppColors.onAccent,
              ),
            ),
            const SizedBox(width: AppTheme.gutterSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.roleTrainer, style: textTheme.labelSmall),
                  Text(
                    l10n.sentPracticesTitle,
                    style: textTheme.headlineSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            children: [
              ElSafyButton(
                label: l10n.buildNewPractice,
                icon: Icons.add_rounded,
                onPressed: () => context.push(RouteNames.trainerPracticeBuilder),
              ),
              const SizedBox(height: AppTheme.gutterLg),
              Expanded(
                child: sentAsync.when(
                  loading: () => const LoadingView(),
                  error: (err, _) => ErrorView(
                    message: l10n.errorGeneric,
                    onRetry: () => ref.invalidate(sentPracticesProvider),
                    retryLabel: l10n.retry,
                  ),
                  data: (practices) {
                    if (practices.isEmpty) {
                      return EmptyView(
                        title: l10n.noSentPractices,
                        icon: Icons.fitness_center_outlined,
                      );
                    }
                    return ListView.separated(
                      itemCount: practices.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppTheme.gutterMd),
                      itemBuilder: (context, index) {
                        final p = practices[index];
                        return ElSafyCard(
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p.title,
                                      style: textTheme.titleMedium,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      '${p.traineeName} · ${DateFormat.yMMMd(locale).format(p.scheduledDate)}',
                                      style: textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppTheme.gutterSm),
                              StatusBadge(
                                label: p.isDone
                                    ? l10n.practiceDone
                                    : l10n.practiceNotDone,
                                tone: p.isDone
                                    ? StatusBadgeTone.success
                                    : StatusBadgeTone.warning,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
