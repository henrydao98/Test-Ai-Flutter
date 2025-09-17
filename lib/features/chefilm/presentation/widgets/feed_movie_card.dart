import 'package:flutter/material.dart';

import '../../domain/entities.dart';

class FeedMovieCard extends StatelessWidget {
  final MovieItem movie;
  const FeedMovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final firstReview = movie.reviews.isNotEmpty ? movie.reviews.first : null;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.movie, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(movie.title, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(movie.tag, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _Stat(icon: Icons.thumb_up_alt_outlined, label: movie.stats.likes),
                const SizedBox(width: 16),
                _Stat(icon: Icons.thumb_down_alt_outlined, label: movie.stats.dislikes),
                const SizedBox(width: 16),
                _Stat(icon: Icons.emoji_emotions_outlined, label: movie.stats.funny),
              ],
            ),
            if (firstReview != null) ...[
              const SizedBox(height: 12),
              const Divider(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(child: Icon(Icons.person)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(firstReview.user.name, style: Theme.of(context).textTheme.labelLarge),
                        const SizedBox(height: 6),
                        Text(firstReview.content, maxLines: 3, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _Stat(icon: Icons.thumb_up_alt_outlined, label: firstReview.stats.likeCount.toString()),
                            const SizedBox(width: 16),
                            _Stat(icon: Icons.mode_comment_outlined, label: firstReview.stats.commentCount.toString()),
                            const SizedBox(width: 16),
                            _Stat(icon: Icons.share_outlined, label: firstReview.stats.shareCount.toString()),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              )
            ]
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Stat({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 4),
        Text(label),
      ],
    );
  }
}


