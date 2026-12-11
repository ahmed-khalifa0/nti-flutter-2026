import 'package:flutter/material.dart';
import 'package:section2/contact_app/contact_person.dart';
import 'contact_app_bar.dart';


class ContactBody extends StatelessWidget {
  const ContactBody({super.key});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       floatingActionButton: FloatingActionButton(
         onPressed: () {},
         child: const Icon(Icons.person_add),
       ),
       appBar: contactAppBar(),
       body: ContactPerson(),
    );
  }
}