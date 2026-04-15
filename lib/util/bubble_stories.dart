import 'package:flutter/material.dart';

class BubbleStories extends StatelessWidget {
  final String text;

  const BubbleStories({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding( 
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[400],
                  
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(text),
                ],
              ),
              );
  }
}