import 'package:base_bloc_3/base/bloc/base_bloc.dart';
import 'package:base_bloc_3/base/bloc/base_bloc_state.dart';
import 'package:base_bloc_3/base/bloc/bloc_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities.dart';
import '../../data/feeds_repository.dart';

sealed class FeedsEvent {}

class FeedsEventLoad extends FeedsEvent {}

class FeedsState extends BaseBlocState {
  final List<MovieItem> movies;

  const FeedsState({required super.status, super.message, this.movies = const []});

  FeedsState copyWith({BaseStateStatus? status, String? message, List<MovieItem>? movies}) {
    return FeedsState(
      status: status ?? this.status,
      message: message ?? this.message,
      movies: movies ?? this.movies,
    );
  }
}

@injectable
class FeedsBloc extends BaseBloc<FeedsEvent, FeedsState> {
  final FeedsRepository repository;

  FeedsBloc(this.repository) : super(const FeedsState(status: BaseStateStatus.init)) {
    on<FeedsEventLoad>(_onLoad);
  }

  Future<void> _onLoad(FeedsEventLoad event, Emitter<FeedsState> emit) async {
    emit(state.copyWith(status: BaseStateStatus.loading));
    try {
      final movies = await repository.getHomeFeed();
      emit(state.copyWith(status: BaseStateStatus.success, movies: movies));
    } catch (e) {
      emit(state.copyWith(status: BaseStateStatus.failed, message: e.toString()));
    }
  }
}


