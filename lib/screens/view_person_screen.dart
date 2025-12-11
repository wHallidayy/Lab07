import 'package:lab7/helpers/database_helper.dart';
import 'package:flutter/material.dart';
import '../models/contact.dart';

class ViewPersonScreen extends StatefulWidget {
  @override
  State<ViewPersonScreen> createState() => _ViewPersonScreenState();
}

class _ViewPersonScreenState extends State<ViewPersonScreen> {
  Contact? contact;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      contact = ModalRoute.of(context)!.settings.arguments as Contact;
      _isInitialized = true;
    }
  }

  Future<void> refreshContact() async {
    if (contact?.id != null) {
      final updatedContact = await DatabaseHelper().getContactById(contact!.id!);
      if (updatedContact != null) {
        setState(() {
          contact = updatedContact;
        });
      } else {
        // Contact was deleted, go back
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (contact == null) {
      return Scaffold(
        appBar: AppBar(title: Text('View Person')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('View Person'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${contact!.name}'),
            SizedBox(height: 10),
            Text('Phone Number: ${contact!.phoneNumber}'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/edit_person', arguments: contact)
              .then((_) {
            // Refresh contact data after returning from EditPersonScreen
            refreshContact();
          });
        },
        backgroundColor: Colors.orange,
        child: const Icon(Icons.edit),
      ),
    );
  }
}