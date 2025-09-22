import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:tourist/models/transaction/transaction.dart';
import 'package:tourist/services/transactions_service.dart';

class TransactionsNotifier with ChangeNotifier {
  final _transactionsService = GetIt.I.get<TransactionsService>();

  bool _hasError = false;
  bool _isLoading = false;
  List<Transaction> _transactions = [];

  bool get hasError => _hasError;
  bool get isLoading => _isLoading;
  List<Transaction> get transactions => _transactions;

  int _page = 1;
  bool _canLoadMore = false;

  int? _userId;

  Future<void> reset() async {
    _isLoading = false;
    _hasError = false;
    _transactions = [];
    _userId = null;
    _page = 1;
    _canLoadMore = false;
  }

  Future<void> load([int? userId]) async {
    if (userId != null) {
      if (_userId == userId) return;

      _userId = userId;
    }

    try {
      _page = 1;
      _canLoadMore = false;
      _isLoading = true;
      _hasError = false;
      notifyListeners();

      _transactions = await _transactionsService.getTransactions(_page);

      if (_transactions.length == 10) {
        _canLoadMore = true;
        _page++;
      }
    } catch (e) {
      _hasError = true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (_canLoadMore) {
      _canLoadMore = false;
      _page++;

      final newTransactions = await _transactionsService.getTransactions(_page);

      _transactions.addAll(newTransactions);

      _canLoadMore = newTransactions.length == 10;
      notifyListeners();
    }
  }
}
