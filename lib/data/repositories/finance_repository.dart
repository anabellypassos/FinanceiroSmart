import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction_model.dart';

class FinanceRepository {
  final _supabase = Supabase.instance.client;

  // Busca todas as transações do usuário logado
  Future<List<TransactionModel>> fetchTransactions() async {
    final response = await _supabase
        .from('transactions')
        .select()
        .order('date', ascending: false);
    
    return (response as List)
        .map((json) => TransactionModel.fromJson(json))
        .toList();
  }

  // Busca o saldo do perfil
  Future<double> getBalance() async {
    final userId = _supabase.auth.currentUser!.id;
    final response = await _supabase
        .from('profiles')
        .select('total_balance')
        .eq('id', userId)
        .single();
    
    return (response['total_balance'] as num).toDouble();
  }
}