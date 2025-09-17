import 'package:base_bloc_3/base/bloc/bloc_status.dart';
import 'package:base_bloc_3/features/chefilm/presentation/bloc/feeds_bloc.dart';
import 'package:base_bloc_3/di/di_setup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FeedsBloc>()..add(FeedsEventLoad()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  late final PageController _controller;
  double _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.86);
    _controller.addListener(() {
      setState(() => _currentPage = _controller.page ?? 0);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang Chủ')),
      body: BlocBuilder<FeedsBloc, FeedsState>(
        builder: (context, state) {
          if (state.status == BaseStateStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == BaseStateStatus.failed) {
            return Center(child: Text(state.message ?? 'Error'));
          }
          if (state.movies.isEmpty) {
            return const Center(child: Text('No data'));
          }

          return Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: state.movies.length,
                  itemBuilder: (context, index) {
                    final movie = state.movies[index];
                    final delta = (index - _currentPage).abs();
                    final scale = (1 - (delta * 0.08).clamp(0, 0.2)).toDouble();
                    final opacity = (1 - (delta * 0.3).clamp(0, 0.6)).toDouble();
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                      child: Transform.scale(
                        scale: scale,
                        child: Opacity(
                          opacity: opacity,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Theme.of(context).colorScheme.primary.withOpacity(0.08),
                                  Theme.of(context).colorScheme.secondary.withOpacity(0.06),
                                ],
                              ),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              elevation: 2,
                              borderRadius: BorderRadius.circular(16),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.movie, size: 56),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(movie.title, style: Theme.of(context).textTheme.titleLarge),
                                              Text(movie.tag, style: Theme.of(context).textTheme.bodySmall),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Row(children: [const Icon(Icons.thumb_up_alt_outlined, size: 18), const SizedBox(width: 4), Text(movie.stats.likes)]),
                                        const SizedBox(width: 16),
                                        Row(children: [const Icon(Icons.thumb_down_alt_outlined, size: 18), const SizedBox(width: 4), Text(movie.stats.dislikes)]),
                                        const SizedBox(width: 16),
                                        Row(children: [const Icon(Icons.emoji_emotions_outlined, size: 18), const SizedBox(width: 4), Text(movie.stats.funny)]),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              _DotsIndicator(length: state.movies.length, index: _currentPage.round()),
              const SizedBox(height: 12),
            ],
          );
        },
      ),
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  final int length;
  final int index;
  const _DotsIndicator({required this.length, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (i) {
        final isActive = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: isActive ? 20 : 8,
          decoration: BoxDecoration(
            color: isActive ? Theme.of(context).colorScheme.primary : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}


