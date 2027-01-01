import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../auth/views/managers/auth_view_model.dart';
import '../data/models/upgrade_request.dart';
import '../data/repositories/upgrade_request_repository.dart';
import 'managers/upgrade_request_view_model.dart';

/// Trainee Upgrade Summary screen matching `design/screens/28-upgrade-summary`.
class UpgradeSummaryScreen extends ConsumerStatefulWidget {
  const UpgradeSummaryScreen({super.key});

  @override
  ConsumerState<UpgradeSummaryScreen> createState() =>
      _UpgradeSummaryScreenState();
}

class _UpgradeSummaryScreenState extends ConsumerState<UpgradeSummaryScreen> {
  UpgradeType _type = UpgradeType.remainingDays;
  int _durationMonths = 1;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final user = ref.watch(authStateProvider).valueOrNull;
    final actionState = ref.watch(upgradeRequestViewModelProvider);

    ref.listen(upgradeRequestViewModelProvider, (prev, next) {
      if (next is UpgradeRequestCreated) {
        ref.read(upgradeRequestViewModelProvider.notifier).reset();
        context.pushReplacement(
          RouteNames.traineeRequestSent,
          extra: next.request,
        );
      } else if (next is UpgradeActionError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.message)),
        );
      }
    });

    final end = user?.subscriptionEndDate;
    final daysLeft = (end != null && end.isAfter(DateTime.now()))
        ? end.difference(DateTime.now()).inDays.clamp(1, 365)
        : 0;

    final estimated = _type == UpgradeType.remainingDays
        ? VipUpgradePricing.computeRemainingDaysPrice(subscriptionEndDate: end)
        : VipUpgradePricing.computeRenewAsVipPrice(
            durationMonths: _durationMonths,
          );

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
        title: Text(l10n.upgradeToVipTitle, style: textTheme.headlineSmall),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            Text(l10n.chooseUpgradeOption, style: textTheme.labelMedium),
            const SizedBox(height: AppTheme.gutterSm),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Text(l10n.upgradeRemainingDaysOption),
                    selected: _type == UpgradeType.remainingDays,
                    onSelected: (_) =>
                        setState(() => _type = UpgradeType.remainingDays),
                    selectedColor: scheme.primary,
                    labelStyle: textTheme.labelMedium?.copyWith(
                      color: _type == UpgradeType.remainingDays
                          ? scheme.onPrimary
                          : scheme.onSurface,
                    ),
                    shape: const StadiumBorder(),
                    showCheckmark: false,
                  ),
                ),
                const SizedBox(width: AppTheme.gutterSm),
                Expanded(
                  child: ChoiceChip(
                    label: Text(l10n.renewAsVipOption),
                    selected: _type == UpgradeType.renewAsVip,
                    onSelected: (_) =>
                        setState(() => _type = UpgradeType.renewAsVip),
                    selectedColor: scheme.primary,
                    labelStyle: textTheme.labelMedium?.copyWith(
                      color: _type == UpgradeType.renewAsVip
                          ? scheme.onPrimary
                          : scheme.onSurface,
                    ),
                    shape: const StadiumBorder(),
                    showCheckmark: false,
                  ),
                ),
              ],
            ),
            if (_type == UpgradeType.renewAsVip) ...[
              const SizedBox(height: AppTheme.gutterMd),
              DropdownButtonFormField<int>(
                isExpanded: true,
                initialValue: _durationMonths,
                items: [
                  DropdownMenuItem(value: 1, child: Text(l10n.oneMonth)),
                  DropdownMenuItem(value: 3, child: Text(l10n.threeMonths)),
                  DropdownMenuItem(value: 6, child: Text(l10n.sixMonths)),
                  DropdownMenuItem(value: 12, child: Text(l10n.twelveMonths)),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _durationMonths = v);
                },
              ),
            ],
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.upgradeBreakdownTitle, style: textTheme.titleLarge),
                  const Divider(height: AppTheme.gutterLg),
                  if (_type == UpgradeType.remainingDays)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            l10n.remainingRegularDays,
                            style: textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterSm),
                        Text(
                          l10n.daysLeftLabel(daysLeft),
                          style: textTheme.titleMedium,
                        ),
                      ],
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            l10n.durationLabel,
                            style: textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterSm),
                        Text(
                          l10n.monthsCount(_durationMonths),
                          style: textTheme.titleMedium,
                        ),
                      ],
                    ),
                  const Divider(height: AppTheme.gutterLg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          l10n.totalAmountDue,
                          style: textTheme.titleMedium,
                        ),
                      ),
                      const SizedBox(width: AppTheme.gutterSm),
                      Text(
                        CurrencyFormatter.formatEgp(estimated, locale: locale),
                        style: textTheme.headlineMedium?.copyWith(
                          color: AppSemanticColors.of(context).accentHighlight,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.gutterMd),
            ElSafyCard(
              backgroundColor: scheme.surfaceContainerHigh,
              child: Text(l10n.payAtReceptionNote, style: textTheme.bodySmall),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyButton(
              label: l10n.confirmAndSendRequest,
              icon: Symbols.check_circle,
              isLoading: actionState is UpgradeActionSubmitting,
              onPressed: () => ref
                  .read(upgradeRequestViewModelProvider.notifier)
                  .submitRequest(
                    type: _type,
                    durationMonths: _durationMonths,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
