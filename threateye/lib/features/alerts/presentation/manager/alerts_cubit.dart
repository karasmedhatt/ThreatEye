import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_alerts_usecase.dart';
import 'alerts_state.dart';

class AlertsCubit extends Cubit<AlertsState> {
  final GetAlertsUseCase getAlertsUseCase;

  AlertsCubit({required this.getAlertsUseCase}) : super(AlertsInitial());

  Future<void> loadAlerts() async {
    emit(AlertsLoading());
    try {
      final alerts = await getAlertsUseCase();
      emit(AlertsLoaded(alerts));
    } catch (e) {
      emit(AlertsError(e.toString()));
    }
  }
}
