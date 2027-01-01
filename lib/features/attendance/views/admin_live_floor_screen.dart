import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../data/models/attendance_record.dart';
import 'managers/live_floor_view_model.dart';
import 'managers/my_session_view_model.dart';
import 'widgets/active_session_tile.dart';

/// Admin Live Floor screen matching `design/screens/41-admin-live-floor`.
class AdminLiveFloorScreen extends ConsumerStatefulWidget {
  const AdminLiveFloorScreen({super.key});

  @override
  ConsumerState<AdminLiveFloorScreen> createState() =>
      _AdminLiveFloorScreenState();
}

class _AdminLiveFloorScreenState extends ConsumerState<AdminLiveFloorScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final floorAsync = ref.watch(liveFloorViewModelProvider);
    final maxMinutes = ref.watch(maxSessionMinutesProvider).valueOrNull ?? 180;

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
            Text(l10n.roleAdmin, style: textTheme.labelSmall),
            Text(l10n.liveFloorTitle, style: textTheme.headlineSmall),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppTheme.pageMargin),
            child: Center(
              child: StatusBadge(
                label: l10n.activeCountBadge(
                  floorAsync.valueOrNull?.liveOccupancy ?? 0,
                ),
                tone: StatusBadgeTone.success,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 0),
      body: floorAsync.when(
        loading: () => const LoadingView(),
        error: (err, _) => ErrorView(
          message: l10n.errorGeneric,
          onRetry: () => ref.invalidate(todayAttendanceProvider),
          retryLabel: l10n.retry,
        ),
        data: (snapshot) {
          final items = _selectedTab == 0
              ? snapshot.activeInGym
              : snapshot.departedToday;

          return ListView(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            children: [
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: l10n.checkInsToday,
                      value: '${snapshot.totalCheckInsToday}',
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  Expanded(
                    child: _StatCard(
                      label: l10n.departedToday,
                      value: '${snapshot.departedToday.length}',
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  Expanded(
                    child: _StatCard(
                      label: l10n.missedToday,
                      value: '${snapshot.missedCheckouts.length}',
                      highlightWarning: snapshot.missedCheckouts.isNotEmpty,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: _TabPill(
                      label: l10n.activeInGymTab(snapshot.activeInGym.length),
                      selected: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  Expanded(
                    child: _TabPill(
                      label: l10n.leftTodayTab(snapshot.departedToday.length),
                      selected: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              if (items.isEmpty)
                EmptyView(
                  title: l10n.noOneInGym,
                  icon: Symbols.groups,
                )
              else
                for (final r in items) ...[
                  if (_selectedTab == 0)
                    ActiveSessionTile(
                      record: r,
                      maxSessionMinutes: maxMinutes,
                    )
                  else
                    _DepartedTile(record: r),
                  const SizedBox(height: AppTheme.gutterSm),
                ],
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    this.highlightWarning = false,
  });

  final String label;
  final String value;
  final bool highlightWarning;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final warning = AppSemanticColors.of(context).warning;
    return ElSafyCard(
      padding: const EdgeInsets.all(AppTheme.gutterMd),
      borderColor: highlightWarning ? warning : null,
      child: Column(
        children: [
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: highlightWarning ? warning : null,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppTheme.gutterXs),
          Text(
            value,
            style: textTheme.headlineSmall?.copyWith(
              color: highlightWarning ? warning : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9999),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.gutterMd,
          vertical: AppTheme.gutterSm,
        ),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : scheme.surfaceContainer,
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(
            color: selected ? scheme.primary : scheme.outlineVariant,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
              ),
        ),
      ),
    );
  }
}

class _DepartedTile extends StatelessWidget {
  const _DepartedTile({required this.record});

  final AttendanceRecord record;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final fmt = DateFormat.Hm(locale);

    final methodLabel = switch (record.checkOutMethod) {
      CheckOutMethod.exitQr => l10n.methodExitQr,
      CheckOutMethod.trainer => l10n.methodTrainer,
      CheckOutMethod.autoClosed => l10n.methodAutoClosed,
      null => '',
    };

    return ElSafyCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.traineeName,
                  style: textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${fmt.format(record.checkInAt)} → ${record.checkOutAt != null ? fmt.format(record.checkOutAt!) : '--'}',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          StatusBadge(
            label: methodLabel,
            tone: record.checkOutMethod == CheckOutMethod.autoClosed
                ? StatusBadgeTone.warning
                : StatusBadgeTone.neutral,
          ),
        ],
      ),
    );
  }
}
