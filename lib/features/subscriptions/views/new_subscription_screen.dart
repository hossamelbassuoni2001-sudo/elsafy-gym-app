import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/trainer_bottom_nav.dart';
import '../../auth/data/models/app_user.dart';
import '../../auth/data/models/user_role.dart';
import '../../discounts/data/models/discount.dart';
import '../../discounts/views/managers/discounts_view_model.dart';
import 'managers/new_subscription_view_model.dart';
import 'widgets/pricing_summary_card.dart';

/// Trainer New/Renew Subscription screen matching `design/screens/17-new-subscription`.
class NewSubscriptionScreen extends ConsumerStatefulWidget {
  const NewSubscriptionScreen({super.key, this.existingTrainee});

  final AppUser? existingTrainee;

  @override
  ConsumerState<NewSubscriptionScreen> createState() =>
      _NewSubscriptionScreenState();
}

class _NewSubscriptionScreenState extends ConsumerState<NewSubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _amountCtrl;

  TraineeLevel _level = TraineeLevel.vip;
  int _durationMonths = 3;
  Discount? _selectedDiscount;

  bool get _isRenewal => widget.existingTrainee != null;

  @override
  void initState() {
    super.initState();
    final trainee = widget.existingTrainee;
    _nameCtrl = TextEditingController(text: trainee?.name ?? '');
    _emailCtrl = TextEditingController(text: trainee?.email ?? '');
    _phoneCtrl = TextEditingController(text: trainee?.phone ?? '');
    _level = trainee?.level ?? TraineeLevel.vip;
    _amountCtrl = TextEditingController();
    _syncAmount();
  }

  void _syncAmount() {
    final base = ref
        .read(newSubscriptionViewModelProvider.notifier)
        .computeBasePrice(_level, _durationMonths);
    final pricing = DiscountCalculator.applyDiscount(
      basePrice: base,
      discount: _selectedDiscount,
      level: _level,
    );
    _amountCtrl.text = pricing.finalAmount.toStringAsFixed(0);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final base = ref
        .read(newSubscriptionViewModelProvider.notifier)
        .computeBasePrice(_level, _durationMonths);
    final pricing = DiscountCalculator.applyDiscount(
      basePrice: base,
      discount: _selectedDiscount,
      level: _level,
    );
    final parsed = CurrencyFormatter.parseNumber(_amountCtrl.text);
    final customAmount = parsed == null ? pricing.finalAmount : (parsed < 0 ? 0.0 : parsed);
    final vm = ref.read(newSubscriptionViewModelProvider.notifier);

    if (_isRenewal) {
      await vm.renewTraineeSubscription(
        trainee: widget.existingTrainee!,
        level: _level,
        durationMonths: _durationMonths,
        discountAmount: pricing.discountAmount,
        discountId: _selectedDiscount?.id,
        discountTitle: _selectedDiscount?.name,
        customFinalAmount: customAmount,
      );
    } else {
      await vm.createNewTraineeSubscription(
        name: _nameCtrl.text,
        email: _emailCtrl.text,
        phone: _phoneCtrl.text,
        level: _level,
        durationMonths: _durationMonths,
        discountAmount: pricing.discountAmount,
        discountId: _selectedDiscount?.id,
        discountTitle: _selectedDiscount?.name,
        customFinalAmount: customAmount,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final actionState = ref.watch(newSubscriptionViewModelProvider);
    final basePrice = ref
        .read(newSubscriptionViewModelProvider.notifier)
        .computeBasePrice(_level, _durationMonths);

    ref.listen(newSubscriptionViewModelProvider, (prev, next) {
      if (next is NewSubscriptionSuccess) {
        ref.read(newSubscriptionViewModelProvider.notifier).resetState();
        context.pushReplacement(
          RouteNames.subscriptionSuccess,
          extra: next.result,
        );
      } else if (next is NewSubscriptionError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.message)),
        );
      }
    });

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
        title: Text(
          _isRenewal ? l10n.renewSubscriptionTitle : l10n.newSubscriptionTitle,
          style: textTheme.headlineSmall,
        ),
      ),
      bottomNavigationBar: const TrainerBottomNav(currentIndex: 1),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppTheme.pageMargin),
            children: [
              Text(l10n.traineeNameLabel, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              TextFormField(
                controller: _nameCtrl,
                enabled: !_isRenewal,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.errorRequiredField
                    : null,
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Text(l10n.emailAddress, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              TextFormField(
                controller: _emailCtrl,
                enabled: !_isRenewal,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => (v == null || !v.contains('@'))
                    ? l10n.errorRequiredField
                    : null,
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Text(l10n.phoneNumber, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              TextFormField(
                controller: _phoneCtrl,
                enabled: !_isRenewal,
                keyboardType: TextInputType.phone,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.errorRequiredField
                    : null,
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Text(l10n.levelLabel, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              Row(
                children: [
                  Expanded(
                    child: _LevelButton(
                      label: l10n.regularRate,
                      selected: _level == TraineeLevel.regular,
                      onTap: () {
                        setState(() => _level = TraineeLevel.regular);
                        _syncAmount();
                      },
                    ),
                  ),
                  const SizedBox(width: AppTheme.gutterSm),
                  Expanded(
                    child: _LevelButton(
                      label: l10n.vipRate,
                      selected: _level == TraineeLevel.vip,
                      onTap: () {
                        setState(() => _level = TraineeLevel.vip);
                        _syncAmount();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Text(l10n.durationLabel, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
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
                  if (v == null) return;
                  setState(() => _durationMonths = v);
                  _syncAmount();
                },
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Text(l10n.selectDiscountLabel, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              ref.watch(applicableDiscountsProvider(_level)).when(
                    loading: () => const LinearProgressIndicator(),
                    error: (_, _) => const SizedBox.shrink(),
                    data: (discounts) {
                      final activeSelection = discounts.any(
                              (d) => d.id == _selectedDiscount?.id)
                          ? discounts.firstWhere(
                              (d) => d.id == _selectedDiscount?.id)
                          : null;
                      return DropdownButtonFormField<Discount?>(
                        isExpanded: true,
                        initialValue: activeSelection,
                        items: [
                          DropdownMenuItem<Discount?>(
                            value: null,
                            child: Text(l10n.noDiscountOption),
                          ),
                          for (final d in discounts)
                            DropdownMenuItem<Discount?>(
                              value: d,
                              child: Text(
                                d.type == DiscountType.percentage
                                    ? '${d.name} (-${CurrencyFormatter.formatNumber(d.value, locale: Localizations.localeOf(context).languageCode)}%)'
                                    : '${d.name} (-${CurrencyFormatter.formatEgp(d.value, locale: Localizations.localeOf(context).languageCode)})',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (d) {
                          setState(() => _selectedDiscount = d);
                          _syncAmount();
                        },
                      );
                    },
                  ),
              const SizedBox(height: AppTheme.gutterLg),
              PricingSummaryCard(
                basePrice: basePrice,
                discountAmount: DiscountCalculator.applyDiscount(
                  basePrice: basePrice,
                  discount: _selectedDiscount,
                  level: _level,
                ).discountAmount,
                finalTotal:
                    (CurrencyFormatter.parseNumber(_amountCtrl.text) ??
                            basePrice)
                        .clamp(0, basePrice * 10),
              ),
              const SizedBox(height: AppTheme.gutterMd),
              Text(l10n.amountPaidEgp, style: textTheme.labelMedium),
              const SizedBox(height: AppTheme.gutterXs),
              TextFormField(
                controller: _amountCtrl,
                keyboardType: TextInputType.number,
                validator: (v) => (CurrencyFormatter.parseNumber(v) == null)
                    ? l10n.errorRequiredField
                    : null,
              ),
              const SizedBox(height: AppTheme.gutterLg),
              ElSafyButton(
                label: l10n.activateSubscription,
                isLoading: actionState is NewSubscriptionSubmitting,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelButton extends StatelessWidget {
  const _LevelButton({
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
      borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.gutterSm,
          vertical: AppTheme.gutterMd,
        ),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
          border: Border.all(
            color: selected ? scheme.primary : scheme.outlineVariant,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: selected ? scheme.onPrimary : scheme.onSurface,
              ),
        ),
      ),
    );
  }
}
