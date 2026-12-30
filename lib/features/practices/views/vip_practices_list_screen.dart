import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainee_bottom_nav.dart';
import '../data/models/practice_plan.dart';
import 'managers/vip_practices_view_model.dart';

/// Trainee VIP Practices list screen grouped by date (`design/screens/24-vip-practices-list`).
class VipPracticesListScreen extends ConsumerWidget {
  const VipPracticesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final practicesAsync = ref.watch(myPracticesProvider);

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
                  Text(l10n.appTitle, style: textTheme.labelSmall),
                  Text(
                    l10n.vipPracticesTitle,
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
      bottomNavigationBar: const TraineeBottomNav(currentIndex: 2, isVip: true),
      body: SafeArea(
        child: practicesAsync.when(
          loading: () => const LoadingView(),
          error: (err, _) => ErrorView(
            message: l10n.errorGeneric,
            onRetry: () => ref.invalidate(myPracticesProvider),
            retryLabel: l10n.retry,
          ),
          data: (practices) {
            if (practices.isEmpty) {
              return EmptyView(
                title: l10n.noPracticesYet,
                icon: Icons.fitness_center_outlined,
              );
            }

            final grouped = <String, List<PracticePlan>>{};
            for (final p in practices) {
              final label = _dateGroupLabel(p.scheduledDate, l10n, locale);
              grouped.putIfAbsent(label, () => []).add(p);
            }

            return ListView(
              padding: const EdgeInsets.all(AppTheme.pageMargin),
              children: [
                for (final entry in grouped.entries) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(entry.key, style: textTheme.titleMedium),
                      StatusBadge(label: l10n.levelVip),
                    ],
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                  for (final p in entry.value) ...[
                    ElSafyCard(
                      borderColor: !p.isDone ? AppColors.accent : null,
                      onTap: () => context.push(
                        '${RouteNames.traineePractices}/${p.id}',
                        extra: p,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.title, style: textTheme.titleLarge),
                                const SizedBox(height: AppTheme.gutterXs),
                                Text(
                                  '${l10n.exercisesCountLabel(p.exercises.length)} · ${p.trainerName}',
                                  style: textTheme.bodySmall,
                                ),
                                const SizedBox(height: AppTheme.gutterSm),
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
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                  ],
                  const SizedBox(height: AppTheme.gutterMd),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  String _dateGroupLabel(
    DateTime date,
    AppLocalizations l10n,
    String locale,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final formatted = DateFormat.MMMd(locale).format(date);

    if (target == today) return '${l10n.todayLabel} · $formatted';
    if (target == today.subtract(const Duration(days: 1))) {
      return '${l10n.yesterdayLabel} · $formatted';
    }
    return DateFormat.yMMMd(locale).format(date);
  }
}
