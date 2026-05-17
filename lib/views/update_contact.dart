import 'package:contacts_app/controllers/crud_services.dart';
import 'package:flutter/material.dart';

class UpdateContact extends StatefulWidget {
  final String name;
  final String phone;
  final String email;
  final String docID;

  const UpdateContact({
    super.key,
    required this.name,
    required this.phone,
    required this.email,
    required this.docID,
  });

  @override
  State<UpdateContact> createState() => _UpdateContactState();
}

class _UpdateContactState extends State<UpdateContact> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _phoneController = TextEditingController(text: widget.phone);
    _emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Contact"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 20),
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Name"),
                ),
              ),
            ),
            SizedBox(height: 16),
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Phone"),
                ),
              ),
            ),
            SizedBox(height: 16),
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Email"),
                ),
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 55,
              width: MediaQuery.of(context).size.width * .9,
              child: ElevatedButton(
                onPressed: () async {
                  await CRUDService().updateContact(
                    _nameController.text,
                    _phoneController.text,
                    _emailController.text,
                    widget.docID,
                  );
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Contact Updated Successfully")));
                  Navigator.pop(context);
                },
                child: Text(
                  "Update",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 55,
              width: MediaQuery.of(context).size.width * .9,
              child: OutlinedButton(
                onPressed: () async {
                  await CRUDService().deleteContact(widget.docID);
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Contact Deleted")));
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.red.shade400),
                ),
                child: Text(
                  "Delete",
                  style: TextStyle(fontSize: 16, color: Colors.red.shade400),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
