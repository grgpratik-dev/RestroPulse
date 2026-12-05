import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restropulse/src/features/profile/domain/entities/profile_details.dart';
import 'package:restropulse/src/features/profile/domain/usecases/send_problem_report_usecase.dart';

part 'report_problem_cubit.freezed.dart';

enum ReportProblemStatus { idle, sending, sent, failure }

@freezed
abstract class ReportProblemState with _$ReportProblemState {
  const factory ReportProblemState({
    @Default(ReportProblemStatus.idle) ReportProblemStatus status,
    String? message,
  }) = _ReportProblemState;
}

/// Sends one problem report.
final class ReportProblemCubit extends Cubit<ReportProblemState> {
  ReportProblemCubit(this._send) : super(const ReportProblemState());

  final SendProblemReportUsecase _send;

  Future<void> send({
    required SupportArea area,
    required String subject,
    required String description,
  }) async {
    if (state.status == ReportProblemStatus.sending) return;
    emit(state.copyWith(status: ReportProblemStatus.sending, message: null));
    final result = await _send((
      area: area,
      subject: subject,
      description: description,
    ));
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => state.copyWith(
          status: ReportProblemStatus.failure,
          message: failure.message,
        ),
        (_) => state.copyWith(status: ReportProblemStatus.sent),
      ),
    );
  }
}
