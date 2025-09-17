import 'package:injectable/injectable.dart';

import '../../chefilm/domain/entities.dart';

abstract class FeedsRepository {
  Future<List<MovieItem>> getHomeFeed();
}

@LazySingleton(as: FeedsRepository)
class MockFeedsRepository implements FeedsRepository {
  @override
  Future<List<MovieItem>> getHomeFeed() async {
    // Mock data from React mockRes.js
    return [
      MovieItem(
        id: 1,
        title: 'Superman 2025',
        tag: 'Trending',
        posterUrl: 'assets/images/img_home_thumbnail_2.svg',
        stats: const MovieStats(likes: '2.3K', dislikes: '680', funny: '1.6K'),
        reviews: const [
          ReviewItem(
            id: 1,
            user: UserProfile(name: 'An Nguyễn', avatarUrl: 'assets/images/img_avatar.svg'),
            content: 'Mạch phim khá ổn, tone nghiêm túc, đúng chất DC. Nhưng kịch bản còn lỗ hổng. Visual đẹp nhưng chỉ che lấp được vài điểm yếu. Nhân vật hơi thiếu cảm xúc. Hành động cháy nổ đủ dùng, CGI hoành tráng nhưng chưa ấn tượng.',
            stats: ReviewStats(likeCount: 68, commentCount: 22, shareCount: 18),
          ),
          ReviewItem(
            id: 2,
            user: UserProfile(name: 'Huy Hoàng', avatarUrl: 'assets/images/img_avatar_2.svg'),
            content: 'Visual đẹp nhưng chỉ che lấp được vài điểm yếu. Nhân vật hơi thiếu cảm xúc.',
            stats: ReviewStats(likeCount: 62, commentCount: 18, shareCount: 14),
          ),
          ReviewItem(
            id: 3,
            user: UserProfile(name: 'Lan Phương', avatarUrl: 'assets/images/img_avatar.svg'),
            content: 'Hành động cháy nổ đủ dùng, CGI hoành tráng nhưng chưa ấn tượng.',
            stats: ReviewStats(likeCount: 54, commentCount: 16, shareCount: 12),
          ),
        ],
      ),
      MovieItem(
        id: 2,
        title: 'Batman: Shadow War',
        tag: 'Trending',
        posterUrl: 'assets/images/img_home_thumbnail.svg',
        stats: const MovieStats(likes: '3.1K', dislikes: '420', funny: '1.2K'),
        reviews: const [
          ReviewItem(
            id: 1,
            user: UserProfile(name: 'Quốc Anh', avatarUrl: 'assets/images/img_avatar_2.svg'),
            content: 'Một Batman u ám và tăm tối đúng nghĩa. Gotham hiện lên đầy ám ảnh.',
            stats: ReviewStats(likeCount: 72, commentCount: 24, shareCount: 19),
          ),
          ReviewItem(
            id: 2,
            user: UserProfile(name: 'Thảo Nhi', avatarUrl: 'assets/images/img_avatar_3.svg'),
            content: 'Kịch bản chặt chẽ, twist bất ngờ nhưng hơi dài dòng.',
            stats: ReviewStats(likeCount: 60, commentCount: 20, shareCount: 15),
          ),
        ],
      ),
      MovieItem(
        id: 3,
        title: 'Wonder Woman: Rebirth',
        tag: 'Trending',
        posterUrl: 'assets/images/img_home_thumbnail_3.svg',
        stats: const MovieStats(likes: '4.5K', dislikes: '510', funny: '2.3K'),
        reviews: const [
          ReviewItem(
            id: 1,
            user: UserProfile(name: 'Ngọc Anh', avatarUrl: 'assets/images/img_avatar.svg'),
            content: 'Gal Gadot tiếp tục tỏa sáng, thần thái không thể chê.',
            stats: ReviewStats(likeCount: 85, commentCount: 30, shareCount: 21),
          ),
        ],
      ),
      MovieItem(
        id: 4,
        title: 'The Flashpoint',
        tag: 'Trending',
        posterUrl: 'assets/images/img_home_thumbnail_4.svg',
        stats: const MovieStats(likes: '2.9K', dislikes: '710', funny: '1.9K'),
        reviews: const [
          ReviewItem(
            id: 1,
            user: UserProfile(name: 'Bảo Châu', avatarUrl: 'assets/images/img_avatar_2.svg'),
            content: 'Ý tưởng đa vũ trụ hay, nhưng triển khai còn hơi rối.',
            stats: ReviewStats(likeCount: 61, commentCount: 18, shareCount: 13),
          ),
        ],
      ),
      MovieItem(
        id: 5,
        title: 'Aquaman: Lost Kingdom',
        tag: 'Trending',
        posterUrl: 'assets/images/img_home_thumbnail_5.svg',
        stats: const MovieStats(likes: '3.8K', dislikes: '590', funny: '2.1K'),
        reviews: const [
          ReviewItem(
            id: 1,
            user: UserProfile(name: 'Minh Quân', avatarUrl: 'assets/images/img_avatar_3.svg'),
            content: 'Dưới nước đẹp mê ly, nhưng cốt truyện hơi đơn giản.',
            stats: ReviewStats(likeCount: 58, commentCount: 16, shareCount: 12),
          ),
        ],
      ),
    ];
  }
}


