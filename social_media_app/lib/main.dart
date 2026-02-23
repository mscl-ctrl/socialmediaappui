import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const CineTrackApp());
}

class CineTrackApp extends StatelessWidget {
  const CineTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF08090A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF28C00), // Amber Color
          secondary: Color(0xFFFF5252), // Vibrant Red
          surface: Color(0xFF14171A),
          tertiary: Color(0xFF40C4FF), // Sky Blue
        ),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const DiscoverPage(),
    const Placeholder(), // Activity
    const TrailersPage(), // Trailers Page
    const ReviewsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F1113), Color(0xFF08090A)],
          ),
        ),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05), width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF08090A),
          selectedItemColor: const Color(0xFFF28C00),
          unselectedItemColor: Colors.grey.withOpacity(0.6),
          showSelectedLabels: false,
          showUnselectedLabels: false,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: CircleAvatar(
                radius: 14,
                backgroundColor: Color(0xFFF28C00),
                child: Icon(Icons.add, color: Colors.black, size: 20),
              ),
              label: 'Add',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline_rounded), label: 'Trailers'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text(
          'CINETRACK',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24,
            letterSpacing: 1.5,
            color: Color(0xFFF28C00),
            fontFamily: 'Serif',
            shadows: [
              Shadow(offset: Offset(1, 1), color: Color(0xFF7A0000)),
              Shadow(offset: Offset(2, 2), color: Color(0xFF7A0000)),
              Shadow(offset: Offset(3, 3), color: Color(0xFF7A0000)),
              Shadow(offset: Offset(4, 4), color: Color(0xFF7A0000)),
            ],
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _TabItem(label: 'For you', isSelected: true, color: Color(0xFFF28C00)),
              SizedBox(width: 30),
              _TabItem(label: 'Friends', isSelected: false, color: Color(0xFF40C4FF)),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          _buildHeader('RECOMMENDED LISTS', context),
          const SizedBox(height: 15),
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildListCard(
                  'The 96th Academy Awards', 
                  [Colors.orange, Colors.redAccent],
                  'https://static1.srcdn.com/wordpress/wp-content/uploads/2020/02/Academy-Awards-2020.jpg',
                ),
                _buildListCard(
                  'Sci-Fi Masterpieces', 
                  [Colors.blue, Colors.purpleAccent],
                  'https://www.indiewire.com/wp-content/uploads/2014/12/interstellar-tesseract.jpg',
                ),
                _buildListCard(
                  'Essential Noir', 
                  [Colors.grey, Colors.blueGrey],
                  'https://m.media-amazon.com/images/M/MV5BN2EwM2I5OWMtMGNlNi00ZDRjLWE4NTItZDcyTVmN2I4Y2Y3XkEyXkFqcGdeQXVyMjUzOTY1NTc@._V1_.jpg',
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          _buildHeader('POPULAR THIS WEEK', context),
          const SizedBox(height: 15),
          GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.65,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: 6,
            itemBuilder: (context, index) {
              final movies = [
                {'title': 'SINNERS', 'rating': '8.8', 'img': 'https://mlpnk72yciwc.i.optimole.com/cqhiHLc.IIZS~2ef73/w:auto/h:auto/q:75/https://bleedingcool.com/wp-content/uploads/2025/03/sinners_ver15_xxlg.jpg'},
                {'title': 'WEAPONS', 'rating': '8.2', 'img': 'http://www.impawards.com/2025/posters/weapons.jpg'},
                {'title': 'BRING HER BACK', 'rating': '7.9', 'img': 'http://www.impawards.com/2025/posters/bring_her_back_ver2.jpg'},
                {'title': 'UNTIL DAWN', 'rating': '8.5', 'img': 'http://www.impawards.com/2025/posters/until_dawn.jpg'},
                {'title': 'DUNE 2', 'rating': '9.1', 'img': 'http://www.impawards.com/2024/posters/dune_part_two_ver14.jpg'},
                {'title': 'JOKER', 'rating': '8.4', 'img': 'http://www.impawards.com/2019/posters/joker_ver3.jpg'},
              ];
              return _buildMoviePoster(movies[index]['title']!, movies[index]['rating']!, movies[index]['img']!);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: Colors.white.withOpacity(0.5),
              letterSpacing: 1.5,
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded, color: Colors.white.withOpacity(0.3), size: 12),
        ],
      ),
    );
  }

  Widget _buildListCard(String title, List<Color> colors, String imageUrl) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black.withOpacity(0.8), Colors.transparent],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -20,
                top: -20,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: colors[0].withOpacity(0.2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: colors[0].withOpacity(0.3),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'LIST',
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: colors[0]),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, height: 1.2, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const CircleAvatar(radius: 8, backgroundColor: Colors.grey),
                        const SizedBox(width: 8),
                        Text('By CineTrack', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.7))),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoviePoster(String title, String rating, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 3)),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
          ),
        ),
        padding: const EdgeInsets.all(8),
        alignment: Alignment.bottomLeft,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
              children: [
                const Icon(Icons.star, color: Color(0xFFF28C00), size: 10),
                const SizedBox(width: 4),
                Text(rating, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('DISCOVER', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                _buildChip('Genre', const Color(0xFFF28C00)),
                _buildChip('Year', const Color(0xFF40C4FF)),
                _buildChip('Country', const Color(0xFFFF5252)),
                _buildChip('Popular', Colors.amber),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: 8,
              itemBuilder: (context, index) => _buildCategoryCard(index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
    );
  }

  Widget _buildCategoryCard(int index) {
    final colors = [const Color(0xFFF28C00), const Color(0xFF40C4FF), const Color(0xFFFF5252), Colors.amber];
    final color = colors[index % colors.length];
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [color.withOpacity(0.3), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: -10,
            right: -10,
            child: Icon(Icons.movie_filter_rounded, size: 80, color: color.withOpacity(0.1)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'ACTION',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class TrailersPage extends StatelessWidget {
  const TrailersPage({super.key});

  final List<Map<String, String>> trailers = const [
    {'title': 'SINNERS', 'year': '2025', 'duration': '2:15', 'asset': 'assets/trailers/sinners.mp4', 'img': 'https://m.media-amazon.com/images/M/MV5BNzlkM2VjNDctZDRjYS00ZDMyLThhYzAtZTI1NjlkZGY5ZTViXkEyXkFqcGc@._V1_.jpg'},
    {'title': 'WEAPONS', 'year': '2026', 'duration': '1:58', 'asset': 'assets/trailers/weapons.mp4', 'img': 'https://m.media-amazon.com/images/M/MV5BZDUxY2Y5Y2MtZGQ3YS00ZDU4LWIxNzQtNTc3NmY0OTY3YmYxXkEyXkFqcGc@._V1_.jpg'},
    {'title': 'BRING HER BACK', 'year': '2025', 'duration': '2:30', 'asset': 'assets/trailers/bring her back.mp4', 'img': 'https://m.media-amazon.com/images/M/MV5BMjMxNjY2MDU1OV5BMl5BanBnXkFtZTcwOTY5OTY2NQ@@._V1_.jpg'},
    {'title': 'UNTIL DAWN', 'year': '2025', 'duration': '2:05', 'asset': 'assets/trailers/sinners.mp4', 'img': 'https://m.media-amazon.com/images/M/MV5BMGUyM2ZiOTctY2E3Yy00ZGQ0LWIxZGEtNzk4Y2E4YjdiNGEzXkEyXkFqcGc@._V1_.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('TRAILERS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: trailers.length,
        itemBuilder: (context, index) {
          final trailer = trailers[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => VideoPlayerScreen(assetPath: trailer['asset']!, title: trailer['title']!),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: NetworkImage(trailer['img']!),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: const Color(0xFFF28C00).withOpacity(0.8),
                        child: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 40),
                      ),
                    ),
                    Positioned(
                      bottom: 16,
                      left: 16,
                      right: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            trailer['title']!,
                            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Colors.white),
                          ),
                          Text('${trailer['year']} • ${trailer['duration']}', 
                            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final String assetPath;
  final String title;

  const VideoPlayerScreen({super.key, required this.assetPath, required this.title});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.assetPath)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    VideoPlayer(_controller),
                    VideoProgressIndicator(_controller, allowScrubbing: true),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _controller.value.isPlaying ? _controller.pause() : _controller.play();
                        });
                      },
                      child: Center(
                        child: _controller.value.isPlaying
                            ? const SizedBox.shrink()
                            : const Icon(Icons.play_circle_fill, size: 80, color: Colors.white54),
                      ),
                    ),
                  ],
                ),
              )
            : const CircularProgressIndicator(color: Color(0xFFF28C00)),
      ),
    );
  }
}

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('REVIEWS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) => _buildReviewCard(),
      ),
    );
  }

  Widget _buildReviewCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF14171A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 70,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.blueGrey.withOpacity(0.2),
                  ),
                  child: const Icon(Icons.movie_creation_outlined, color: Colors.white24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('POOR THINGS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('2023 • Yorgos Lanthimos', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                      const SizedBox(height: 10),
                      Row(
                        children: List.generate(5, (i) => Icon(Icons.star_rounded, color: i < 4 ? const Color(0xFFF28C00) : Colors.grey, size: 18)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.02),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              children: [
                const CircleAvatar(radius: 12, backgroundColor: Color(0xFF40C4FF)),
                const SizedBox(width: 10),
                const Text('Reviewed by Alex', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                const Spacer(),
                const Icon(Icons.favorite, color: Color(0xFFFF5252), size: 16),
                const SizedBox(width: 4),
                const Text('42', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color color;
  const _TabItem({required this.label, required this.isSelected, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: isSelected ? Colors.white : Colors.grey.withOpacity(0.5),
            fontSize: 13,
            letterSpacing: 1,
          ),
        ),
        if (isSelected)
          Container(
            margin: const EdgeInsets.only(top: 6),
            height: 3,
            width: 15,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
              boxShadow: [BoxShadow(color: color.withOpacity(0.5), blurRadius: 8)],
            ),
          ),
      ],
    );
  }
}
