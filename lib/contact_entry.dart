class ContactEntry {
  final String fname;
  final String? lname;
  final String number;
  final String email;

  ContactEntry({
    required this.fname,
    this.lname,
    required this.number,
    required this.email
  });
}