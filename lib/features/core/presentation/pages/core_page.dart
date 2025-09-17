import 'package:base_bloc_3/features/core/presentation/bloc/core_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../base/base_widget.dart';
import '../../../../common/index.dart';
import '../../../../routes/app_routes.dart';
import '../../../chefilm/presentation/pages/feeds_page.dart';
import '../../../chefilm/presentation/pages/trending_page.dart';
import '../../../chefilm/presentation/pages/suggest_movies_page.dart';
import '../../../chefilm/presentation/pages/top_reviewers_page.dart';
import '../../../chefilm/presentation/pages/theory_corner_page.dart';
import '../../../chefilm/presentation/pages/home_page.dart';

class CorePage extends StatefulWidget {
  const CorePage({Key? key}) : super(key: key);

  @override
  State<CorePage> createState() => _CorePageState();
}

class _CorePageState
    extends BaseState<CorePage, CoreEvent, CoreState, CoreBloc> {
  @override
  Widget renderUI(BuildContext context) {
    return const BaseScaffold(
      body: _Screens(),
      bottomNavigation: _XBottomNavigationBar(),
    );
  }
}

class _Screens extends StatelessWidget {
  const _Screens();

  @override
  Widget build(BuildContext context) {
    final index = context.select((CoreBloc bloc) => bloc.state.index);
    return IndexedStack(
      index: index,
      children: const [
        HomePage(),
        FeedsPage(),
        TrendingPage(),
        SuggestMoviesPage(),
        TopReviewersPage(),
        TheoryCornerPage(),
      ],
    );
  }
}

class _XBottomNavigationBar extends StatelessWidget {
  const _XBottomNavigationBar();

  @override
  Widget build(BuildContext context) {
    final bloc = context.select((CoreBloc bloc) => bloc);
    final index = context.select((CoreBloc bloc) => bloc.state.index);
    return BottomNavigationBar(
      iconSize: 32,
      backgroundColor: const Color(0xFFFAFAFA),
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      unselectedItemColor: Colors.greenAccent,
      fixedColor: Colors.purple,
      selectedFontSize: 12,
      items: [
        _buildBottomNavItem(
          label: 'Trang Chủ',
          icon: const Icon(Icons.home_outlined),
          activeIcon: const Icon(Icons.home),
        ),
        _buildBottomNavItem(
          label: 'Feeds',
          icon: const Icon(Icons.dynamic_feed_outlined),
          activeIcon: const Icon(Icons.dynamic_feed),
        ),
        _buildBottomNavItem(
          label: 'Trending',
          icon: const Icon(Icons.trending_up_outlined),
          activeIcon: const Icon(Icons.trending_up),
        ),
        _buildBottomNavItem(
          label: 'Gợi Ý Phim',
          icon: const Icon(Icons.movie_outlined),
          activeIcon: const Icon(Icons.movie),
        ),
        _buildBottomNavItem(
          label: 'Top Reviewers',
          icon: const Icon(Icons.star_border),
          activeIcon: const Icon(Icons.star),
        ),
        _buildBottomNavItem(
          label: 'Góc Giả Thuyết',
          icon: const Icon(Icons.theaters_outlined),
          activeIcon: const Icon(Icons.theaters),
        ),
      ],
      currentIndex: index,
      onTap: (i) => bloc.add(CoreEvent.changeIndex(i)),
    );
  }
}

BottomNavigationBarItem _buildBottomNavItem(
    {required String label,
    required Widget icon,
    required Widget activeIcon,
    bool? showDot}) {
  return BottomNavigationBarItem(
    label: label,
    icon: SizedBox(
      height: 48.w,
      width: 48.w, //todo: constants
      child: Stack(
        children: [
          icon,
          Positioned(
            right: 2,
            top: 1,
            child: Visibility(
              visible: showDot ?? false,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          )
        ],
      ),
    ),
    activeIcon: Stack(
      children: [
        activeIcon,
        Positioned(
          right: 2,
          top: 1,
          child: Visibility(
            visible: showDot ?? false,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
        )
      ],
    ),
  );
}
