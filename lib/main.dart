import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'contact_entry.dart';
import 'contact_entry_detail_page.dart';
import 'contact_list.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContactList(),
      child: const MaterialApp(
        // home: ContactListPage
      )

    )
  );
}