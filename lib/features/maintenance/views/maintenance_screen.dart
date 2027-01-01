import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/admin_bottom_nav.dart';
import '../../../../core/widgets/el_safy_button.dart';
import '../../../../core/widgets/el_safy_card.dart';
import '../../../../core/widgets/el_safy_logo.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../notifications/views/managers/notifications_view_model.dart';
import '../data/models/equipment_item.dart';
import 'managers/maintenance_view_model.dart';

/// Admin Maintenance screen matching `design/screens/13-maintenance`.
class MaintenanceScreen extends ConsumerStatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  ConsumerState<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends ConsumerState<MaintenanceScreen> {
  final _logFormKey = GlobalKey<FormState>();
  final _costCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  EquipmentItem? _selected;
  EquipmentStatus _newStatus = EquipmentStatus.working;
  DateTime _nextServiceDate = DateTime.now().add(const Duration(days: 60));

  @override
  void dispose() {
    _costCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  String _statusLabel(EquipmentStatus s, AppLocalizations l10n) {
    return switch (s) {
      EquipmentStatus.working => l10n.statusWorking,
      EquipmentStatus.needsService => l10n.statusNeedsService,
      EquipmentStatus.outOfOrder => l10n.statusOutOfOrder,
    };
  }

  StatusBadgeTone _statusTone(EquipmentStatus s) {
    return switch (s) {
      EquipmentStatus.working => StatusBadgeTone.success,
      EquipmentStatus.needsService => StatusBadgeTone.warning,
      EquipmentStatus.outOfOrder => StatusBadgeTone.danger,
    };
  }

  Future<void> _pickNextService() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _nextServiceDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _nextServiceDate = picked);
    }
  }

  Future<void> _showAddEquipmentDialog() async {
    final l10n = AppLocalizations.of(context);
    final nameCtrl = TextEditingController();
    final brandCtrl = TextEditingController();
    var status = EquipmentStatus.working;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.addEquipmentTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(labelText: l10n.equipmentNameLabel),
            ),
            const SizedBox(height: AppTheme.gutterSm),
            TextField(
              controller: brandCtrl,
              decoration: InputDecoration(labelText: l10n.equipmentBrandLabel),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              final ok = await ref
                  .read(maintenanceViewModelProvider.notifier)
                  .addEquipment(
                    name: nameCtrl.text,
                    brand: brandCtrl.text,
                    status: status,
                    nextServiceDate:
                        DateTime.now().add(const Duration(days: 60)),
                  );
              if (ok && ctx.mounted) Navigator.pop(ctx);
            },
            child: Text(l10n.addEquipmentTitle),
          ),
        ],
      ),
    );
  }

  Future<void> _showEditEquipmentDialog(EquipmentItem eq) async {
    final l10n = AppLocalizations.of(context);
    final nameCtrl = TextEditingController(text: eq.name);
    final brandCtrl = TextEditingController(text: eq.brand);
    var status = eq.status;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(l10n.equipmentLabel),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: l10n.equipmentNameLabel),
              ),
              const SizedBox(height: AppTheme.gutterSm),
              TextField(
                controller: brandCtrl,
                decoration: InputDecoration(labelText: l10n.equipmentBrandLabel),
              ),
              const SizedBox(height: AppTheme.gutterSm),
              DropdownButtonFormField<EquipmentStatus>(
                isExpanded: true,
                initialValue: status,
                items: EquipmentStatus.values
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(_statusLabel(s, l10n)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => status = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () async {
                final ok = await ref
                    .read(maintenanceViewModelProvider.notifier)
                    .updateEquipment(
                      existing: eq,
                      name: nameCtrl.text,
                      brand: brandCtrl.text,
                      status: status,
                      nextServiceDate: eq.nextServiceDate,
                      notes: eq.notes,
                    );
                if (ok && ctx.mounted) Navigator.pop(ctx);
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitLog(EquipmentItem equipment) async {
    if (!(_logFormKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    final cost = CurrencyFormatter.parseNumber(_costCtrl.text) ?? 0;

    final ok =
        await ref.read(maintenanceViewModelProvider.notifier).logMaintenance(
              equipment: equipment,
              description: _descCtrl.text,
              cost: cost,
              performedAt: DateTime.now(),
              nextServiceDate: _nextServiceDate,
              newStatus: _newStatus,
            );

    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.maintenanceSavedMsg)),
      );
      _costCtrl.clear();
      _descCtrl.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final equipmentAsync = ref.watch(equipmentListProvider);
    final actionState = ref.watch(maintenanceViewModelProvider);
    final unread = ref.watch(unreadNotificationsCountProvider);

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
                  Text(l10n.maintenanceTitle, style: textTheme.headlineSmall),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton.filledTonal(
            onPressed: _showAddEquipmentDialog,
            icon: const Icon(Symbols.add, size: 20),
          ),
          const SizedBox(width: 4),
          IconButton.filledTonal(
            onPressed: () => context.push(RouteNames.notifications),
            icon: Badge.count(
              count: unread,
              isLabelVisible: unread > 0,
              child: const Icon(Symbols.notifications, size: 20),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: const AdminBottomNav(currentIndex: 3),
      body: SafeArea(
        child: equipmentAsync.when(
          loading: () => const LoadingView(),
          error: (err, st) {
            debugPrint('equipmentListProvider error: $err\n$st');
            return ErrorView(
              message: l10n.errorGeneric,
              onRetry: () => ref.invalidate(equipmentListProvider),
              retryLabel: l10n.retry,
            );
          },
          data: (items) {
            if (items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    EmptyView(
                      title: l10n.noServiceHistory,
                      icon: Symbols.build,
                    ),
                    ElSafyButton(
                      label: l10n.addEquipmentTitle,
                      onPressed: _showAddEquipmentDialog,
                    ),
                  ],
                ),
              );
            }

            final selected = items.any((e) => e.id == _selected?.id)
                ? items.firstWhere((e) => e.id == _selected?.id)
                : items.first;

            final logsAsync = ref.watch(equipmentLogsProvider(selected.id));

            return ListView(
              padding: const EdgeInsets.all(AppTheme.pageMargin),
              children: [
                Text(l10n.equipmentStatusTitle, style: textTheme.titleMedium),
                const SizedBox(height: AppTheme.gutterMd),
                for (final eq in items) ...[
                  ElSafyCard(
                    onTap: () => setState(() {
                      _selected = eq;
                      _newStatus = eq.status;
                    }),
                    borderColor: eq.id == selected.id
                        ? AppSemanticColors.of(context).accentHighlight
                        : switch (eq.status) {
                            EquipmentStatus.working => null,
                            EquipmentStatus.needsService =>
                              AppSemanticColors.of(context).warning,
                            EquipmentStatus.outOfOrder =>
                              AppSemanticColors.of(context).danger,
                          },
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                eq.brand.isEmpty
                                    ? eq.name
                                    : '${eq.name} · ${eq.brand}',
                                style: textTheme.titleMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (eq.nextServiceDate != null)
                                Text(
                                  '${l10n.nextServiceLabel}: ${DateFormat.yMMMd(locale).format(eq.nextServiceDate!)}',
                                  style: textTheme.bodySmall,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTheme.gutterSm),
                        PopupMenuButton<EquipmentStatus>(
                          initialValue: eq.status,
                          onSelected: (newStatus) async {
                            await ref
                                .read(maintenanceViewModelProvider.notifier)
                                .updateEquipment(
                                  existing: eq,
                                  name: eq.name,
                                  brand: eq.brand,
                                  status: newStatus,
                                  nextServiceDate: eq.nextServiceDate,
                                  notes: eq.notes,
                                );
                            if (mounted && _selected?.id == eq.id) {
                              setState(() => _newStatus = newStatus);
                            }
                          },
                          itemBuilder: (_) => EquipmentStatus.values
                              .map(
                                (s) => PopupMenuItem<EquipmentStatus>(
                                  value: s,
                                  child: Text(_statusLabel(s, l10n)),
                                ),
                              )
                              .toList(),
                          child: StatusBadge(
                            label: _statusLabel(eq.status, l10n),
                            tone: _statusTone(eq.status),
                          ),
                        ),
                        IconButton(
                          onPressed: () => _showEditEquipmentDialog(eq),
                          icon: Icon(
                            Symbols.edit,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTheme.gutterSm),
                ],
                const SizedBox(height: AppTheme.gutterMd),
                ElSafyCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${l10n.serviceHistoryTitle} · ${selected.name}',
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppTheme.gutterSm),
                      logsAsync.when(
                        loading: () => const LinearProgressIndicator(),
                        error: (_, _) => Text(l10n.errorGeneric),
                        data: (logs) {
                          if (logs.isEmpty) {
                            return Text(
                              l10n.noServiceHistory,
                              style: textTheme.bodySmall,
                            );
                          }
                          return Column(
                            children: [
                              for (final log in logs)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: AppTheme.gutterXs),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(log.description,
                                                style: textTheme.bodyMedium),
                                            Text(
                                              DateFormat.yMMMd(locale)
                                                  .format(log.performedAt),
                                              style: textTheme.bodySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        CurrencyFormatter.formatEgp(
                                          log.cost,
                                          locale: locale,
                                        ),
                                        style: textTheme.titleSmall,
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTheme.gutterLg),
                ElSafyCard(
                  child: Form(
                    key: _logFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(l10n.logMaintenanceTitle,
                            style: textTheme.titleLarge),
                        const SizedBox(height: AppTheme.gutterMd),
                        Text(
                          '${l10n.equipmentLabel}: ${selected.name}',
                          style: textTheme.labelMedium?.copyWith(
                            color: AppSemanticColors.of(context).accentHighlight,
                          ),
                        ),
                        const SizedBox(height: AppTheme.gutterMd),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.costEgpLabel,
                                      style: textTheme.labelMedium),
                                  const SizedBox(height: AppTheme.gutterXs),
                                  TextFormField(
                                    controller: _costCtrl,
                                    keyboardType: TextInputType.number,
                                    validator: (v) {
                                      final parsed =
                                          CurrencyFormatter.parseNumber(v);
                                      if (parsed == null || parsed < 0) {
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
                                  Text(l10n.nextServiceLabel,
                                      style: textTheme.labelMedium),
                                  const SizedBox(height: AppTheme.gutterXs),
                                  OutlinedButton.icon(
                                    onPressed: _pickNextService,
                                    icon: const Icon(
                                        Symbols.calendar_today,
                                        size: 16),
                                    label: Text(
                                      DateFormat.yMd(locale)
                                          .format(_nextServiceDate),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTheme.gutterMd),
                        DropdownButtonFormField<EquipmentStatus>(
                          isExpanded: true,
                          initialValue: _newStatus,
                          items: EquipmentStatus.values
                              .map(
                                (s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(_statusLabel(s, l10n)),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _newStatus = v);
                          },
                        ),
                        const SizedBox(height: AppTheme.gutterMd),
                        Text(l10n.workPerformedLabel,
                            style: textTheme.labelMedium),
                        const SizedBox(height: AppTheme.gutterXs),
                        TextFormField(
                          controller: _descCtrl,
                        ),
                        if (actionState is MaintenanceError) ...[
                          const SizedBox(height: AppTheme.gutterSm),
                          Text(
                            actionState.error.message,
                            style: textTheme.bodySmall
                                ?.copyWith(color: scheme.error),
                          ),
                        ],
                        const SizedBox(height: AppTheme.gutterLg),
                        ElSafyButton(
                          label: l10n.saveMaintenanceLog,
                          isLoading: actionState is MaintenanceSubmitting,
                          onPressed: () => _submitLog(selected),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
