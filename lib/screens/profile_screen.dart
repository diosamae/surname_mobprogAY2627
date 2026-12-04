
import 'package:flutter/material.dart';
import 'package:orale_labact0b/constant.dart';
import 'package:orale_labact0b/screens/newsfeed_screen.dart';
import 'package:orale_labact0b/widgets/newsfeed_card.dart';
import 'package:orale_labact0b/widgets/custom_info.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://picsum.photos/seed/profilecover/800/400',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: -40,
                left: 20,
                child: CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 42,
                    backgroundImage: const NetworkImage(
                       'assets/images/profile.jpg',
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 48),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Diosamae Orale',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Text(
                      '1M',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5),
                    Text('Followers'),
                    SizedBox(width: 12),
                    Icon(
                      Icons.circle,
                      size: 5,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 12),
                    Text(
                      '500',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5),
                    Text('Following'),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: dkPrimary,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Follow'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: const Text('Message'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const TabBar(
            labelColor: dkPrimary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: dkPrimary,
            tabs: [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _postsTab(),
                _aboutTab(),
                _photosTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _postsTab() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: profilePosts.length,
      itemBuilder: (context, index) {
        final post = profilePosts[index];

        return NewsfeedCard(
          name: post['name'],
          date: post['date'],
          content: post['content'],
          likes: post['likes'],
          comments: post['comments'],
          shares: post['shares'],
          imagePath: post['imagePath'],
        );
      },
    );
  }

  Widget _aboutTab() {
    return ListView(
      children: const [
        CustomInfo(
          icon: Icons.work_outline,
          title: 'Works',
          description: 'BS Information Technology Student',
        ),
        CustomInfo(
          icon: Icons.school_outlined,
          title: 'Education',
          description: 'National University - Manila',
        ),
        CustomInfo(
          icon: Icons.computer,
          title: 'Specialization',
          description: 'Mobile and Web Application',
        ),
        CustomInfo(
          icon: Icons.music_note,
          title: 'Hobbies',
          description: 'Learning Instruments',
        ),
        CustomInfo(
          icon: Icons.location_on_outlined,
          title: 'Location',
          description: 'Quezon City, Philippines',
        ),
      ],
    );
  }

  Widget _photosTab() {
    final photos = [
      'https://picsum.photos/seed/photo1/300/300',
      'https://picsum.photos/seed/photo2/300/300',
      'https://picsum.photos/seed/photo3/300/300',
      'https://picsum.photos/seed/photo4/300/300',
      'https://picsum.photos/seed/photo5/300/300',
      'https://picsum.photos/seed/photo6/300/300',
    ];

    return GridView.count(
      crossAxisCount: 2,
      primary: false,
      padding: const EdgeInsets.all(12),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: photos.map((url) {
        return Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey.shade200,
              child: const Icon(
                Icons.broken_image,
                size: 40,
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
