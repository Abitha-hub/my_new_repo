import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../db/db_helper.dart';
import '../models/customer_model.dart';





class AddCustomerPage extends StatefulWidget {
   final Customer? existing;
  const AddCustomerPage({super.key, this.existing});

  @override
  _AddCustomerPageState createState() => _AddCustomerPageState();
}
  class _AddCustomerPageState extends State<AddCustomerPage> {
  TextEditingController nameController = TextEditingController();
  String selectedNationality = 'Indian';
  DateTime? selectedDOB;
  File? selectedImage;
  DBHelper db = DBHelper();

  final _nationalities = ['Indian', 'American', 'British', 'Other'];
  @override
  
     void initState() {
    super.initState();
    if (widget.existing != null) {
      nameController.text = widget.existing!.name;
      selectedNationality = widget.existing!.nationality;
      selectedDOB = DateTime.tryParse(widget.existing!.dob);
      if (widget.existing!.photo.isNotEmpty) {
        selectedImage = File(widget.existing!.photo);
      }
    }
  }
   Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => selectedImage = File(picked.path));
    }
  }

  void _saveCustomer() async {
    if (nameController.text.isEmpty || selectedDOB == null || selectedImage == null) return;

    final newCustomer = Customer(
      id: widget.existing?.id,
      name: nameController.text,
      dob: selectedDOB!.toIso8601String(),
      nationality: selectedNationality,
      photo: selectedImage!.path,
    );

    widget.existing == null
        ? await db.insertCustomer(newCustomer)
        : await db.updateCustomer(newCustomer);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.existing == null ? 'Add Customer' : 'Edit Customer')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: 'Name')),
            SizedBox(height: 10),
            DropdownButton<String>(
              value: selectedNationality,
              items: _nationalities.map((n) => DropdownMenuItem(value: n, child: Text(n))).toList(),
              onChanged: (v) => setState(() => selectedNationality = v!),
            ),
            SizedBox(height: 10),
            Row(
              children: [
               // Text(selectedDOB != null  ? DateFormat('dd-MM-yyyy').format(selectedDOB!)  : 'No Date',),
                Text(selectedDOB != null ? selectedDOB!.toLocal().toString().split(' ')[0] : 'No Date'),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) setState(() => selectedDOB = picked);
                  },
                  child: Text('Select DOB'),
                ),
              ],
            ),
            SizedBox(height: 10),
            selectedImage != null
                ? Image.file(selectedImage!, width: 100, height: 100)
                : Text('No image selected'),
            TextButton(onPressed: _pickImage, child: Text('Pick Image')),
            ElevatedButton(onPressed: _saveCustomer, child: Text(widget.existing == null ? 'Add' : 'Update')),
          ],
        ),
      ),
    );
  }

}