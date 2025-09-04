import 'package:flutter/material.dart';
import '../../core/ds/feed/post_widget.dart';
import '../../core/ds/users/story_avatar_widget.dart';
import '../../core/ds/users/add_story_button_widget.dart';
import '../../core/ds/ds_app_bar_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/ds/ds_bottom_navigation_widget.dart';
import '../../core/routes/routes.dart';
import 'package:go_router/go_router.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Size get size => MediaQuery.sizeOf(context);
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxScrolled) {
          return [
            SliverAppBar(
              centerTitle: false,
              pinned: false,
              floating: true,
              snap: true,
              expandedHeight: 50,
              backgroundColor: Colors.white,
              title: Text(
                'Moments',
                style: GoogleFonts.schoolbell(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    context.push(Routes.login);
                  },
                  icon: const Icon(Icons.login_outlined),
                ),

                const SizedBox(width: 16),
                // IconButton(
                //   onPressed: () {},
                //   icon: const Icon(Icons.notifications_outlined),
                // ),
              ],
            ),
          ];
        },
        body: Column(
          children: [
            SizedBox(
              height: 70,
              child: ListView.builder(
                // itemCount: 2,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return AddStoryButtonWidget();
                  }
                  return StoryAvatarWidget();
                },
              ),
            ),

            const PostWidget(),
            //   const PostWidget(),

            // Container(
            //   color: Colors.blue,
            //   height: 100,
            //   width: 100,
            //   child: Text('Home'),
            // ),
          ],
        ),
      ),
      bottomNavigationBar: DsBottomNavigationWidget(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        elevation: 2,
        child: const Icon(Icons.add),
      ),
    );
  }
}
