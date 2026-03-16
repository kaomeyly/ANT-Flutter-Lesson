import 'package:flutter/material.dart';

class DrawerEx extends StatelessWidget {
  const DrawerEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: Drawer(
        // width: double.infinity,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage('assets/cat1.jpg'),
              ),
              accountName: Text('Cat'),
              accountEmail: Text('meyly@gmail.com'),
            ),
            // DrawerHeader(
            //   child: SizedBox(
            //     width: double.infinity,
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         CircleAvatar(
            //           radius: 30,
            //           backgroundImage: AssetImage('assets/cat1.jpg'),
            //         ),
            //         Text(
            //           "Grace Tucker",
            //           style: TextStyle(
            //             fontWeight: FontWeight.bold,
            //             fontSize: 20,
            //             color: Colors.brown,
            //           ),
            //         ),
            //         Text(
            //           "meyly@gmail.com",
            //           style: TextStyle(
            //             fontWeight: FontWeight.bold,
            //             fontSize: 15,
            //             color: Colors.black,
            //           ),
            //         )
            //       ],
            //     ),
            //   ),
            // ),
            // Row(
            //   children: [
            //     Icon(
            //       Icons.folder,
            //       size: 30,
            //     ),
            //     SizedBox(width: 30),
            //     Text(
            //       'My File',
            //       style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            //     )
            //   ],
            // ),
            ListTile(
              selected: false,
              leading: Icon(
                Icons.folder,
                size: 30,
              ),
              trailing: Icon(Icons.ac_unit_rounded),
              title: Text('My File'),
              // subtitle: Text('Shard my file'),//use for letter in down of title
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.people,
                size: 30,
              ),
              title: Text('Share with me'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(
                Icons.star,
                size: 30,
              ),
              title: Text('Starred'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(
                Icons.watch_later_outlined,
                size: 30,
              ),
              title: Text('Recent'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(
                Icons.offline_pin,
                size: 30,
              ),
              title: Text('Offline'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(
                Icons.upload_rounded,
                size: 30,
              ),
              title: Text('Uploads'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(
                Icons.backup_rounded,
                size: 30,
              ),
              title: Text('Backups'),
              onTap: () {},
            ),
            Container(height: 500, color: Colors.grey)
          ],
        ),
      ),
    );
  }
}
