import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar.large(
              expandedHeight: 200,
              pinned: true,
              actions: [
                IconButton(
                  icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
                  onPressed: () {
                    setState(() {
                      _isDarkMode = !_isDarkMode;
                    });
                  },
                  tooltip: 'Toggle Dark Mode',
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('Personal Profile'),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Theme.of(context).primaryColor,
                        Theme.of(context).primaryColor.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Profile Picture
                  Hero(
                    tag: 'profile',
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Theme.of(context).primaryColor,
                      child: const CircleAvatar(
                        radius: 56,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, size: 60, color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Name and Title
                  const Text(
                    'Ngoc Anh',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Flutter Developer',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 24),
                  // Contact Info
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildInfoCard(
                          icon: Icons.email_rounded,
                          title: 'Email',
                          subtitle: 'ttnanh17042004@gmail.com',
                          color: Colors.red,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoCard(
                          icon: Icons.phone_rounded,
                          title: 'Phone',
                          subtitle: '+84 123 456 789',
                          color: Colors.green,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoCard(
                          icon: Icons.location_on_rounded,
                          title: 'Location',
                          subtitle: 'Da Nang City, Vietnam',
                          color: Colors.blue,
                        ),
                        const SizedBox(height: 24),
                        // Skills Section
                        _buildSectionTitle('Skills'),
                        _buildSkillsGrid(),
                        // Social Links Section
                        _buildSectionTitle('Connect With Me'),
                        const SizedBox(height: 12),
                        _buildSocialLinks(),
                        const SizedBox(height: 24),
                        // About Section
                        _buildSectionTitle('About Me'),
                        const SizedBox(height: 12),
                        Card(
                          margin: const EdgeInsets.all(0),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              'I am 21 years old. i am a student at VKU. I love coding and learning new technologies, especially in mobile app development using Flutter. In my free time, I enjoy reading tech blogs, contributing to open source projects, and exploring the outdoors.',
                              style: TextStyle(
                                fontSize: 15,
                                height: 1.5,
                                color: Colors.grey[700],
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Card(
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSkillsGrid() {
    final skills = [
      {'name': 'Flutter', 'icon': Icons.phone_android, 'color': Colors.blue},
      {'name': 'Dart', 'icon': Icons.code, 'color': Colors.cyan},
      {'name': 'Firebase', 'icon': Icons.cloud, 'color': Colors.orange},
      {'name': 'REST API', 'icon': Icons.api, 'color': Colors.green},
      {'name': 'Provider', 'icon': Icons.widgets, 'color': Colors.purple},
      {'name': 'Git', 'icon': Icons.source, 'color': Colors.red},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: skills.length,
      itemBuilder: (context, index) {
        final skill = skills[index];
        return Card(
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  skill['icon'] as IconData,
                  color: skill['color'] as Color,
                  size: 32,
                ),
                const SizedBox(height: 8),
                Text(
                  skill['name'] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocialLinks() {
    final socials = [
      {'name': 'GitHub', 'icon': Icons.code, 'color': Colors.black},
      {'name': 'LinkedIn', 'icon': Icons.work, 'color': Colors.blue[700]!},
      {'name': 'Twitter', 'icon': Icons.tag, 'color': Colors.blue[400]!},
      {'name': 'Website', 'icon': Icons.language, 'color': Colors.green},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: socials.map((social) {
        return Expanded(
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Opening ${social['name']}...'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  children: [
                    Icon(
                      social['icon'] as IconData,
                      color: social['color'] as Color,
                      size: 28,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      social['name'] as String,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
