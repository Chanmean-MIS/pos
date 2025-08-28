import 'package:flutter/material.dart';
// import 'package:pos/screens/menu_screen.dart';
import 'package:pos/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  late final PageController _controller = PageController(initialPage: 0);

  final List<Map<String, String>> courses = [
    {"title": "Information & Announcements", "short": "I", "code": "SU1.2"},
    
    {"title": "Computer Animation", "short": "CA", "code": "SU1.2"},
    {"title": "E-Commerce", "short": "Ecom", "code": "SU1.2"},
    {
      "title": "English L7",
      "short": "ENG",
      "code": "SU1.2",
    },
    {"title": "Ethics & Law of IT", "short": "E+L", "code": "SU1.2"},
    {"title": "Mobile Application", "short": "MA", "code": "SU1.2"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _controller,
        children: [
          // Home Tab (Courses)
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 12),


                const Text(
                  "My courses",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Courses overviews",
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 20),

                // Courses Grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 140,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: courses.length,
                  itemBuilder: (context, index) {
                    final course = courses[index];
                    return _CourseCard(
                      title: course["title"]!,
                      short: course["short"]!,
                      code: course["code"]!,
                    );
                  },
                ),
              ],
            ),
          ),

          // Profile and Menu tabs
          const ProfileScreen(),
          // const MenuScreen(),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          currentIndex = value;
          _controller.animateToPage(
            value,
            duration: const Duration(milliseconds: 350),
            curve: Curves.linear,
          );
          setState(() {});
        },
        selectedItemColor: Colors.green, // ✅ Green color
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            activeIcon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.menu),
          //   activeIcon: Icon(Icons.menu_open),
          //   label: 'Menu',
          // ),
        ],
      ),
    );
  }
}

class _CourseCard extends StatefulWidget {
  final String title;
  final String short;
  final String code;

  const _CourseCard({
    required this.title,
    required this.short,
    required this.code,
  });

  @override
  State<_CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<_CourseCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bgColor = _isHovered ? Colors.green : Colors.white;
    final borderColor = _isHovered ? Colors.green : Colors.grey.shade400;
    final textColor = _isHovered ? Colors.white : Colors.black87;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: () {
          // TODO: Navigate to course detail
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 1.5),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ]
                : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    widget.short,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: textColor, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              Text(
                widget.code,
                style: TextStyle(
                  color: textColor.withOpacity(0.7),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
