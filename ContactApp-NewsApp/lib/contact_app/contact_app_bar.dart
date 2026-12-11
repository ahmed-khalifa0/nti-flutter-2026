import 'dart:developer';
import 'package:flutter/material.dart';


AppBar contactAppBar(){
  return AppBar(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
    elevation: 2,
    title: Text('Contact App'),
    centerTitle: true,
    leading: IconButton(
      icon: Icon(Icons.menu),
      onPressed: () {},
    ),
      actions: [
      IconButton(
        icon: Icon(Icons.search),
        onPressed: () {
         },
      ),
      TextButton(
        child: Text('Add'),
        onPressed: () {
          log('Add button pressed');
        },
      ),
    ],
  );
}

 