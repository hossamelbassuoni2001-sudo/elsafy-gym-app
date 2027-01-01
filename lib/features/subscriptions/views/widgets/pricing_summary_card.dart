import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/el_safy_card.dart';

/// Pricing breakdown card in [NewSubscriptionScreen].
class PricingSummaryCard extends StatelessWidget {
  const PricingSummaryCard({
    super.key,
    required this.basePrice,
    required this.discountAmount,
    required this.finalTotal,
    this.discountTitle,
  });

  final double basePrice;
  final double discountAmount;
  final double finalTotal;
  final String? discountTitle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;

    final semantic = AppSemanticColors.of(context);

    return ElSafyCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(l10n.basePrice, style: textTheme.bodyMedium)),
              const SizedBox(width: AppTheme.gutterSm),
              Text(
                CurrencyFormatter.formatEgp(basePrice, locale: locale),
                style: textTheme.titleMedium,
              ),
            ],
          ),
          if (discountAmount > 0) ...[
            const SizedBox(height: AppTheme.gutterSm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    discountTitle ?? l10n.discountLabel,
                    style:
                        textTheme.bodyMedium?.copyWith(color: semantic.success),
                  ),
                ),
                const SizedBox(width: AppTheme.gutterSm),
                Text(
                  '-${CurrencyFormatter.formatEgp(discountAmount, locale: locale)}',
                  style: textTheme.titleMedium?.copyWith(
                    color: semantic.success,
                  ),
                ),
              ],
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppTheme.gutterSm),
            child: Divider(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(l10n.finalTotal, style: textTheme.titleLarge)),
              const SizedBox(width: AppTheme.gutterSm),
              Text(
                CurrencyFormatter.formatEgp(finalTotal, locale: locale),
                style: textTheme.headlineMedium?.copyWith(
                  color: semantic.accentHighlight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
