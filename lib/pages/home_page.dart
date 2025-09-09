import 'dart:io';
import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/customer_model.dart';
import '../pages/add_customer_page.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DBHelper db = DBHelper();
  List<Customer> customers = [];

  void _loadCustomers() async {
    customers = await db.getCustomers();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _loadCustomers();
  }

  void _deleteCustomer(int id) async {
    await db.deleteCustomer(id);
    _loadCustomers();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Customer deleted')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Customers')),
      body: ListView.builder(
        itemCount: customers.length,
        itemBuilder: (_, i) {
          final c = customers[i];
          return ListTile(
            leading: c.photo.isNotEmpty ? Image.file(File(c.photo), width: 50) : Icon(Icons.person),
            title: Text(c.name),
            subtitle: Text('${c.nationality} - ${c.dob}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: Icon(Icons.edit), onPressed: () async {
                  await Navigator.push(context, MaterialPageRoute(
                    builder: (_) => AddCustomerPage(existing: c),
                  ));
                  _loadCustomers();
                }),
                IconButton(icon: Icon(Icons.delete), onPressed: () => _deleteCustomer(c.id!)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => AddCustomerPage()));
          _loadCustomers();
        },
      ),
    );
  }
}
