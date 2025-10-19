import 'package:flutter/material.dart';
import 'package:lab2/dal/news.dart';
import 'package:lab2/models/publisher.dart';
import 'package:lab2/widgets/recommended.dart';
import 'package:lab2/utils/number_formatter.dart';

class PublisherScreen extends StatefulWidget {
  final Publisher publisher;

  const PublisherScreen({super.key, required this.publisher});

  @override
  State<PublisherScreen> createState() => _PublisherScreenState();
}

class _PublisherScreenState extends State<PublisherScreen> {
  late Publisher publisher;
  bool isFollowing = false;
  String sortBy = 'Newest';

  @override
  void initState() {
    super.initState();
    publisher = widget.publisher;
    isFollowing = publisher.isFollowing;
  }

  @override
  Widget build(BuildContext context) {
    final publisherNews = News.getPublisherNews(publisher.name);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFEDEDED), width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.arrow_back, size: 24, color: Color(0xFF191919)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    publisher.id,
                    style: const TextStyle(
                      color: Color(0xFF191919),
                      fontSize: 22,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFEDEDED), width: 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.more_vert, size: 24, color: Color(0xFF191919)),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Publisher info
				Row(
				  children: [
					// Логотип
					Container(
					  width: 108,
					  height: 108,
					  decoration: BoxDecoration(
						borderRadius: BorderRadius.circular(6),
						image: DecorationImage(
						  image: AssetImage(publisher.logo),
						  fit: BoxFit.cover,
						),
					  ),
					),
					const SizedBox(width: 28),
					// Статистика + кнопка внутри Expanded
					Expanded(
					  child: Column(
						crossAxisAlignment: CrossAxisAlignment.stretch,
						children: [
						  // Первая "строка" — текущий Row с статистикой
						  Row(
							mainAxisAlignment: MainAxisAlignment.spaceBetween,
							children: [
							  _buildStatColumn(NumberFormatter.format(publisher.newsCount), 'News'),
							  _buildStatColumn(NumberFormatter.format(publisher.followersCount), 'Followers'),
							  _buildStatColumn(NumberFormatter.format(publisher.followingCount), 'Following'),
							],
						  ),
						  const SizedBox(height: 16),
						  // Вторая "строка" — кнопка Follow
						  SizedBox(
							width: double.infinity,
							child: ElevatedButton(
							  onPressed: () => setState(() => isFollowing = !isFollowing),
							  style: ElevatedButton.styleFrom(
								backgroundColor: isFollowing ? const Color(0x14121214) : const Color(0xFF121214),
								padding: const EdgeInsets.symmetric(vertical: 11),
								shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
							  ),
							  child: Text(
								isFollowing ? 'Following' : 'Follow',
								style: TextStyle(
								  color: isFollowing ? const Color(0xFF121214) : Colors.white,
								  fontSize: 16,
								  fontFamily: 'Roboto',
								  fontWeight: FontWeight.w500,
								),
							  ),
							),
						  ),
						],
					  ),
					),
				  ],
				),
              const SizedBox(height: 24),

              // Name & description
              Row(
                children: [
                  Text(
                    publisher.name,
                    style: const TextStyle(
                      color: Color(0xFF191919),
                      fontSize: 24,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (publisher.isVerified) ...[
                    const SizedBox(width: 6),
                    const Icon(Icons.verified, size: 20, color: Color(0xFF2ABAFF)),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              Text(
                publisher.description,
                style: const TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 16,
                  fontFamily: 'Source Sans Pro',
                  fontWeight: FontWeight.w400,
                  height: 1.62,
                ),
              ),
              const SizedBox(height: 32),

              // News section
              Text(
                'News by ${publisher.name}',
                style: const TextStyle(
                  color: Color(0xFF191919),
                  fontSize: 20,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),

              // Sort & view
              Row(
                children: [
                  Row(
                    children: [
                      const Text(
                        'Sort by: ',
                        style: TextStyle(
                          color: Color(0xFF999999),
                          fontSize: 18,
                          fontFamily: 'Source Sans Pro',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        sortBy,
                        style: const TextStyle(
                          color: Color(0xFF191919),
                          fontSize: 18,
                          fontFamily: 'Source Sans Pro',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Icon(Icons.keyboard_arrow_down, size: 20, color: Color(0xFF191919)),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.grid_view, size: 24, color: Color(0xFF999999)),
                  const SizedBox(width: 12),
                  const Icon(Icons.view_list, size: 24, color: Color(0xFF191919)),
                ],
              ),
              const SizedBox(height: 8),

              // Search bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0x4CD9EEF9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search “News”',
                    hintStyle: TextStyle(
                      color: Color(0xFF666666),
                      fontSize: 18,
                      fontFamily: 'Source Sans Pro',
                      fontWeight: FontWeight.w400,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // News list
              Column(
                children: publisherNews
                    .map((article) => Recommended(article: article, onTap: () {}))
                    .toList(),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF191919),
            fontSize: 20,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF999999),
            fontSize: 16,
            fontFamily: 'Source Sans Pro',
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
