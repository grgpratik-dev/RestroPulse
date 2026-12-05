import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/features/costs/domain/usecases/get_receipt_url_usecase.dart';

/// The link to show an expense's receipt: null until loaded, or when the
/// expense has none or the link could not be made.
final class ExpenseReceiptCubit extends Cubit<String?> {
  ExpenseReceiptCubit(this._receiptUrl) : super(null);

  final GetReceiptUrlUsecase _receiptUrl;

  Future<void> load(String? path) async {
    if (path == null) return;
    final result = await _receiptUrl(path);
    if (isClosed) return;
    emit(result.toNullable());
  }
}
