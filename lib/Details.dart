import 'dart:io';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final File image;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  DetailsScreen({
    required this.image,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Details"),
      ),

      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              child: Image.file(image, fit: BoxFit.cover),
            ),
          ),

          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  onEdit();
                  Navigator.pop(context);
                },
                icon: Icon(Icons.edit),
                label: Text("Edit"),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  onDelete();
                  Navigator.pop(context);
                },
                icon: Icon(Icons.delete),
                label: Text("Delete"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
              ),
            ],
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}