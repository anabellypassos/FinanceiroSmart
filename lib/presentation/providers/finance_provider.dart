import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/finance_repository.dart';
import '../../data/models/transaction_model.dart';

// Provider do Repositório
final financeRepositoryProvider = Provider((ref) => FinanceRepository());

// Provider do Saldo (AsyncValue lida com Loading e Erro automaticamente)
final balanceProvider = FutureProvider<double>((ref) async {
  return ref.watch(financeRepositoryProvider).getBalance();
});

// Provider da Lista de Transações
final transactionsProvider = FutureProvider<List<TransactionModel>>((ref) async {
  return ref.watch(financeRepositoryProvider).fetchTransactions();
});