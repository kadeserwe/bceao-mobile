import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_filter.dart';

class TransactionSearch {

  TransactionSearch({
    this.filter,
    this.keyWord,
  });
  TransactionFilter? filter;
  String? keyWord;

  TransactionSearch.fromJson(Map<String, dynamic> json){
    filter = json['filter'] as TransactionFilter ?;
    keyWord = json['keyWord'] as String ?;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['filter'] = filter != null ? filter!.toJson() : null;
    data['keyWord'] = keyWord;
    return data;
  }
}