import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'contact_list.dart';
import 'contact_entry.dart';
import 'app_drawer.dart';

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  ContactEntry? _lastSavedEntry;
  bool _added = false;

  void _add() {
    if (_formKey.currentState!.validate()) {
      final provider = context.read<ContactList>();
      final newEntry = ContactEntry(
        fname: _firstNameController.text,
        lname: _lastNameController.text.isNotEmpty ? _lastNameController.text : null,
        number: _numberController.text,
        email: _emailController.text
      );

      provider.addOrReplaceEntry(newEntry, toReplace: _lastSavedEntry);

      setState(() {
        _lastSavedEntry = newEntry;
        _added = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Contact saved!")),
      );
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold();
  }
}