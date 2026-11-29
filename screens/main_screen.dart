import 'package:facebook/tabs/HomeTab.dart';
import 'package:facebook/tabs/MarketTab.dart';
import 'package:facebook/tabs/NotificationsTab.dart';
import 'package:facebook/tabs/FriendsSuggestions.dart';
import 'package:facebook/tabs/ProfileView.dart';
import 'package:facebook/tabs/VideosTab.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});
  static const String routeName = "/MainScreen";

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            "Facebook",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1877F2),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Image.asset("assets/images/Plus.png"),
              tooltip: "Add Post or Story",
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search),
              tooltip: "Search",
            ),
            IconButton(
              onPressed: () {},
              icon: Image.asset("assets/images/Messenger.png"),
              tooltip: "Messenger",
            ),
          ],
          bottom: TabBar(
            indicatorColor: Color(0xFF1877F2),
            indicatorWeight: 3,
            labelColor: Color(0xFF1877F2),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tooltip(
                message: "Home",
                child: Tab(
                  icon: Icon(Icons.home),
                ),
              ),
              Tooltip(
                message: "Videos",
                child: Tab(
                  icon: Icon(Icons.ondemand_video_sharp),
                ),
              ),
              Tooltip(
                message: "Market Place",
                child: Tab(
                  icon: Image.asset("assets/images/Store.png"),
                ),
              ),
              Tooltip(
                message: "Profile",
                child: Tab(
                  icon: Image.asset("assets/images/Friends Suggestions.png")
                ),
              ),
              Tooltip(
                message: "Notifications",
                child: Tab(
                  icon: Icon(Icons.notifications_outlined),
                ),
              ),
              Tooltip(
                message: "Profile View",
                child: Tab(
                  icon: CircleAvatar(
                    radius: 16.5,
                    backgroundImage: AssetImage("assets/images/pfp.png"),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(children: [
          HomeTab(),
          VideosTab(),
          MarketTab(),
          FriendsSuggestions(),
          NotificationsTab(),
          ProfileView()
        ])
      ),
    );
  }
}
