import 'package:flutter/material.dart';
import 'package:instagram_ui/util/bubble_stories.dart';
import 'util/account_tab1.dart';
import 'util/account_tab2.dart';
import 'util/account_tab3.dart';
import 'util/account_tab4.dart';

class UserAccount extends StatelessWidget {
  const UserAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Profile Picture
                  Container(
                    height: 100,
                    width:  100,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      shape: BoxShape.circle,
                    ),
                  ),
              
                  // Number of Posts and FOllowers, Following
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                      children: [
                        Text('237', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                        Text('Posts'),
                      ],
                    ),
                                
                    Column(
                      children: [
                        Text('3938', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                        Text('Followers'),
                      ],
                    ),
                                
                    Column(
                      children: [
                        Text('10', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                        Text('Following'),
                      ],
                    ),
                      ],
                    ),
                  ),
      
                  
              
              
                ],
              ),
            ),
      
            // Name and Bio
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Zuraiz Mehdi',
                    style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: Text('I create Apps and Games',),
                    ),
                    Text('m.youtube.com/zuraizmehdi',
                    style: TextStyle(fontWeight: FontWeight.bold),
                    )
                      ],
                    ),
                  ),
      
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey),
                                  borderRadius: BorderRadius.circular(5),
                                  ),
                              child: Center(child: Text('Edit Profile')),
                                  
                            ),
                          ),
                        ),
                    
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey),
                                  borderRadius: BorderRadius.circular(5),
                                  ),
                              child: Center(child: Text('Ad Tools')),
                                  
                            ),
                          ),
                        ),
                    
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey),
                                  borderRadius: BorderRadius.circular(5),
                                  ),
                              child: Center(child: Text('Insights')),
                                  
                            ),
                          ),
                        ),
                    
                    
                      ],
                    ),
                  ),
      
                  // Stories
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      children: [
                        BubbleStories(text: 'story 1'),
                        BubbleStories(text: 'story 2'),
                        BubbleStories(text: 'story 3'),
                        BubbleStories(text: 'story 4'),
                        BubbleStories(text: 'story 5'),
                      ],
                    ),
                  ),

                  TabBar(tabs: [
                    Tab(
                      icon: Icon(Icons.grid_3x3_outlined),
                    ),
                    Tab(
                      icon: Icon(Icons.video_call),
                    ),
                    Tab(
                      icon: Icon(Icons.shop),
                    ),
                    Tab(
                      icon: Icon(Icons.person),
                    ),
                  ],
                  
                  ),
                  Expanded(
                    child: TabBarView(children: [
                    AccountTab1(),
                    AccountTab2(),
                    AccountTab3(),
                    AccountTab4(),
                    ]
                  
                  ),
                  ),
      
          ],
        )
      ),
    );
  }
}