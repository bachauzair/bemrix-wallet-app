import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

/// Transaction Category Enum
enum TransactionCategory {
  food,
  transfer,
  subscription,
  shopping,
  transport,
  salary,
  freelance,
  entertainment,
}

/// Transaction Type Enum
enum TransactionType { income, expense }

/// Transaction Model
class Transaction {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;
  final String? avatarUrl;

  const Transaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.avatarUrl,
  });

  IconData get categoryIcon {
    switch (category) {
      case TransactionCategory.food:
        return Iconsax.coffee;
      case TransactionCategory.transfer:
        return Iconsax.arrow_swap_horizontal;
      case TransactionCategory.subscription:
        return Iconsax.card;
      case TransactionCategory.shopping:
        return Iconsax.bag_2;
      case TransactionCategory.transport:
        return Iconsax.car;
      case TransactionCategory.salary:
        return Iconsax.wallet_3;
      case TransactionCategory.freelance:
        return Iconsax.code;
      case TransactionCategory.entertainment:
        return Iconsax.video_play;
    }
  }

  Color get categoryColor {
    switch (category) {
      case TransactionCategory.food:
        return const Color(0xFFFF6B6B);
      case TransactionCategory.transfer:
        return const Color(0xFF6C5CE7);
      case TransactionCategory.subscription:
        return const Color(0xFF00D2FF);
      case TransactionCategory.shopping:
        return const Color(0xFFFFAB40);
      case TransactionCategory.transport:
        return const Color(0xFF26A69A);
      case TransactionCategory.salary:
        return const Color(0xFF00E676);
      case TransactionCategory.freelance:
        return const Color(0xFF7C4DFF);
      case TransactionCategory.entertainment:
        return const Color(0xFFFF4081);
    }
  }
}

/// Card Model
class WalletCard {
  final String id;
  final String cardNumber;
  final String holderName;
  final String expiryDate;
  final String cvv;
  final double balance;
  final String cardType;

  const WalletCard({
    required this.id,
    required this.cardNumber,
    required this.holderName,
    required this.expiryDate,
    required this.cvv,
    required this.balance,
    required this.cardType,
  });

  String get maskedNumber {
    final parts = cardNumber.split(' ');
    if (parts.length == 4) {
      return '•••• •••• •••• ${parts[3]}';
    }
    return cardNumber;
  }
}

/// User Profile Model
class UserProfile {
  final String name;
  final String email;
  final String avatarInitials;

  const UserProfile({
    required this.name,
    required this.email,
    required this.avatarInitials,
  });
}

/// Weekly Spending Data
class SpendingData {
  final String day;
  final double amount;

  const SpendingData({required this.day, required this.amount});
}
