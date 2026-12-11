import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // imageUrl is optional: network link, asset path, or left out (person icon)
  final List<Map<String, String>> _notifications = [
    {
      'name': 'Ethan Dela Torre',
      'post': 'Kamusta',
      'description': 'liked your post.',
      'imageUrl': 'https://picsum.photos/id/237/200/200',
      'postImageUrl': 'https://picsum.photos/id/237/600/400',
      'numOfLikes': '120',
    },
    {
      'name': 'Charisse Baguio',
      'post': 'Cool Owl on the tree.',
      'description': 'commented on your photo.',
      'imageUrl':
          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
      'postImageUrl':
          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
      'numOfLikes': '200',
    },
    {
      'name': 'Maria Santos',
      'post': 'Weekend vibes',
      'description': 'shared your post.',
      'imageUrl': 'https://picsum.photos/id/91/200/200',
      'postImageUrl': 'https://picsum.photos/id/10/600/400',
      'numOfLikes': '87',
    },
    {
      'name': 'Juan Dela Cruz',
      'post': 'Study session tonight',
      'description': 'tagged you in a post.',
      'postImageUrl': 'https://picsum.photos/id/11/600/400',
      'numOfLikes': '45',
    },
    {
      'name': 'Angela Reyes',
      'post': 'New profile photo',
      'description': 'liked your photo.',
      'imageUrl': 'https://picsum.photos/id/64/200/200',
      'postImageUrl': 'https://picsum.photos/id/64/600/400',
      'numOfLikes': '312',
    },
    {
      'name': 'Mark Villanueva',
      'post': 'Lab Activity 2A',
      'description': 'commented on your post.',
      'imageUrl': '', // empty value: person icon fallback
      'postImageUrl': 'https://picsum.photos/id/12/600/400',
      'numOfLikes': '64',
    },
    {
      'name': 'Bianca Lim',
      'post': 'Coffee run',
      'description': 'liked your post.',
      'imageUrl': 'https://picsum.photos/id/338/200/200',
      'postImageUrl': 'https://picsum.photos/id/42/600/400',
      'numOfLikes': '120',
    },
    {
      'name': 'Carlo Mendoza',
      'post': 'Flutter is fun!',
      'description': 'shared your post.',
      'postImageUrl': 'https://picsum.photos/id/13/600/400',
      'numOfLikes': '230',
    },
    {
      'name': 'Danica Cruz',
      'post': 'Cool Mountains',
      'description': 'loved your photo.',
      'imageUrl': 'https://picsum.photos/id/29/200/200',
      'postImageUrl': 'https://picsum.photos/id/29/600/400',
      'numOfLikes': '405',
    },
    {
      'name': 'Paolo Garcia',
      'post': 'Exam week survival',
      'description': 'commented on your post.',
      'postImageUrl': 'https://picsum.photos/id/14/600/400',
      'numOfLikes': '150',
    },
    {
      'name': 'Trisha Ramos',
      'post': 'Group project update',
      'description': 'tagged you in a post.',
      'postImageUrl': 'https://picsum.photos/id/15/600/400',
      'numOfLikes': '38',
    },
    {
      'name': 'Jose Navarro',
      'post': 'Happy birthday!',
      'description': 'liked your post.',
      'postImageUrl': 'https://picsum.photos/id/16/600/400',
      'numOfLikes': '96',
    },
    {
      'name': 'Kristine Aquino',
      'post': 'Throwback Thursday',
      'description': 'commented on your photo.',
      'postImageUrl': 'https://picsum.photos/id/17/600/400',
      'numOfLikes': '175',
    },
    {
      'name': 'Miguel Torres',
      'post': 'Campus tour',
      'description': 'shared your post.',
      'postImageUrl': 'https://picsum.photos/id/18/600/400',
      'numOfLikes': '58',
    },
    {
      'name': 'Hannah Bautista',
      'post': 'New playlist',
      'description': 'liked your post.',
      'postImageUrl': 'https://picsum.photos/id/19/600/400',
      'numOfLikes': '210',
    },
    {
      'name': 'Nathan Castro',
      'post': 'Hackathon results',
      'description': 'commented on your post.',
      'postImageUrl': 'https://picsum.photos/id/20/600/400',
      'numOfLikes': '342',
    },
    {
      'name': 'Sofia Flores',
      'post': 'Rainy day',
      'description': 'loved your photo.',
      'postImageUrl': 'https://picsum.photos/id/22/600/400',
      'numOfLikes': '73',
    },
    {
      'name': 'Gabriel Pascual',
      'post': 'Weekend plans',
      'description': 'liked your post.',
      'postImageUrl': 'https://picsum.photos/id/24/600/400',
      'numOfLikes': '29',
    },
    {
      'name': 'Elaine Domingo',
      'post': 'Finals are over!',
      'description': 'tagged you in a post.',
      'postImageUrl': 'https://picsum.photos/id/26/600/400',
      'numOfLikes': '188',
    },
    {
      'name': 'Rafael Soriano',
      'post': 'Late night coding',
      'description': 'commented on your post.',
      'postImageUrl': 'https://picsum.photos/id/27/600/400',
      'numOfLikes': '134',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: FB_LIGHT_PINK,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            profileImageUrl: item['imageUrl'] ?? '',
            imageUrl: item['postImageUrl'] ?? '',
            date: item['date'] ?? 'December 2024',
            numOfLikes: int.tryParse(item['numOfLikes'] ?? '') ?? 0,
          );
        },
      ),
    );
  }
}
