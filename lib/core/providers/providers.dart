import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fintech_wallet/core/models/models.dart';

// ──────────────────────────────────────────────
// User Profile Provider
// ──────────────────────────────────────────────
final userProfileProvider = Provider<UserProfile>((ref) {
  return const UserProfile(
    name: 'Alexander Mitchell',
    email: 'alex.mitchell@bemrix.com',
    avatarInitials: 'AM',
  );
});

// ──────────────────────────────────────────────
// Wallet Card Provider
// ──────────────────────────────────────────────
final walletCardProvider = Provider<WalletCard>((ref) {
  return const WalletCard(
    id: 'card_001',
    cardNumber: '4532 8921 0045 7839',
    holderName: 'ALEXANDER MITCHELL',
    expiryDate: '09/28',
    cvv: '***',
    balance: 24856.50,
    cardType: 'VISA',
  );
});

// ──────────────────────────────────────────────
// Balance Provider
// ──────────────────────────────────────────────
final balanceProvider = Provider<double>((ref) {
  return ref.watch(walletCardProvider).balance;
});

// ──────────────────────────────────────────────
// Transactions Provider
// ──────────────────────────────────────────────
final transactionsProvider = Provider<List<Transaction>>((ref) {
  return [
    Transaction(
      id: 'tx_001',
      title: 'Starbucks Coffee',
      subtitle: 'Food & Drinks',
      amount: 5.40,
      type: TransactionType.expense,
      category: TransactionCategory.food,
      date: DateTime(2026, 10, 6, 8, 30),
    ),
    Transaction(
      id: 'tx_002',
      title: 'Salary — BEMRIX Inc.',
      subtitle: 'Monthly Salary',
      amount: 8500.00,
      type: TransactionType.income,
      category: TransactionCategory.salary,
      date: DateTime(2026, 10, 5, 9, 0),
    ),
    Transaction(
      id: 'tx_003',
      title: 'Netflix Premium',
      subtitle: 'Subscription',
      amount: 15.99,
      type: TransactionType.expense,
      category: TransactionCategory.subscription,
      date: DateTime(2026, 10, 4, 14, 20),
    ),
    Transaction(
      id: 'tx_004',
      title: 'Transfer to Sarah',
      subtitle: 'Bank Transfer',
      amount: 250.00,
      type: TransactionType.expense,
      category: TransactionCategory.transfer,
      date: DateTime(2026, 10, 4, 11, 45),
    ),
    Transaction(
      id: 'tx_005',
      title: 'Uber Ride',
      subtitle: 'Transportation',
      amount: 18.75,
      type: TransactionType.expense,
      category: TransactionCategory.transport,
      date: DateTime(2026, 10, 3, 19, 15),
    ),
    Transaction(
      id: 'tx_006',
      title: 'Freelance Payment',
      subtitle: 'UI/UX Project',
      amount: 1200.00,
      type: TransactionType.income,
      category: TransactionCategory.freelance,
      date: DateTime(2026, 10, 3, 10, 0),
    ),
    Transaction(
      id: 'tx_007',
      title: 'Apple Store',
      subtitle: 'Shopping',
      amount: 349.99,
      type: TransactionType.expense,
      category: TransactionCategory.shopping,
      date: DateTime(2026, 10, 2, 16, 30),
    ),
    Transaction(
      id: 'tx_008',
      title: 'Spotify Family',
      subtitle: 'Subscription',
      amount: 16.99,
      type: TransactionType.expense,
      category: TransactionCategory.subscription,
      date: DateTime(2026, 10, 1, 12, 0),
    ),
    Transaction(
      id: 'tx_009',
      title: 'Whole Foods Market',
      subtitle: 'Groceries',
      amount: 87.30,
      type: TransactionType.expense,
      category: TransactionCategory.food,
      date: DateTime(2026, 9, 30, 18, 45),
    ),
    Transaction(
      id: 'tx_010',
      title: 'Cinema Tickets',
      subtitle: 'Entertainment',
      amount: 32.00,
      type: TransactionType.expense,
      category: TransactionCategory.entertainment,
      date: DateTime(2026, 9, 30, 20, 0),
    ),
  ];
});

// ──────────────────────────────────────────────
// Weekly Spending Data Provider
// ──────────────────────────────────────────────
final weeklySpendingProvider = Provider<List<SpendingData>>((ref) {
  return const [
    SpendingData(day: 'Mon', amount: 120),
    SpendingData(day: 'Tue', amount: 340),
    SpendingData(day: 'Wed', amount: 180),
    SpendingData(day: 'Thu', amount: 450),
    SpendingData(day: 'Fri', amount: 280),
    SpendingData(day: 'Sat', amount: 520),
    SpendingData(day: 'Sun', amount: 190),
  ];
});

// ──────────────────────────────────────────────
// Monthly Spending by Category
// ──────────────────────────────────────────────
final categorySpendingProvider =
    Provider<Map<TransactionCategory, double>>((ref) {
  return {
    TransactionCategory.food: 425.50,
    TransactionCategory.subscription: 89.97,
    TransactionCategory.transfer: 750.00,
    TransactionCategory.shopping: 849.99,
    TransactionCategory.transport: 156.25,
    TransactionCategory.entertainment: 120.00,
  };
});

// ──────────────────────────────────────────────
// Bottom Nav Index Provider
// ──────────────────────────────────────────────
final bottomNavIndexProvider = StateProvider<int>((ref) => 0);
