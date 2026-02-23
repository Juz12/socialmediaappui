import 'package:flutter/material.dart';
import 'package:my_app/accountscreen/account_screen.dart';

class DrawerMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("Your Name"),
            accountEmail: Text("your.email@example.com"),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(
                  "https://i.imgur.com/BoN9kdC.png"),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Account"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => AccountScreen()));
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text("Logout"),
            onTap: () {
              // logout logic here
            },
          ),
        ],
      ),
    );
  }
}