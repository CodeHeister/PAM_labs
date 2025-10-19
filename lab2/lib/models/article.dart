import 'package:lab2/models/publisher.dart';

class Article {
  final String id;
  final String title;
  final Publisher publisher;
  final DateTime date;
  final String category;
  final String imageUrl;
  final bool isVerified;

  Article({
    required this.id,
    required this.title,
    required this.publisher,
    required this.date,
    required this.category,
    required this.imageUrl,
    this.isVerified = false,
  });
}
