import 'package:lab2/utils/assets.dart';
import 'package:lab2/models/article.dart';
import 'package:lab2/models/publisher.dart';

class News {
  static final List<Article> _news = [
    Article(
      id: '1',
      title: 'Global Summit on Climate Change: Historic Agreement Reached',
      publisher: _publishers['bbc']!,
      date: DateTime(2023, 6, 9),
      category: 'Environment',
      imageUrl: AppAssets.ClimateNews,
      isVerified: true,
    ),
    Article(
      id: '2',
      title: 'Tech Giant Unveils Revolutionary AI-powered Device',
      publisher: _publishers['nyt']!,
      date: DateTime(2023, 10, 9),
      category: 'Technology',
      imageUrl: AppAssets.TechNews,
      isVerified: true,
    ),
    Article(
      id: '3',
      title: 'Tech Startup Secures \$50 Million Funding for Expansion',
      publisher: _publishers['forbesnews']!,
      date: DateTime(2023, 11, 9),
      category: 'Business',
      imageUrl: AppAssets.Recommendation,
      isVerified: true,
    ),
  ];

  static final Map<String, Publisher> _publishers = {
    'bbc': Publisher(
      id: 'bbc',
      name: 'BBC News',
      logo: AppAssets.BBCLogo,
      newsCount: 12000,
      followersCount: 8300,
      followingCount: 300,
      description:
          'Global news and analysis from one of the world’s leading media organizations.',
      isVerified: true,
      isFollowing: false,
    ),
    'nyt': Publisher(
      id: 'nyt',
      name: 'The New York Times',
      logo: AppAssets.NYCLogo,
      newsCount: 9500,
      followersCount: 5200,
      followingCount: 200,
      description: 'Breaking news, investigations, and insights from NYT.',
      isVerified: true,
      isFollowing: false,
    ),
    'forbesnews': Publisher(
      id: 'forbesnews',
      name: 'Forbes',
      logo: AppAssets.ForbesLogo,
      newsCount: 6800,
      followersCount: 2500,
      followingCount: 100,
      description:
          'Empowering your business journey with expert insights and influential perspectives.',
      isVerified: true,
      isFollowing: false,
    ),
  };

  static List<Article> getAllNews() => List.unmodifiable(_news);

  static List<Article> getTrendingNews() => _news.take(2).toList();

  static List<Article> getRecommendedNews() => _news.skip(2).take(1).toList();

  static List<Article> getPublisherNews(String publisherName) =>
      _news.where((n) => n.publisher.name == publisherName).toList();

  static Map<String, Publisher> getAllPublishers() =>
      Map.unmodifiable(_publishers);
}
