import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../helpers/database_helper.dart';
import '../helpers/delete_dialog_helper.dart';

class EditPersonScreen extends StatefulWidget {
  @override
  _EditPersonScreenState createState() => _EditPersonScreenState();
}

class _EditPersonScreenState extends State<EditPersonScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  int? _id;
  Contact? _contact;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _contact = ModalRoute.of(context)!.settings.arguments as Contact;
      _nameController.text = _contact!.name;
      _phoneNumberController.text = _contact!.phoneNumber;
      _id = _contact!.id;
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  Future<void> _deleteContact() async {
    if (_contact != null && _id != null) {
      final deleted = await DialogHelper.showDeleteConfirmation(
        context,
        contactId: _id!,
        contactName: _contact!.name,
      );
      if (deleted) {
        Navigator.pop(context, 'deleted');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Person'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _phoneNumberController,
                decoration: InputDecoration(labelText: 'Phone Number'),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please enter a phone number';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final updatedContact = Contact(
                      id: _id,
                      name: _nameController.text,
                      phoneNumber: _phoneNumberController.text,
                    );
                    DatabaseHelper().updateContact(updatedContact).then((_) {
                      Navigator.pop(context);
                    });
                  }
                },
                child: Text('Update Person'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _deleteContact,
        backgroundColor: Colors.red,
        tooltip: 'ลบรายชื่อ',
        child: const Icon(Icons.delete, color: Colors.white),
      ),
    );
  }
}