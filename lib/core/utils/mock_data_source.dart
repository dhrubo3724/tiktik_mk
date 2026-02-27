import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/feed/domain/entities/video_entity.dart';
import '../../features/comments/domain/entities/comment_entity.dart';

class MockDataSource {
  static final MockDataSource _instance = MockDataSource._internal();
  factory MockDataSource() => _instance;
  MockDataSource._internal();

  // Mock Users
  static final List<UserEntity> _users = [
    const UserEntity(
      id: 'u1',
      username: 'dance_queen_99',
      displayName: 'Aria Johnson',
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
      bio: '💃 Dance & lifestyle | Creator | Living my best life ✨',
      followersCount: 2400000,
      followingCount: 312,
      likesCount: 18500000,
      videosCount: 234,
      isVerified: true,
    ),
    const UserEntity(
      id: 'u2',
      username: 'foodie_adventures',
      displayName: 'Marcus Chen',
      avatarUrl: 'https://i.pravatar.cc/150?img=68',
      bio: '🍜 Food explorer | Travel blogger | 50+ countries 🌍',
      followersCount: 890000,
      followingCount: 144,
      likesCount: 7300000,
      videosCount: 456,
      isVerified: true,
    ),
    const UserEntity(
      id: 'u3',
      username: 'techwizard_dev',
      displayName: 'Sam Rivera',
      avatarUrl: 'https://i.pravatar.cc/150?img=12',
      bio: '💻 Software Engineer | Flutter Dev | Open Source ❤️',
      followersCount: 345000,
      followingCount: 230,
      likesCount: 2100000,
      videosCount: 89,
      isVerified: false,
    ),
    const UserEntity(
      id: 'u4',
      username: 'fitness_flex',
      displayName: 'Jordan Brooks',
      avatarUrl: 'https://i.pravatar.cc/150?img=33',
      bio:
          '💪 Personal Trainer | Nutrition Coach | Your fitness journey starts here!',
      followersCount: 1200000,
      followingCount: 89,
      likesCount: 9800000,
      videosCount: 678,
      isVerified: true,
    ),
    const UserEntity(
      id: 'u5',
      username: 'art_by_luna',
      displayName: 'Luna Martinez',
      avatarUrl: 'https://i.pravatar.cc/150?img=25',
      bio: '🎨 Digital Artist | Painter | Every day is a canvas',
      followersCount: 567000,
      followingCount: 421,
      likesCount: 4500000,
      videosCount: 312,
      isVerified: false,
    ),
    const UserEntity(
      id: 'u6',
      username: 'comedy_king_mike',
      displayName: 'Mike Thompson',
      avatarUrl: 'https://i.pravatar.cc/150?img=57',
      bio: '😂 Making you laugh one video at a time | Stand-up Comic',
      followersCount: 3100000,
      followingCount: 56,
      likesCount: 25000000,
      videosCount: 890,
      isVerified: true,
    ),
    const UserEntity(
      id: 'u7',
      username: 'nature_explorer',
      displayName: 'Priya Patel',
      avatarUrl: 'https://i.pravatar.cc/150?img=44',
      bio: '🌿 Wildlife Photographer | Nature Lover | Conservation advocate',
      followersCount: 780000,
      followingCount: 267,
      likesCount: 6200000,
      videosCount: 123,
      isVerified: false,
    ),
    const UserEntity(
      id: 'current_user',
      username: 'you_creator',
      displayName: 'You',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
      bio: '🎬 Content Creator | Love making videos!',
      followersCount: 12400,
      followingCount: 890,
      likesCount: 98000,
      videosCount: 45,
      isVerified: false,
    ),
  ];

  // Mock Videos using picsum for thumbnails and real video URLs
  static final List<VideoEntity> _videos = [
    VideoEntity(
      id: 'v1',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik1/400/700',
      description:
          'Watch this amazing butterfly transformation! 🦋 Nature is incredible #nature #butterfly #amazing #viral',
      tags: ['nature', 'butterfly', 'amazing', 'viral'],
      audioName: 'Butterfly Effect - Remix',
      audioArtist: 'Nature Beats',
      author: _users[0],
      likesCount: 1240000,
      commentsCount: 8420,
      sharesCount: 45000,
      bookmarksCount: 23000,
      viewsCount: 8900000,
      isLiked: false,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      duration: const Duration(seconds: 45),
    ),
    VideoEntity(
      id: 'v2',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik2/400/700',
      description:
          'Morning workout routine that changed my life 💪 Try this 7-minute challenge! #fitness #workout #challenge #gym',
      tags: ['fitness', 'workout', 'challenge', 'gym'],
      audioName: 'Power Up - Workout Mix',
      audioArtist: 'GymBeats',
      author: _users[3],
      likesCount: 892000,
      commentsCount: 6230,
      sharesCount: 34000,
      bookmarksCount: 89000,
      viewsCount: 5600000,
      isLiked: true,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      duration: const Duration(seconds: 60),
    ),
    VideoEntity(
      id: 'v3',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik3/400/700',
      description:
          'Street food in Tokyo is UNREAL 🍜🇯🇵 You need to try ramen from this tiny shop #food #tokyo #japan #travel',
      tags: ['food', 'tokyo', 'japan', 'travel'],
      audioName: 'Japan Lofi - Aesthetic',
      audioArtist: '@lofi.japan',
      author: _users[1],
      likesCount: 2100000,
      commentsCount: 15600,
      sharesCount: 78000,
      bookmarksCount: 145000,
      viewsCount: 14500000,
      isLiked: false,
      isBookmarked: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      duration: const Duration(seconds: 52),
    ),
    VideoEntity(
      id: 'v4',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik4/400/700',
      description:
          'This Flutter app took me 3 days to build 🚀 Full tutorial in comments! #flutter #coding #developer #programming',
      tags: ['flutter', 'coding', 'developer', 'programming'],
      audioName: 'Code & Chill',
      audioArtist: '@devbeats',
      author: _users[2],
      likesCount: 456000,
      commentsCount: 3890,
      sharesCount: 23000,
      bookmarksCount: 67000,
      viewsCount: 3200000,
      isLiked: false,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      duration: const Duration(seconds: 58),
    ),
    VideoEntity(
      id: 'v5',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik5/400/700',
      description:
          'Speedpainting a galaxy in 60 seconds ✨💫 #art #painting #digital #artist #galaxy',
      tags: ['art', 'painting', 'digital', 'artist', 'galaxy'],
      audioName: 'Starlight - Original',
      audioArtist: 'Luna M.',
      author: _users[4],
      likesCount: 3400000,
      commentsCount: 22100,
      sharesCount: 112000,
      bookmarksCount: 234000,
      viewsCount: 21000000,
      isLiked: true,
      isBookmarked: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 16)),
      duration: const Duration(seconds: 60),
    ),
    VideoEntity(
      id: 'v6',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik6/400/700',
      description:
          'When you forget your boss was in the meeting 😂😂😂 #comedy #relatable #work #funny #lol',
      tags: ['comedy', 'relatable', 'work', 'funny', 'lol'],
      audioName: 'awkward_silence.mp3',
      audioArtist: '@silenceguy',
      author: _users[5],
      likesCount: 5800000,
      commentsCount: 34500,
      sharesCount: 234000,
      bookmarksCount: 89000,
      viewsCount: 45000000,
      isLiked: false,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 20)),
      duration: const Duration(seconds: 28),
    ),
    VideoEntity(
      id: 'v7',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik7/400/700',
      description:
          'Baby elephant playing in mud 🐘❤️ This made my day! #animals #elephant #cute #wildlife #adorable',
      tags: ['animals', 'elephant', 'cute', 'wildlife', 'adorable'],
      audioName: 'Happy - Pharrell W.',
      audioArtist: 'Pharrell Williams',
      author: _users[6],
      likesCount: 1900000,
      commentsCount: 11200,
      sharesCount: 67000,
      bookmarksCount: 45000,
      viewsCount: 12000000,
      isLiked: false,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      duration: const Duration(seconds: 35),
    ),
    VideoEntity(
      id: 'v8',
      videoUrl:
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://picsum.photos/seed/tik8/400/700',
      description:
          'POV: you just discovered the best dance move 🎵💃 #dance #trending #viral #dancechallenge',
      tags: ['dance', 'trending', 'viral', 'dancechallenge'],
      audioName: 'As It Was - Harry Styles',
      audioArtist: 'Harry Styles',
      author: _users[0],
      likesCount: 7200000,
      commentsCount: 45600,
      sharesCount: 345000,
      bookmarksCount: 123000,
      viewsCount: 56000000,
      isLiked: true,
      isBookmarked: false,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      duration: const Duration(seconds: 15),
    ),
  ];

  static final Map<String, List<CommentEntity>> _comments = {
    'v1': [
      CommentEntity(
        id: 'c1',
        videoId: 'v1',
        author: _users[1],
        text:
            'This is absolutely mesmerizing! 😍 Nature never ceases to amaze me',
        likesCount: 4523,
        isLiked: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        replies: [
          CommentEntity(
            id: 'c1r1',
            videoId: 'v1',
            author: _users[0],
            text: 'Thank you! Took me 3 hours to get this shot 📸',
            likesCount: 1230,
            isLiked: false,
            createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
          ),
        ],
      ),
      CommentEntity(
        id: 'c2',
        videoId: 'v1',
        author: _users[2],
        text: 'I could watch this on loop all day 🦋',
        likesCount: 2100,
        isLiked: true,
        createdAt: DateTime.now().subtract(const Duration(minutes: 90)),
      ),
      CommentEntity(
        id: 'c3',
        videoId: 'v1',
        author: _users[3],
        text: 'What camera did you use? The quality is insane!',
        likesCount: 890,
        isLiked: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      CommentEntity(
        id: 'c4',
        videoId: 'v1',
        author: _users[4],
        text: 'Just beautiful. Art in its purest form 🎨',
        likesCount: 1567,
        isLiked: false,
        createdAt: DateTime.now().subtract(
          const Duration(hours: 2, minutes: 30),
        ),
      ),
    ],
    'v2': [
      CommentEntity(
        id: 'c5',
        videoId: 'v2',
        author: _users[0],
        text: 'Just did this workout and I\'m DEAD but in the best way 😭💪',
        likesCount: 3421,
        isLiked: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      CommentEntity(
        id: 'c6',
        videoId: 'v2',
        author: _users[4],
        text: 'How many times per week do you recommend this?',
        likesCount: 234,
        isLiked: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      CommentEntity(
        id: 'c7',
        videoId: 'v2',
        author: _users[5],
        text: 'Tried this with my morning coffee and I actually survived 😄',
        likesCount: 891,
        isLiked: true,
        createdAt: DateTime.now().subtract(
          const Duration(hours: 5, minutes: 20),
        ),
      ),
    ],
  };

  // Public API
  List<UserEntity> get users => _users;
  List<VideoEntity> get videos => _videos;

  UserEntity? getUserById(String id) {
    try {
      return _users.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  UserEntity get currentUser => _users.last;

  List<VideoEntity> getVideosByUserId(String userId) {
    return _videos.where((v) => v.author.id == userId).toList();
  }

  List<VideoEntity> getLikedVideosByUserId(String userId) {
    return _videos.where((v) => v.isLiked).toList();
  }

  List<CommentEntity> getCommentsByVideoId(String videoId) {
    return _comments[videoId] ?? _generateDefaultComments(videoId);
  }

  List<CommentEntity> _generateDefaultComments(String videoId) {
    return [
      CommentEntity(
        id: 'default_c1',
        videoId: videoId,
        author: _users[0],
        text: 'This is so amazing! 🔥',
        likesCount: 1230,
        isLiked: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      CommentEntity(
        id: 'default_c2',
        videoId: videoId,
        author: _users[1],
        text: 'Can\'t stop watching this on repeat 😍',
        likesCount: 876,
        isLiked: true,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      CommentEntity(
        id: 'default_c3',
        videoId: videoId,
        author: _users[2],
        text: 'Follow me for more content like this! ✨',
        likesCount: 234,
        isLiked: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
    ];
  }

  List<UserEntity> searchUsers(String query) {
    if (query.isEmpty) return [];
    final lq = query.toLowerCase();
    return _users
        .where(
          (u) =>
              u.username.toLowerCase().contains(lq) ||
              u.displayName.toLowerCase().contains(lq),
        )
        .toList();
  }

  List<VideoEntity> searchVideos(String query) {
    if (query.isEmpty) return [];
    final lq = query.toLowerCase();
    return _videos
        .where(
          (v) =>
              v.description.toLowerCase().contains(lq) ||
              v.tags.any((t) => t.toLowerCase().contains(lq)),
        )
        .toList();
  }

  List<String> getTrendingHashtags() {
    return [
      '#viral',
      '#fyp',
      '#trending',
      '#foryoupage',
      '#dance',
      '#comedy',
      '#food',
      '#travel',
      '#fitness',
      '#art',
      '#music',
      '#fashion',
      '#gaming',
      '#beauty',
      '#tech',
      '#nature',
    ];
  }

  // State mutation (in memory only)
  VideoEntity toggleLike(String videoId) {
    final idx = _videos.indexWhere((v) => v.id == videoId);
    if (idx == -1) throw Exception('Video not found');
    final video = _videos[idx];
    final updated = video.copyWith(
      isLiked: !video.isLiked,
      likesCount: video.isLiked ? video.likesCount - 1 : video.likesCount + 1,
    );
    _videos[idx] = updated;
    return updated;
  }

  VideoEntity toggleBookmark(String videoId) {
    final idx = _videos.indexWhere((v) => v.id == videoId);
    if (idx == -1) throw Exception('Video not found');
    final video = _videos[idx];
    final updated = video.copyWith(
      isBookmarked: !video.isBookmarked,
      bookmarksCount: video.isBookmarked
          ? video.bookmarksCount - 1
          : video.bookmarksCount + 1,
    );
    _videos[idx] = updated;
    return updated;
  }

  UserEntity toggleFollow(String userId) {
    final idx = _users.indexWhere((u) => u.id == userId);
    if (idx == -1) throw Exception('User not found');
    final user = _users[idx];
    final updated = user.copyWith(
      isFollowing: !user.isFollowing,
      followersCount:
          user.isFollowing ? user.followersCount - 1 : user.followersCount + 1,
    );
    _users[idx] = updated;
    return updated;
  }

  CommentEntity addComment(String videoId, String text) {
    final newComment = CommentEntity(
      id: 'c_${DateTime.now().millisecondsSinceEpoch}',
      videoId: videoId,
      author: currentUser,
      text: text,
      likesCount: 0,
      isLiked: false,
      createdAt: DateTime.now(),
    );
    if (_comments[videoId] == null) {
      _comments[videoId] = [newComment];
    } else {
      _comments[videoId]!.insert(0, newComment);
    }
    // Update comment count
    final vidIdx = _videos.indexWhere((v) => v.id == videoId);
    if (vidIdx != -1) {
      _videos[vidIdx] = _videos[vidIdx].copyWith(
        commentsCount: _videos[vidIdx].commentsCount + 1,
      );
    }
    return newComment;
  }
}
