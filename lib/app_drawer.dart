import 'package:flutter/material.dart';
import 'contact_entries_page.dart';
import 'contact_form.dart';


// allows the user to navigate between viewing all mood entries
// and adding a new mood entry
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // displays the title of the application at the top
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Text(
              "Mood Tracker",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          // navigation option to view all mood entries
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text("Mood Entries"),
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const ContactEntriesPage()),
                (route) => false,
              );
            },
          ),
          // navigation option to add a new mood entry
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text("Add Mood Entry"),
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const ContactForm()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}