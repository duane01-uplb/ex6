import 'package:flutter/material.dart';
import 'contact_entry.dart';

class ContactEntryDetailPage extends StatelessWidget {
  final ContactEntry entry;
  const ContactEntryDetailPage({super.key, required this.entry});

  @override
  Widget build(BuildContext context){
    final firstName = entry.fname;
    final lastName = entry.lname;
    final num = entry.number;
    final address = entry.email;

    return Scaffold(
      appBar: AppBar(title: const Text("Mood Entry Detail")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailRow(label: "First Name", value: firstName),
            _DetailRow(label: "Name", value: entry.name),
            if (entry.nickname != null && entry.nickname!.isNotEmpty)
              _DetailRow(label: "Nickname", value: entry.nickname!),
            _DetailRow(label: "Age", value: entry.age.toString()),
            _DetailRow(
                label: "Exercised Today",
                value: entry.exercisedToday ? "Yes" : "No"),
            _DetailRow(label: "Emotion", value: entry.emotion),
            _DetailRow(
                label: "Emotion Intensity",
                value: entry.emotionIntensity.toStringAsFixed(1)),
            _DetailRow(label: "Weather", value: entry.weather),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              "$label:",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}