import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../data/models/discount.dart';
import 'managers/discounts_view_model.dart';

/// Admin Discounts screen matching `design/screens/11-discounts`.
class DiscountsScreen extends ConsumerStatefulWidget {
  const DiscountsScreen({super.key});

  @override
  ConsumerState<DiscountsScreen> createState() => _DiscountsScreenState();
}

class _DiscountsScreenState extends ConsumerState<DiscountsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _valueCtrl = TextEditingController();

  DiscountType _type = DiscountType.percentage;
  DiscountTarget _target = DiscountTarget.both;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 30));

  @override
  void dispose() {
    _nameCtrl.dispose();
    _valueCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final initial = isStart ? _startDate : _endDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
        if (_endDate.isBefore(_startDate)) {
          _endDate = _startDate;
        }
      } else {
        _endDate = picked;
      }
    });
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    final value = CurrencyFormatter.parseNumber(_valueCtrl.text) ?? 0;

    final ok = await ref
        .read(discountsViewModelProvider.notifier)
        .createDiscount(
          name: _nameCtrl.text,
          type: _type,
          value: value,
          startDate: _startDate,
          endDate: _endDate,
          appliesTo: _target,
        );
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.discountSavedMsg)));
      _nameCtrl.clear();
      _valueCtrl.clear();
    }
  }

  String _targetLabel(DiscountTarget target, AppLocalizations l10n) {
    return switch (target) {
      DiscountTarget.regular => l10n.levelRegular,
      DiscountTarget.vip => l10n.levelVip,
      DiscountTarget.both => l10n.appliesToBoth,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final discountsAsync = ref.watch(discountsProvider);
    final actionState = ref.watch(discountsViewModelProvider);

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
        title: Text(l10n.discountsTitle, style: textTheme.headlineSmall),
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 2),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            Text(l10n.activeAndScheduled, style: textTheme.titleMedium),
            const SizedBox(height: AppTheme.gutterMd),
            discountsAsync.when(
              loading: () => const LoadingView(),
              error: (_, _) => ErrorView(
                message: l10n.errorGeneric,
                onRetry: () => ref.invalidate(discountsProvider),
                retryLabel: l10n.retry,
              ),
              data: (items) {
                if (items.isEmpty) {
                  return EmptyView(
                    title: l10n.noDiscountsYet,
                    icon: Symbols.local_offer,
                  );
                }
                return Column(
                  children: [
                    for (final d in items) ...[
                      _DiscountCard(
                        discount: d,
                        locale: locale,
                        targetLabel: _targetLabel(d.appliesTo, l10n),
                        currencyLabel: CurrencyFormatter.currencyLabel(locale),
                        onToggle: (val) => ref
                            .read(discountsViewModelProvider.notifier)
                            .toggleActive(d.id, val),
                      ),
                      const SizedBox(height: AppTheme.gutterMd),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: AppTheme.gutterLg),
            ElSafyCard(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.createDiscount, style: textTheme.titleLarge),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(l10n.discountNameLabel, style: textTheme.labelMedium),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(
                      controller: _nameCtrl,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.errorRequiredField
                          : null,
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.discountTypeLabel,
                                style: textTheme.labelMedium,
                              ),
                              const SizedBox(height: AppTheme.gutterXs),
                              DropdownButtonFormField<DiscountType>(
                                isExpanded: true,
                                initialValue: _type,
                                items: [
                                  DropdownMenuItem(
                                    value: DiscountType.percentage,
                                    child: Text(
                                      l10n.discountTypePercentage,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: DiscountType.fixed,
                                    child: Text(
                                      l10n.discountTypeFixed,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                                onChanged: (v) {
                                  if (v != null) setState(() => _type = v);
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.discountValueLabel,
                                style: textTheme.labelMedium,
                              ),
                              const SizedBox(height: AppTheme.gutterXs),
                              TextFormField(
                                controller: _valueCtrl,
                                keyboardType: TextInputType.number,
                                validator: (v) {
                                  final parsed =
                                      CurrencyFormatter.parseNumber(v);
                                  if (parsed == null || parsed <= 0) {
                                    return l10n.errorRequiredField;
                                  }
                                  if (_type == DiscountType.percentage &&
                                      parsed > 100) {
                                    return '≤ 100%';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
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
                                l10n.startDateLabel,
                                style: textTheme.labelMedium,
                              ),
                              const SizedBox(height: AppTheme.gutterXs),
                              OutlinedButton.icon(
                                onPressed: () => _pickDate(isStart: true),
                                icon: const Icon(
                                  Symbols.calendar_today,
                                  size: 16,
                                ),
                                label: Text(
                                  DateFormat.yMd(locale).format(_startDate),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.endDateLabel,
                                style: textTheme.labelMedium,
                              ),
                              const SizedBox(height: AppTheme.gutterXs),
                              OutlinedButton.icon(
                                onPressed: () => _pickDate(isStart: false),
                                icon: const Icon(
                                  Symbols.calendar_today,
                                  size: 16,
                                ),
                                label: Text(
                                  DateFormat.yMd(locale).format(_endDate),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(l10n.appliesToLabel, style: textTheme.labelMedium),
                    const SizedBox(height: AppTheme.gutterXs),
                    Row(
                      children: [
                        for (final target in DiscountTarget.values) ...[
                          Expanded(
                            child: ChoiceChip(
                              label: Center(
                                child: Text(
                                  _targetLabel(target, l10n),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              selected: _target == target,
                              onSelected: (_) =>
                                  setState(() => _target = target),
                            ),
                          ),
                          if (target != DiscountTarget.values.last)
                            const SizedBox(width: AppTheme.gutterXs),
                        ],
                      ],
                    ),
                    if (actionState is DiscountsError) ...[
                      const SizedBox(height: AppTheme.gutterSm),
                      Text(
                        actionState.error.message,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: AppTheme.gutterLg),
                    ElSafyButton(
                      label: l10n.saveDiscount,
                      isLoading: actionState is DiscountsSubmitting,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DiscountCard extends StatelessWidget {
  const _DiscountCard({
    required this.discount,
    required this.locale,
    required this.targetLabel,
    required this.currencyLabel,
    required this.onToggle,
  });

  final Discount discount;
  final String locale;
  final String targetLabel;
  final String currencyLabel;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final formattedVal =
        CurrencyFormatter.formatNumber(discount.value, locale: locale);
    final valueStr = discount.type == DiscountType.percentage
        ? '-$formattedVal%'
        : '-$formattedVal $currencyLabel';

    return ElSafyCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        discount.name,
                        style: textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppTheme.gutterSm),
                    StatusBadge(
                      label: targetLabel,
                      tone: discount.appliesTo == DiscountTarget.vip
                          ? StatusBadgeTone.accent
                          : StatusBadgeTone.neutral,
                    ),
                  ],
                ),
                const SizedBox(height: AppTheme.gutterXs),
                Text(
                  '${DateFormat.yMMMd(locale).format(discount.startDate)} – ${DateFormat.yMMMd(locale).format(discount.endDate)}',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppTheme.gutterSm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                valueStr,
                style: textTheme.titleLarge?.copyWith(
                  color: discount.active
                      ? AppSemanticColors.of(context).accentHighlight
                      : null,
                ),
              ),
              Switch(value: discount.active, onChanged: onToggle),
            ],
          ),
        ],
      ),
    );
  }
}
