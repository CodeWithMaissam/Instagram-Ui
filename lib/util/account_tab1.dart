import 'package:flutter/material.dart';


class AccountTab1 extends StatelessWidget {
  final List<String> userPosts = [];

   AccountTab1({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 5,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
       itemBuilder: (context, index){
        return Padding(
          padding: const EdgeInsets.all(2.0),
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAvMeXJNFzZE4GoZvmJxkg3rV17-FayF8nxA&s"),
                fit: BoxFit.cover,
              ),
            ),
            // color: Colors.blue,
            ),
        );
       }
       
       );
  }
}
