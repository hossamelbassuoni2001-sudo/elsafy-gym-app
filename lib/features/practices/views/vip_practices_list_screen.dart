import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/el_safy_logo.dart';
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
        shape: Border(bottom: BorderSide(color: scheme.outlineVariant)),
        title: Row(
          children: [
            const ElSafyLogo(size: 36, borderRadius: 9999),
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
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Symbols.person, size: 20),
          ),
          const SizedBox(width: 8),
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
                icon: Symbols.fitness_center,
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
                      borderColor: !p.isDone
                          ? AppSemanticColors.of(context).accentHighlight
                          : null,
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
                            Symbols.chevron_right,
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
