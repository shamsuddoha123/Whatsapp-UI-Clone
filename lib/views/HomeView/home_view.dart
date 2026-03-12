import 'package:flutter/material.dart';
import 'package:whatsapp_ui/views/MessageScreen/message_screen.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<Map> chatList = [
    {
      'name': 'Md. Shamsuddoha',
      'image': 'https://randomuser.me/api/portraits/men/75.jpg',
      'last_msg': 'Hello, how are you?',
      'time': '07:00 PM',
      'count': 0,
    },
    {
      'name': 'Programming Hero',
      'image':
          'https://t4.ftcdn.net/jpg/01/87/75/15/360_F_187751502_TrPkDYFA1MzKcJO9CWoDi2NgcCWqOCUi.jpg',
      'last_msg': 'I need a developer.',
      'time': '06:45 PM',
      'count': 3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF075E55),
          title: Text(
            'Whatsapp',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            // ignore: deprecated_member_use
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, color: Colors.white.withOpacity(0.7)),
            ),
            // ignore: deprecated_member_use
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_vert, color: Colors.white.withOpacity(0.7)),
            ),
          ],

          bottom: TabBar(
            isScrollable: true,
            // ignore: deprecated_member_use
            unselectedLabelColor: Colors.white.withOpacity(0.5),
            labelColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.camera_alt_rounded)),
              Tab(text: 'CHATS'),
              Tab(text: 'STATUS'),
              Tab(text: 'CALLS'),
            ],
            indicatorColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
        body: TabBarView(
          children: [
            Text('First tab'),
            ListView.builder(
              itemCount: chatList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MessageScreen(name: chatList[index]['name'], image: chatList[index]['image']),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(chatList[index]['image']),
                  ),
                  title: Text(
                    chatList[index]['name'],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    chatList[index]['last_msg'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.5),
                    ),
                  ),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        chatList[index]['time'],
                        style: TextStyle(
                          color: chatList[index]['count'] == 0
                              ? Colors.black
                              : Color(0xFF10CE62),
                        ),
                      ),
                      // ignore: sized_box_for_whitespace
                      chatList[index]['count'] == 0
                          ? SizedBox()
                          : Container(
                              height: 25,
                              width: 25,
                              decoration: BoxDecoration(
                                color: Color(0xFF10CE62),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  chatList[index]['count'].toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                    ],
                  ),
                );
              },
            ),

            Text('3rd tab'),
            Text('4th tab'),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xFF075E55),
          // shape: CircleBorder(),
          onPressed: () {},
          child: Icon(Icons.message, color: Colors.white),
        ),
      ),
    );
  }
}
