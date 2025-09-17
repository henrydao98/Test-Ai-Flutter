import 'package:base_bloc_3/base/base_widget.dart';
import 'package:base_bloc_3/base/bloc/bloc_status.dart';
import 'package:base_bloc_3/features/chefilm/presentation/bloc/feeds_bloc.dart';
import 'package:base_bloc_3/di/di_setup.dart';
import 'package:base_bloc_3/features/chefilm/presentation/widgets/feed_movie_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeedsPage extends StatelessWidget {
  const FeedsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FeedsBloc>()..add(FeedsEventLoad()),
      child: const _FeedsView(),
    );
  }
}

class _FeedsView extends StatelessWidget {
  const _FeedsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeedsBloc, FeedsState>(
      builder: (context, state) {
        if (state.status == BaseStateStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == BaseStateStatus.failed) {
          return Center(child: Text(state.message ?? 'Error'));
        }
        return ListView.builder(
          itemCount: state.movies.length,
          itemBuilder: (context, index) => FeedMovieCard(movie: state.movies[index]),
        );
      },
    );
  }
}


