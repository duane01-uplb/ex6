import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'contact_list.dart';
import 'contact_entry.dart';
import 'contact_entry_detail_page.dart';


/// This displays all mood entries stored in the application.
class ContactEntriesPage extends StatelessWidget {
  const ContactEntriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactList>();
    final entries = provider.entries;

    return Scaffold(
      appBar: AppBar(title: const Text("Mood Entries")),
      drawer: const AppDrawer(),
      body: entries.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "No entries, try adding some!",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => const MoodTrackerForm()),
                      );
                    },
                    child: const Text("Add Entry"),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                final dt = entry.dateTime;
                final label =
                    "${entry.name} — ${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')} "
                    "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}";
                return ListTile(
                  title: Text(label),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ContactEntryDetailPage(entry: entry),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}