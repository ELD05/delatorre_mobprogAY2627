import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Enhancement 1 and 2: my name, followers, and following
  static const String _name = 'Ethan Dela Torre';
  static const String _followers = '250';
  static const String _following = '120';

  static const String _profileImage =
      'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg';
  static const String _coverImage = 'https://picsum.photos/id/1018/800/400';

  // Enhancement 5: photos shown in the grid
  static const List<String> _photoUrls = [
    'https://picsum.photos/id/237/400/400',
    'https://picsum.photos/id/1025/400/400',
    'https://picsum.photos/id/1074/400/400',
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
    'https://picsum.photos/id/10/400/400',
    'https://picsum.photos/id/64/400/400',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cover photo and profile picture
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(_coverImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(_profileImage),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),

              // Name, followers, following, and buttons
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _name,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),

              // Tabs
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: wall posts reuse PostCard
  Widget _posts() {
    return Column(
      children: [
        const PostCard(
          userName: _name,
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl: _profileImage,
        ),
        const PostCard(
          userName: _name,
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: _profileImage,
        ),
        const PostCard(
          userName: _name,
          postContent: 'The GOAT',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/guts.jpg',
          profileImageUrl: _profileImage,
        ),
      ],
    );
  }

  // Enhancement 4: About tab
  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Works at',
          post: 'Crasty Krab',
          description: 'Current job',
          postLabel: '',
          imageUrl: 'https://picsum.photos/id/1062/200/200',
        ),
        CustomInformation(
          name: 'Studies at',
          post: 'National University - Manila',
          description: 'NU-Manila',
          postLabel: '',
          icon: Icon(Icons.school, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'From',
          post: 'Antipolo',
          description: 'Hometown',
          postLabel: '',
          icon: Icon(Icons.home, size: ScreenUtil().setSp(35)),
        ),
        CustomInformation(
          name: 'Relationship status',
          post: 'Unknown',
          description: 'Not specified',
          postLabel: '',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab using GridView
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: _photoUrls
          .map<Widget>(
            (url) => Image.network(
              url,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[300],
                child: Icon(Icons.broken_image, color: Colors.grey[600]),
              ),
            ),
          )
          .toList(),
    );
  }
}
