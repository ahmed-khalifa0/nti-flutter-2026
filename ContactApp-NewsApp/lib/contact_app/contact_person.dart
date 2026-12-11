// CustomListView = the list of contacts, built with ListView.builder.

import 'dart:developer';
import 'package:flutter/material.dart';

import 'contact_model.dart';

class ContactPerson extends StatelessWidget {
  ContactPerson({super.key});
  final List<ContactModel> contacts = [
    ContactModel(name: 'Ahmed', phone: '0100 000 0001'),
    ContactModel(name: 'Mohamed', phone: '0100 000 0002'),
    ContactModel(name: 'Mahmoud', phone: '0100 000 0003'),
    ContactModel(name: 'Omar', phone: '0100 000 0004'),
    ContactModel(name: 'Youssef', phone: '0100 000 0005'),
    ContactModel(name: 'Ali', phone: '0100 000 0006'),
    ContactModel(name: 'Mostafa', phone: '0100 000 0007'),
    ContactModel(name: 'Karim', phone: '0100 000 0008'),
    ContactModel(name: 'Hossam', phone: '0100 000 0009'),
    ContactModel(name: 'Khaled', phone: '0100 000 0010'),
    ContactModel(name: 'Mona', phone: '0100 000 0011'),
    ContactModel(name: 'Sara', phone: '0100 000 0012'),
    ContactModel(name: 'Nour', phone: '0100 000 0013'),
    ContactModel(name: 'Hana', phone: '0100 000 0014'),
    ContactModel(name: 'Salma', phone: '0100 000 0015'),
    ContactModel(name: 'Dina', phone: '0100 000 0016'),
    ContactModel(name: 'Mariam', phone: '0100 000 0017'),
    ContactModel(name: 'Aya', phone: '0100 000 0018'),
    ContactModel(name: 'Rana', phone: '0100 000 0019'),
    ContactModel(name: 'Laila', phone: '0100 000 0020'),
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: contacts.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1, indent: 72),
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.primaries[index % Colors.primaries.length],
            child: Text(
              contact.name[0],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(contact.name),
          subtitle: Text(contact.phone),
          trailing: IconButton(
            icon: Icon(Icons.call),
            onPressed: () {
              log('Call ${contact.name}');
            },
          ),
        );
      },
    );
  }
}
