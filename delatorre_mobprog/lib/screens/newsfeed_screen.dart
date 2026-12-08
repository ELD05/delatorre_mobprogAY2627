import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const String _owl =
      'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg';

  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Ethan Dela Torre',
      'postContent': 'Kamusta',
      'date': 'October 11',
      'numOfLikes': 100,
      // no images: shows the person icon and no post image
    },
    {
      'userName': 'Charisse Baguio',
      'postContent': 'Cool Owl on the tree.',
      'date': 'December 2',
      'numOfLikes': 200,
      'imageUrl':
          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
      'profileImageUrl': _owl,
    },
    {
      'userName': 'Maria Santos',
      'postContent': 'Weekend vibes with the squad!',
      'date': 'November 3',
      'numOfLikes': 87,
      'imageUrl': 'https://picsum.photos/id/10/600/400',
      'profileImageUrl': _owl,
    },
    {
      'userName': 'Juan Dela Cruz',
      'postContent': 'Study session tonight, who is in?',
      'date': 'November 5',
      'numOfLikes': 45,
      'profileImageUrl': _owl,
    },
    {
      'userName': 'Angela Reyes',
      'postContent': 'who dis?',
      'date': 'November 8',
      'numOfLikes': 312,
      'imageUrl': 'https://picsum.photos/id/64/600/400',
      'profileImageUrl': _owl,
    },
    {
      'userName': 'Mark Villanueva',
      'postContent': 'Finally finished Lab Activity 2A.',
      'date': 'November 12',
      'numOfLikes': 64,
    },
    {
      'userName': 'Bianca Lim',
      'postContent': 'Coffee run before class.',
      'date': 'November 15',
      'numOfLikes': 120,
      'imageUrl': 'https://picsum.photos/id/42/600/400',
      'profileImageUrl': _owl,
    },
    {
      'userName': 'Carlo Mendoza',
      'postContent': 'Flutter is actually fun once it works.',
      'date': 'November 18',
      'numOfLikes': 230,
      'profileImageUrl': _owl,
    },
    {
      'userName': 'Danica Cruz',
      'postContent': 'Berserk peek anime',
      'date': 'November 21',
      'numOfLikes': 405,
      'imageUrl': 'assets/images/guts.jpg',
      'profileImageUrl': _owl,
    },
    {
      'userName': 'Paolo Garcia',
      'postContent': 'Exam week survival mode: ON.',
      'date': 'November 24',
      'numOfLikes': 150,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          date: post['date'] as String,
          numOfLikes: post['numOfLikes'] as int,
          imageUrl: post['imageUrl'] as String? ?? '',
          profileImageUrl: post['profileImageUrl'] as String? ?? '',
        );
      },
    );
  }
}
