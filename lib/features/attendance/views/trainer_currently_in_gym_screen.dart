import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import 'managers/present_trainees_view_model.dart';
import 'widgets/active_session_tile.dart';

/// Trainer Currently in Gym screen matching `design/screens/39-trainer-currently-in-gym`.
class TrainerCurrentlyInGymScreen extends ConsumerWidget {
  const TrainerCurrentlyInGymScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final activeAsync = ref.watch(activeAttendanceProvider);
    final filteredAsync = ref.watch(filteredPresentTraineesProvider);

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.roleTrainer, style: textTheme.labelSmall),
            Text(l10n.currentlyInGymTitle, style: textTheme.headlineSmall),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.pageMargin),
            child: Center(
              child: StatusBadge(
                label: l10n.activeCountBadge(
                  activeAsync.valueOrNull?.length ?? 0,
                ),
                tone: StatusBadgeTone.success,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            children: [
              TextField(
                onChanged: (v) => ref
                    .read(presentTraineesQueryProvider.notifier)
                    .setQuery(v),
                decoration: InputDecoration(
                  hintText: l10n.searchByNameOrCode,
                  prefixIcon: Icon(
                    Symbols.search,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Expanded(
                child: filteredAsync.when(
                  loading: () => const LoadingView(),
                  error: (err, _) => ErrorView(
                    message: l10n.errorGeneric,
                    onRetry: () => ref.invalidate(activeAttendanceProvider),
                    retryLabel: l10n.retry,
                  ),
                  data: (data) {
                    if (data.records.isEmpty) {
                      return EmptyView(
                        title: l10n.noOneInGym,
                        icon: Symbols.groups,
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.traineesInsideCount(data.records.length),
                                style: textTheme.titleMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (data.longCount > 0) ...[
                              const SizedBox(width: AppTheme.gutterSm),
                              StatusBadge(
                                label: l10n.longSessionsCount(data.longCount),
                                tone: StatusBadgeTone.warning,
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: AppTheme.gutterMd),
                        Expanded(
                          child: ListView.separated(
                            itemCount: data.records.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppTheme.gutterSm),
                            itemBuilder: (context, index) {
                              final record = data.records[index];
                              return ActiveSessionTile(
                                record: record,
                                maxSessionMinutes: data.maxSessionMinutes,
                                onEndSession: () => context.push(
                                  RouteNames.trainerEndSession,
                                  extra: record,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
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
