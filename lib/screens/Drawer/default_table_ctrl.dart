import 'package:flutter/material.dart';

class DefaultTableCtrl extends StatefulWidget {
  const DefaultTableCtrl({super.key});

  @override
  State<DefaultTableCtrl> createState() => _TapbarExState();
}

class _TapbarExState extends State<DefaultTableCtrl> {
  @override
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.arrow_back),
          title: Text("Tab Bar Example"),
          actions: [
            Icon(Icons.attach_file_sharp),
            SizedBox(width: 10),
            Icon(Icons.calendar_month_outlined),
            SizedBox(width: 10),
            Icon(Icons.more_vert),
            SizedBox(width: 10),
          ],
          bottom: TabBar(
              // isScrollable: true,
              indicatorColor: Colors.purpleAccent,
              indicatorWeight: 10,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.redAccent,
              unselectedLabelColor: Colors.green,
              indicatorAnimation: TabIndicatorAnimation.linear,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.blue,
              ),
              tabs: [
                Tab(
                  icon: Icon(Icons.video_camera_back_rounded),
                  text: "Video",
                ),
                Tab(
                  icon: Icon(Icons.photo_library_sharp),
                  text: "Photo",
                ),
                Tab(
                  icon: Icon(Icons.audiotrack_sharp),
                  text: "Audio",
                ),
              ]),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: FittedBox(
                child: Text(
                  'Good\nMorning'.toUpperCase(),
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width,
                    height: 1,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 300,
              child: TabBarView(children: [
                Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.grey,
                ),
                Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.deepPurpleAccent,
                ),
                Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.redAccent,
                )
              ]),
            )
          ],
        ),
      ),
    );
  }
}
