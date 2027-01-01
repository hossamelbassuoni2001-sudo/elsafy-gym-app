import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/cairo_time.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/el_safy_logo.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../notifications/views/managers/notifications_view_model.dart';
import '../data/models/expense.dart';
import 'managers/expenses_view_model.dart';

/// Admin Expenses screen matching `design/screens/12-expenses`.
class ExpensesScreen extends ConsumerStatefulWidget {
  const ExpensesScreen({super.key});

  @override
  ConsumerState<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends ConsumerState<ExpensesScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  final _readingCtrl = TextEditingController();

  ExpenseCategory _category = ExpenseCategory.electricity;
  DateTime _date = DateTime.now();
  Expense? _editing;

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    _readingCtrl.dispose();
    super.dispose();
  }

  void _startEdit(Expense e) {
    setState(() {
      _editing = e;
      _category = e.category;
      _date = e.date;
      _amountCtrl.text = e.amount.toStringAsFixed(0);
      _noteCtrl.text = e.note;
      if (e.category == ExpenseCategory.electricity) {
        _readingCtrl.text = e.kwhReading?.toString() ?? '';
      } else if (e.category == ExpenseCategory.water) {
        _readingCtrl.text = e.m3Reading?.toString() ?? '';
      } else {
        _readingCtrl.clear();
      }
    });
  }

  void _clearForm() {
    setState(() {
      _editing = null;
      _amountCtrl.clear();
      _noteCtrl.clear();
      _readingCtrl.clear();
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    final amount = CurrencyFormatter.parseNumber(_amountCtrl.text) ?? 0;
    final reading = CurrencyFormatter.parseNumber(_readingCtrl.text);
    final vm = ref.read(expensesViewModelProvider.notifier);

    final ok = _editing == null
        ? await vm.addExpense(
            category: _category,
            amount: amount,
            date: _date,
            note: _noteCtrl.text,
            kwhReading:
                _category == ExpenseCategory.electricity ? reading : null,
            m3Reading: _category == ExpenseCategory.water ? reading : null,
          )
        : await vm.updateExpense(
            existing: _editing!,
            category: _category,
            amount: amount,
            date: _date,
            note: _noteCtrl.text,
            kwhReading:
                _category == ExpenseCategory.electricity ? reading : null,
            m3Reading: _category == ExpenseCategory.water ? reading : null,
          );

    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expenseSavedMsg)),
      );
      _clearForm();
    }
  }

  String _categoryLabel(ExpenseCategory cat, AppLocalizations l10n) {
    return switch (cat) {
      ExpenseCategory.electricity => l10n.catElectricity,
      ExpenseCategory.water => l10n.catWater,
      ExpenseCategory.maintenance => l10n.catMaintenance,
      ExpenseCategory.salaries => l10n.catSalaries,
      ExpenseCategory.rent => l10n.catRent,
      ExpenseCategory.other => l10n.catOther,
    };
  }

  IconData _categoryIcon(ExpenseCategory cat) {
    return switch (cat) {
      ExpenseCategory.electricity => Symbols.bolt,
      ExpenseCategory.water => Symbols.water_drop,
      ExpenseCategory.maintenance => Symbols.build,
      ExpenseCategory.salaries => Symbols.badge,
      ExpenseCategory.rent => Symbols.apartment,
      ExpenseCategory.other => Symbols.receipt_long,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final filter = ref.watch(expensesFilterProvider);
    final expensesAsync = ref.watch(monthlyExpensesProvider);
    final actionState = ref.watch(expensesViewModelProvider);
    final unread = ref.watch(unreadNotificationsCountProvider);

    final nowCairo = CairoTime.now();
    final months = List.generate(12, (i) {
      final dt = DateTime(nowCairo.year, nowCairo.month - i, 1);
      return (year: dt.year, month: dt.month);
    });

    return Scaffold(
      appBar: AppBar(
        shape: Border(
          bottom: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
        title: Row(
          children: [
            const ElSafyLogo(size: 36, borderRadius: 9999),
            const SizedBox(width: AppTheme.gutterSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.adminSubtitle, style: textTheme.labelSmall),
                  Text(l10n.expensesTitle, style: textTheme.headlineSmall),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.notifications),
            icon: Badge.count(
              count: unread,
              isLabelVisible: unread > 0,
              child: const Icon(Symbols.notifications, size: 20),
            ),
          ),
          const SizedBox(width: 4),
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.settings),
            icon: const Icon(Symbols.person, size: 20),
          ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 2),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pageMargin),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(l10n.overviewPeriod, style: textTheme.labelMedium),
                ),
                DropdownButton<(int, int)>(
                  value: (filter.year, filter.month),
                  underline: const SizedBox.shrink(),
                  items: months
                      .map(
                        (m) => DropdownMenuItem(
                          value: (m.year, m.month),
                          child: Text(
                            DateFormat.yMMM(locale)
                                .format(DateTime(m.year, m.month)),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) {
                      ref
                          .read(expensesFilterProvider.notifier)
                          .setMonth(v.$1, v.$2);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: AppTheme.gutterSm),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text(l10n.filterAll),
                    selected: filter.category == null,
                    onSelected: (_) => ref
                        .read(expensesFilterProvider.notifier)
                        .setCategory(null),
                  ),
                  const SizedBox(width: AppTheme.gutterXs),
                  for (final cat in ExpenseCategory.values) ...[
                    ChoiceChip(
                      label: Text(_categoryLabel(cat, l10n)),
                      selected: filter.category == cat,
                      onSelected: (_) => ref
                          .read(expensesFilterProvider.notifier)
                          .setCategory(cat),
                    ),
                    const SizedBox(width: AppTheme.gutterXs),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppTheme.gutterLg),
            expensesAsync.when(
              loading: () => const LoadingView(),
              error: (_, _) => ErrorView(
                message: l10n.errorGeneric,
                onRetry: () => ref.invalidate(monthlyExpensesProvider),
                retryLabel: l10n.retry,
              ),
              data: (items) {
                final total = items.fold<double>(0, (s, e) => s + e.amount);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(l10n.expensesTitle, style: textTheme.titleMedium),
                        Text(
                          CurrencyFormatter.formatEgp(total, locale: locale),
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppSemanticColors.of(context).accentHighlight,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gutterSm),
                    if (items.isEmpty)
                      EmptyView(
                        title: l10n.noExpensesForMonth,
                        icon: Symbols.receipt_long,
                      )
                    else
                      for (final e in items) ...[
                        ElSafyCard(
                          onTap: () => _startEdit(e),
                          borderColor: _editing?.id == e.id
                              ? AppSemanticColors.of(context).accentHighlight
                              : null,
                          child: Row(
                            children: [
                              Icon(
                                _categoryIcon(e.category),
                                color: AppSemanticColors.of(context)
                                    .accentHighlight,
                              ),
                              const SizedBox(width: AppTheme.gutterMd),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _categoryLabel(e.category, l10n),
                                      style: textTheme.titleMedium,
                                    ),
                                    Text(
                                      [
                                        if (e.kwhReading != null)
                                          CurrencyFormatter.formatKwh(
                                            e.kwhReading!,
                                            locale: locale,
                                          ),
                                        if (e.m3Reading != null)
                                          CurrencyFormatter.formatM3(
                                            e.m3Reading!,
                                            locale: locale,
                                          ),
                                        if (e.note.isNotEmpty) e.note,
                                        DateFormat.MMMd(locale).format(e.date),
                                      ].join(' · '),
                                      style: textTheme.bodySmall,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppTheme.gutterSm),
                              Text(
                                CurrencyFormatter.formatEgp(
                                  e.amount,
                                  locale: locale,
                                ),
                                style: textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppTheme.gutterSm),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _editing == null
                              ? l10n.addExpenseTitle
                              : l10n.editExpenseTitle,
                          style: textTheme.titleLarge,
                        ),
                        if (_editing != null)
                          TextButton(
                            onPressed: _clearForm,
                            child: Text(l10n.cancel),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(l10n.categoryLabel, style: textTheme.labelMedium),
                    const SizedBox(height: AppTheme.gutterXs),
                    DropdownButtonFormField<ExpenseCategory>(
                      isExpanded: true,
                      initialValue: _category,
                      items: ExpenseCategory.values
                          .map(
                            (c) => DropdownMenuItem(
                              value: c,
                              child: Text(_categoryLabel(c, l10n)),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _category = v);
                      },
                    ),
                    const SizedBox(height: AppTheme.gutterMd),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.amountEgpLabel,
                                  style: textTheme.labelMedium),
                              const SizedBox(height: AppTheme.gutterXs),
                              TextFormField(
                                controller: _amountCtrl,
                                keyboardType: TextInputType.number,
                                validator: (v) {
                                  final parsed =
                                      CurrencyFormatter.parseNumber(v);
                                  if (parsed == null || parsed <= 0) {
                                    return l10n.errorRequiredField;
                                  }
                                  return null;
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
                              Text(l10n.dateLabel,
                                  style: textTheme.labelMedium),
                              const SizedBox(height: AppTheme.gutterXs),
                              OutlinedButton.icon(
                                onPressed: _pickDate,
                                icon: const Icon(Symbols.calendar_today,
                                    size: 16),
                                label: Text(
                                  DateFormat.yMd(locale).format(_date),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (_category == ExpenseCategory.electricity ||
                        _category == ExpenseCategory.water) ...[
                      const SizedBox(height: AppTheme.gutterMd),
                      Text(
                        _category == ExpenseCategory.electricity
                            ? l10n.kwhReadingLabel
                            : l10n.m3ReadingLabel,
                        style: textTheme.labelMedium,
                      ),
                      const SizedBox(height: AppTheme.gutterXs),
                      TextFormField(
                        controller: _readingCtrl,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                    const SizedBox(height: AppTheme.gutterMd),
                    Text(l10n.noteLabel, style: textTheme.labelMedium),
                    const SizedBox(height: AppTheme.gutterXs),
                    TextFormField(controller: _noteCtrl),
                    if (actionState is ExpensesError) ...[
                      const SizedBox(height: AppTheme.gutterSm),
                      Text(
                        actionState.error.message,
                        style:
                            textTheme.bodySmall?.copyWith(color: scheme.error),
                      ),
                    ],
                    const SizedBox(height: AppTheme.gutterLg),
                    ElSafyButton(
                      label: l10n.saveExpense,
                      isLoading: actionState is ExpensesSubmitting,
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
