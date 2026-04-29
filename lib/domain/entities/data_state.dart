import 'package:test_app/shared/domain/enums/enums.dart';

abstract class DataState<T> {
  const DataState({
    this.data,
    this.error,
    this.stateChecker,
  });

  final T? data;
  final dynamic error;
  final StateCheckerEnum? stateChecker;
}

class DataInitial<T> extends DataState<T> {
  const DataInitial() : super(stateChecker: StateCheckerEnum.initial);
}

class DataLoading<T> extends DataState<T> {
  const DataLoading() : super(stateChecker: StateCheckerEnum.loading);
}

class DataSuccess<T> extends DataState<T> {
  const DataSuccess(T data)
      : super(data: data, stateChecker: StateCheckerEnum.done);
}

class DataFailed<T> extends DataState<T> {
  DataFailed(dynamic error)
      : super(error: error, stateChecker: StateCheckerEnum.failed);
}
