class UserProfile {
  final String name;
  final String avatarUrl;

  const UserProfile({required this.name, required this.avatarUrl});
}

class ReviewStats {
  final int likeCount;
  final int commentCount;
  final int shareCount;

  const ReviewStats({required this.likeCount, required this.commentCount, required this.shareCount});
}

class ReviewItem {
  final int id;
  final UserProfile user;
  final String content;
  final ReviewStats stats;

  const ReviewItem({required this.id, required this.user, required this.content, required this.stats});
}

class MovieStats {
  final String likes;
  final String dislikes;
  final String funny;

  const MovieStats({required this.likes, required this.dislikes, required this.funny});
}

class MovieItem {
  final int id;
  final String title;
  final String tag;
  final String posterUrl;
  final MovieStats stats;
  final List<ReviewItem> reviews;

  const MovieItem({required this.id, required this.title, required this.tag, required this.posterUrl, required this.stats, required this.reviews});
}


