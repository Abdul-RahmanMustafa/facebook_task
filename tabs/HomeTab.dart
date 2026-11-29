import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
        children: [
          TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(25),
              prefixIcon: Container(
                padding: EdgeInsets.only(left: 11, right: 12),
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/images/pfp.png"),
                  radius: 21.5,
                ),
              ),
              hintText: "What's in Your Mind?",
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Image.asset("assets/images/Photos.png"),
                tooltip: "Photos",
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF898F9C))),
            ),
            child: Padding(
              padding: EdgeInsets.only(top: 16, bottom: 16),
              child: SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 11),
                      width: 120,
                      height: 190,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Column(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Image.asset(
                                      "assets/images/pfp.png",
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.only(
                                        top: 20,
                                        bottom: 8,
                                      ),
                                      child: Text(
                                        "Create a Story",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          height: 1.2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 65,
                            child: IconButton(
                              onPressed: () {},
                              highlightColor: Colors.white,
                              icon: Image.asset("assets/images/Plus111.png"),
                              tooltip: "Create a Story",
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 11),
                      width: 120,
                      height: 190,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      "assets/images/messi.png",
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 5, top: 5),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/avatar1.png"),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 11),
                      width: 120,
                      height: 190,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      "assets/images/Lamine Yamal.png",
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 5, top: 5),
                            child: CircleAvatar(
                              child: Image.asset("assets/images/Avatar2.png"),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 11),
                      width: 120,
                      height: 190,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      "assets/images/BarcaVsReal.png",
                                      width: double.infinity,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 5, top: 5),
                            child: CircleAvatar(
                              child: Image.asset(
                                "assets/images/Avatar 7.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 11),
                      width: 120,
                      height: 190,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      "assets/images/Hubble-Pillars-of-Creation.png",
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 5, top: 5),
                            child: CircleAvatar(
                              backgroundImage: AssetImage(
                                "assets/images/Avatar4.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 11),
                      width: 120,
                      height: 190,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      "assets/images/Jupiter.png",
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 5, top: 5),
                            child: CircleAvatar(
                              backgroundImage: AssetImage(
                                "assets/images/Avatar5.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 11),
                      width: 120,
                      height: 190,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      "assets/images/westerlund 2.png",
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 5, top: 5),
                            child: CircleAvatar(
                              backgroundImage: AssetImage(
                                "assets/images/Avatar6.png",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF898F9C)),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: 16, left: 16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(
                              "assets/images/Route pfp.png",
                            ),
                            radius: 26.5,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Column(
                              children: [
                                Text(
                                  "Route",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "9h. ",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                    Icon(Icons.public_outlined, size: 15),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.more_horiz),
                            tooltip: "Options",
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 16, bottom: 16),
                      child: Image.asset(
                        "assets/images/Route  Cover.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_border),
                          tooltip: "Like",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.comment_outlined),
                          tooltip: "Comment",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.shortcut_outlined),
                          tooltip: "Share",
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.bookmark_border),
                          tooltip: "BookMark",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF898F9C)),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: 16, left: 16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(
                              "assets/images/Laliga.png",
                            ),
                            radius: 26.5,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Column(
                              children: [
                                Text(
                                  "La Liga",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "8h. ",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                    Icon(Icons.public_outlined, size: 15),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.more_horiz),
                            tooltip: "Options",
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 16, bottom: 16),
                      child: Image.asset(
                        "assets/images/Galaxies.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_border),
                          tooltip: "Like",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.comment_outlined),
                          tooltip: "Comment",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.shortcut_outlined),
                          tooltip: "Share",
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.bookmark_border),
                          tooltip: "BookMark",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF898F9C)),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: 16, left: 16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(
                              "assets/images/MessiLogo.png",
                            ),
                            radius: 26.5,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Column(
                              children: [
                                Text(
                                  "Lionel Messi",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "7h. ",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                    Icon(Icons.public_outlined, size: 15),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.more_horiz),
                            tooltip: "Options",
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 16, bottom: 16),
                      child: Image.asset(
                        "assets/images/messi.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_border),
                          tooltip: "Like",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.comment_outlined),
                          tooltip: "Comment",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.shortcut_outlined),
                          tooltip: "Share",
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.bookmark_border),
                          tooltip: "BookMark",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF898F9C)),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: 16, left: 16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(
                              "assets/images/Nasa.png",
                            ),
                            radius: 26.5,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Column(
                              children: [
                                Text(
                                  "NASA",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "6h. ",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                    Icon(Icons.public_outlined, size: 15),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.more_horiz),
                            tooltip: "Options",
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 16, bottom: 16),
                      child: Image.asset(
                        "assets/images/Jupiter.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_border),
                          tooltip: "Like",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.comment_outlined),
                          tooltip: "Comment",
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.shortcut_outlined),
                          tooltip: "Share",
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.bookmark_border),
                          tooltip: "BookMark",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
    );
  }
}
