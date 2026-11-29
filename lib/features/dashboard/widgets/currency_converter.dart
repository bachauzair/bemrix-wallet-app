import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fintech_wallet/core/theme/app_theme.dart';

class CurrencyConverter extends StatefulWidget {
  const CurrencyConverter({super.key});

  @override
  State<CurrencyConverter> createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverter> {
  String _fromCurrency = 'USD';
  String _toCurrency = 'EUR';
  double _amount = 1000.0;

  // Dummy rates relative to USD
  final Map<String, double> _rates = {
    'USD': 1.0,
    'EUR': 0.85,
    'GBP': 0.73,
    'JPY': 110.0,
    'AUD': 1.35,
  };

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
  }

  double get _convertedAmount {
    final fromRate = _rates[_fromCurrency]!;
    final toRate = _rates[_toCurrency]!;
    // amount in USD
    final inUsd = _amount / fromRate;
    return inUsd * toRate;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withAlpha(200),
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.glassBorder.withAlpha(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Currency Converter', style: AppTypography.titleLarge),
              Icon(Iconsax.chart, color: AppColors.primary, size: 20),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _CurrencyInput(
                  currency: _fromCurrency,
                  amount: _amount,
                  isEditable: true,
                  onChanged: (val) {
                    setState(() {
                      _amount = double.tryParse(val) ?? 0;
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: _swapCurrencies,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withAlpha(25),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Iconsax.arrow_swap_horizontal, color: AppColors.primary, size: 20),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CurrencyInput(
                  currency: _toCurrency,
                  amount: _convertedAmount,
                  isEditable: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CurrencyInput extends StatelessWidget {
  final String currency;
  final double amount;
  final bool isEditable;
  final ValueChanged<String>? onChanged;

  const _CurrencyInput({
    required this.currency,
    required this.amount,
    required this.isEditable,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight.withAlpha(150),
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
                child: Center(
                  child: Text(
                    currency[0],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  currency, 
                  style: AppTypography.labelLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Iconsax.arrow_down_1, size: 14, color: AppColors.textSecondary),
            ],
          ),
          const SizedBox(height: 12),
          if (isEditable)
            TextField(
              controller: TextEditingController(text: amount.toStringAsFixed(0))..selection = TextSelection.collapsed(offset: amount.toStringAsFixed(0).length),
              onChanged: onChanged,
              keyboardType: TextInputType.number,
              style: AppTypography.headlineLarge,
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            )
          else
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: amount, end: amount),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, child) {
                  return Text(
                    value.toStringAsFixed(2),
                    style: AppTypography.headlineLarge.copyWith(color: AppColors.primaryLight),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
