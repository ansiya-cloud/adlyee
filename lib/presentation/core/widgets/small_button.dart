import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/data/models/model.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';

class SmallButton extends StatelessWidget {
  
  final String text;
  final VoidCallback onPressed;
  final ListingModel? listing;
  final double height;

  const SmallButton({super.key, 
  this.height = 30,
  required this.text, required this.onPressed, this.listing, });

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        
        style: ElevatedButton.styleFrom(
         
          backgroundColor: listing?.tag == ListingTag.urgent 
              ? Colors.red 
              : listing?.tag == ListingTag.newTag 
                  ? Colors.green 
                  : Colors.blue,
                  
      
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(text, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}