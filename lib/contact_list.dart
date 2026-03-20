import 'package:flutter/material.dart';
import 'contact_entry.dart';

class ContactList extends ChangeNotifier {
  final List<ContactEntry> _entries = [];

  List<ContactEntry> get entries => List.unmodifiable(_entries);

  void addEntry(ContactEntry entry){
    _entries.add(entry);
    notifyListeners();
  }

  void addOrReplaceEntry(ContactEntry entry, {ContactEntry? toReplace}) {
    if (toReplace != null) {
      final idx = _entries.indexOf(toReplace);
      if (idx != -1) {
        _entries[idx] = entry;
        notifyListeners();
        return;
      }
    }
    _entries.add(entry);
    notifyListeners();
  }
}