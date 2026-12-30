import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import 'managers/trainees_list_view_model.dart';
import 'widgets/trainee_list_tile.dart';

/// Trainer trainees list screen matching `design/screens/16-trainees-list`.
class TraineesListScreen extends ConsumerWidget {
  const TraineesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final traineesAsync = ref.watch(allTraineesProvider);
    final filterState = ref.watch(traineesListViewModelProvider);
    final filterVm = ref.read(traineesListViewModelProvider.notifier);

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
                    l10n.traineesTitle,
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
            onPressed: () => context.push(RouteNames.trainerUpgradeRequests),
            tooltip: l10n.upgradeRequestsTitle,
            icon: const Icon(Icons.workspace_premium_outlined),
          ),
          IconButton(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: filterVm.setQuery,
                      decoration: InputDecoration(
                        hintText: l10n.searchTraineeHint,
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  ElSafyButton(
                    label: l10n.newButton,
                    icon: Icons.person_add_alt_1_rounded,
                    fullWidth: false,
                    onPressed: () => context.push(RouteNames.newSubscription),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Row(
                children: [
                  _TierChip(
                    label: l10n.filterAll,
                    selected: filterState.tier == TraineeTierFilter.all,
                    onTap: () => filterVm.setTier(TraineeTierFilter.all),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  _TierChip(
                    label: l10n.levelVip,
                    selected: filterState.tier == TraineeTierFilter.vip,
                    onTap: () => filterVm.setTier(TraineeTierFilter.vip),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  _TierChip(
                    label: l10n.levelRegular,
                    selected: filterState.tier == TraineeTierFilter.regular,
                    onTap: () => filterVm.setTier(TraineeTierFilter.regular),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterLg),
              Expanded(
                child: traineesAsync.when(
                  loading: () => const LoadingView(),
                  error: (err, _) => ErrorView(
                    message: l10n.errorGeneric,
                    onRetry: () => ref.invalidate(allTraineesProvider),
                    retryLabel: l10n.retry,
                  ),
                  data: (trainees) {
                    final filtered = filterVm.filterTrainees(trainees);
                    if (filtered.isEmpty) {
                      return EmptyView(
                        title: l10n.noTraineesFound,
                        icon: Icons.group_outlined,
                      );
                    }
                    return ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppTheme.gutterMd),
                      itemBuilder: (context, index) {
                        final trainee = filtered[index];
                        return TraineeListTile(
                          trainee: trainee,
                          highlightNew: index == 0,
                          onTap: () => context.push(
                            '${RouteNames.trainerTrainees}/${trainee.uid}',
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

class _TierChip extends StatelessWidget {
  const _TierChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.accent,
      backgroundColor: scheme.surfaceContainer,
      labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: selected ? AppColors.onAccent : scheme.onSurfaceVariant,
          ),
      side: BorderSide(
        color: selected ? AppColors.accent : scheme.outlineVariant,
      ),
      shape: const StadiumBorder(),
      showCheckmark: false,
    );
  }
}
